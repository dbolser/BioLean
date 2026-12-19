"""Task G2.9j: GeneReviews chapters as the paper for inborn-error symptoms that HPO cites only to OMIM or infers (IEA).

G2.9f's rows are the inborn errors matched to an OMIM disease that still have no immune symptom with a paper: HPO
annotates their diseases only automatically (IEA) or with OMIM as the reference, so import_iei.py leaves them out.
Rule 4 before a Europe PMC search: NCBI maps OMIM diseases to GeneReviews chapters (`NBKid_shortname_OMIM.txt`), and
each chapter is a PubMed record with a Clinical Description section. For each such row whose OMIM disease has a chapter:

  candidates  the disease's immune HPO annotations (HP:0002715 or HP:0012145 and below, as import_iei.py counts
              symptoms; any evidence, so the ones it left out) and the IUIS row's own HPO terms below those roots
              (`hpo` in iei.tsv; the root itself says nothing)
  check       a model reads the chapter's summary, Clinical Description and the per-gene and genotype correlation
              sections (from NCBI's GeneReviews text archive, `gene_NBK1116.tar.gz`) and says for each candidate whether the text states that people with this disease
              have it, with a quote; the quote must be in one paragraph or table row word for word
              (`link_evidence.find_quote`)
  recheck     a stronger model (`--recheck`, Opus) rechecks every found quote strictly: this very feature (or a more
              specific one), for this disease or the chapter's disorder as a whole, not only another gene's subtype.
              G3.6's and G2.17b's design: a cheap first checker, a strong second one on what it passes. It also says
              whether the quote names this disease (its gene or subtype) or the chapter's disorder as a whole (`scope`):
              a chapter on many genes (Fanconi anemia) states most features for the whole disorder, and says nothing of
              its rarest subtypes.

A (disease, term) is `accepted` when both pass, unless its own subtype's reports do not bear it out (G2.9k): each
accepted one was read by hand against its gene's case reports and IUIS row (iei_genereviews_subtype.tsv), and `run`
marks one that review drops `rejected_subtype`. import_iei.py states each accepted one as `disease has phenotype term`
with the chapter's PMID as evidence (ECO:0000304), for a row with no symptom from HPO or Orphanet. The answers are
pinned in data/immunology/iei_genereviews.tsv; import_iei.py reads only that file, so its `--check` stays offline.
The year is the chapter's last update (the text read), not PubMed's 1993, the year GeneReviews began.

NCBI's GeneReviews files are not versioned (the FTP copy changes as chapters change): the sha256 pins below stop a run
once NCBI replaces them; re-pin and rerun (the cache keeps answers for unchanged chapters and prompts).

Usage:
  uv run python scripts/immunology/genereviews.py run [--model haiku --recheck opus] [--pending FILE]
When `claude -p` cannot run, add `--pending FILE` and answer FILE with subagents (biolean/model_calls.py).
"""
import argparse, collections, csv, hashlib, inspect, json, pathlib, sys, tarfile, time, urllib.parse
import xml.etree.ElementTree as ET

ROOT = pathlib.Path(__file__).parents[2]
sys.path.insert(0, str(pathlib.Path(__file__).parent))
sys.path.insert(0, str(ROOT / 'scripts' / 'evidence'))
sys.path.insert(0, str(ROOT))
import build_lists as bl  # noqa: E402
import import_iei as ii  # noqa: E402
from link_evidence import find_quote, plain  # noqa: E402
from biolean.model_calls import ModelCalls, Pending  # noqa: E402

DATA = ROOT / 'data' / 'immunology'
OUT = DATA / 'iei_genereviews.tsv'
SUBTYPE = DATA / 'iei_genereviews_subtype.tsv'  # G2.9k: the accepted ones read against their subtype's reports
CACHE = bl.CACHE / 'genereviews'
PROMPT_VERSION = 'g2.9j-v1'
GR_FTP = 'https://ftp.ncbi.nlm.nih.gov/pub/GeneReviews/'
PINS = {  # fetched 2026-12-12; NCBI dates the files 2026-12-07, 2026-12-11 and 2026-12-01
    'gr_omim': (GR_FTP + 'NBKid_shortname_OMIM.txt', '044735a37a865a67684fe5ea929d90f20c7de83306e61a1175f6c4c4c68dca3a'),
    'gr_genes': (GR_FTP + 'GRshortname_NBKid_genesymbol_dzname.txt',
                 '98c2bb195690c646635bad98172abd2aa28ac79df625a6b7d617feca0bbaffc8'),
    # the GeneReviews book as NLM XML, one file per chapter (NCBI Literature Archive, pub/litarch/file_list.csv)
    'gr_text': ('https://ftp.ncbi.nlm.nih.gov/pub/litarch/ca/84/gene_NBK1116.tar.gz',
                '0ca3195f94f5d30ee1da9bf57982f3e5e21a3434aed806acf6cbb1489ddfaf06'),
}
ESEARCH = 'https://eutils.ncbi.nlm.nih.gov/entrez/eutils/esearch.fcgi'
FIELDS = ['omim', 'disease', 'hpo_id', 'label', 'candidate_from', 'rows', 'nbk', 'chapter', 'pmid', 'year', 'verdict',
          'scope', 'quote', 'reason', 'model']
SECTIONS = {'Clinical_Description': 'Clinical Description', 'Phenotype_Correlations_by_Gene': 'Phenotype Correlations by Gene',
            'GenotypePhenotype_Correlations': 'Genotype-Phenotype Correlations'}  # of Clinical Characteristics
VERDICTS = ('accepted', 'not_supported', 'quote_not_found', 'rejected_on_recheck', 'rejected_subtype')

CHECK = '''You check a GeneReviews chapter against a list of clinical features. You get one disease (its OMIM name and
id, and the gene), the chapter's title, and the chapter's summary, Clinical Description and phenotype correlation
sections, in numbered paragraphs; then numbered Human Phenotype Ontology (HPO) terms, each with its definition. For each term, say supported
true only if the text states that people with this disease have the feature: the feature itself or a more specific
form of it (recurrent bacterial infections for recurrent infections; neutropenia for decreased leukocyte count is NOT
enough, nor is cytopenia for neutropenia). The statement may be about the disease named (its gene or subtype) or about
the chapter's disorder as a whole when the disease is one of the genetic types the chapter covers. It is not supported
if the text gives the feature only for another gene or subtype, only as a complication of treatment (transplant,
chemotherapy, androgens), only in a differential diagnosis, or says it is absent. If supported, copy one sentence or
clause from the text, word for word, that shows it (from one paragraph; leave out the paragraph number); otherwise
leave quote empty. Give a one-line reason. Answer every term once, by its HPO id.'''
CHECK_SCHEMA = {'type': 'object', 'additionalProperties': False, 'required': ['terms'], 'properties': {'terms': {
    'type': 'array', 'items': {'type': 'object', 'additionalProperties': False,
                               'required': ['hpo_id', 'supported', 'quote', 'reason'],
                               'properties': {'hpo_id': {'type': 'string'}, 'supported': {'type': 'boolean'},
                                              'quote': {'type': 'string'}, 'reason': {'type': 'string'}}}}}}
RECHECK = '''You are the second, strict checker of quotes offered as evidence that people with one disease have
clinical features (HPO terms). You get the disease (OMIM name and id, gene), a GeneReviews chapter's summary, Clinical
Description and phenotype correlation sections, and numbered claims, each an HPO term with its definition and a quote that is in the text word for
word. For each claim say sound true only if the quote, read in its text, states that people with this disease have
this very feature or a more specific form of it. Not sound: a broader or a neighbouring feature (infections for
recurrent bacterial infections; cytopenia or pancytopenia for neutropenia; a raised risk of leukemia for leukemia only
if the text says affected people develop it), a feature given only for another gene or subtype the chapter covers (a
statement about the chapter's whole disorder holds for this disease when it is one of its genetic types), a feature only
after treatment, only in a differential diagnosis, a grading scale or table header rather than a statement about
affected people, or hedged without evidence. Give scope "disease" if the quote names this disease, its gene or its
subtype, and "disorder" if it is about the chapter's disorder as a whole. Give a one-line reason. Answer every claim
once, by its HPO id.'''
RECHECK_SCHEMA = {'type': 'object', 'additionalProperties': False, 'required': ['terms'], 'properties': {'terms': {
    'type': 'array', 'items': {'type': 'object', 'additionalProperties': False, 'required': ['hpo_id', 'sound', 'scope', 'reason'],
                               'properties': {'hpo_id': {'type': 'string'}, 'sound': {'type': 'boolean'},
                                              'scope': {'enum': ['disease', 'disorder']},
                                              'reason': {'type': 'string'}}}}}}

MODEL = ModelCalls(CACHE, PROMPT_VERSION)  # `run --pending` records uncached calls (biolean/model_calls.py)


def fetch(key):
    """Path of the cached, pinned download `key` of PINS."""
    bl.URL[key] = PINS[key][0]
    path = bl.fetch(key)
    if bl.sha256(path) != PINS[key][1]: sys.exit(f'{path}: sha256 differs from the pin in this script (NCBI updated it)')
    return path


def chapters_by_omim(path):
    """{'OMIM:n': {(NBK id, short name)}} from NBKid_shortname_OMIM.txt."""
    out = collections.defaultdict(set)
    for line in pathlib.Path(path).read_text(encoding='utf-8').splitlines():
        if not line or line.startswith('#'): continue
        nbk, short, mim = line.split('\t')
        out[f'OMIM:{mim}'].add((nbk, short))
    return out


def chapters_by_gene(path):
    """{gene symbol: {(NBK id, short name)}} from GRshortname_NBKid_genesymbol_dzname.txt (for the report only)."""
    out = collections.defaultdict(set)
    for line in pathlib.Path(path).read_text(encoding='utf-8').splitlines():
        short, nbk, sym, _ = line.split('|', 3)
        out[sym].add((nbk, short))
    return out


def text_of(e):
    return ' '.join(plain(''.join(e.itertext())).split())


def pieces(e):
    """The paragraphs and table rows under `e` in document order, each as plain text (a list item's paragraphs too)."""
    out = []
    for c in e:
        if c.tag == 'p' and not c.findall('.//table'):
            out.append(text_of(c))
        elif c.tag == 'tr':
            out.append(' | '.join(text_of(td) for td in c))
        elif c.tag not in ('title', 'label', 'caption'):
            out.extend(pieces(c))
    return [p for p in out if p]


def chapter(xml_bytes):
    """Title, last update year, and the clinical text of one GeneReviews chapter: the summary's "Clinical
    characteristics" and the SECTIONS of Clinical Characteristics it has, as (heading, [pieces])."""
    root = ET.fromstring(xml_bytes)
    meta = root.find('book-part/book-part-meta')
    title = text_of(meta.find('title-group/title'))
    years = [int(d.findtext('year')) for d in meta.findall('pub-history/date')]
    parts = []
    for s in meta.findall('abstract/sec'):
        if (s.findtext('title') or '').strip().lower() == 'clinical characteristics':
            parts.append(('Summary: clinical characteristics', pieces(s)))
    secs = {(s.get('id') or '').rsplit('.', 1)[-1]: s for s in root.find('book-part/body').iter('sec')}
    parts += [(head, pieces(secs[k])) for k, head in SECTIONS.items() if k in secs]
    return {'title': title, 'year': max(years), 'parts': parts}


def chapters(shorts):
    """{short name: chapter()} for the chapters named, read from the pinned archive once, then cached one JSON file a
    chapter, keyed by the archive and by the extraction code (so a change to it is never hidden by the cache)."""
    code = hashlib.sha256(''.join(inspect.getsource(f) for f in (text_of, pieces, chapter)).encode()
                          + repr(SECTIONS).encode()).hexdigest()[:12]
    path = lambda short: CACHE / 'chapters' / f'{PINS["gr_text"][1][:12]}-{code}' / f'{short}.json'
    out = {s: json.loads(path(s).read_text(encoding='utf-8')) for s in shorts if path(s).exists()}
    if todo_ := set(shorts) - out.keys():
        with tarfile.open(fetch('gr_text')) as tar:
            for m in tar:
                short = m.name.rsplit('/', 1)[-1].removesuffix('.nxml')
                if m.name.endswith('.nxml') and short in todo_:
                    out[short] = chapter(tar.extractfile(m).read())
                    path(short).parent.mkdir(parents=True, exist_ok=True)
                    path(short).write_text(json.dumps(out[short], ensure_ascii=False), encoding='utf-8')
    if missing := set(shorts) - out.keys(): sys.exit(f'chapters not in the archive: {sorted(missing)}')
    return out


def pmid_of(nbk):
    """The PubMed id of a GeneReviews chapter (its book accession), cached."""
    p = CACHE / 'pmid' / f'{nbk}.json'
    if p.exists(): return json.loads(p.read_text())
    q = urllib.parse.urlencode({'db': 'pubmed', 'term': f'{nbk}[All Fields]', 'retmode': 'json', 'tool': 'biolean'})
    ids = json.loads(bl.get(f'{ESEARCH}?{q}'))['esearchresult']['idlist']
    time.sleep(0.4)  # NCBI asks for at most 3 requests a second without a key
    if len(ids) != 1: sys.exit(f'{nbk}: PubMed gives {ids}, not one record')
    p.parent.mkdir(parents=True, exist_ok=True)
    p.write_text(json.dumps(int(ids[0])))
    return int(ids[0])


def todo(sources=('', 'genereviews', 'papers')):
    """G2.9f's rows (iei_stated.tsv: an OMIM disease, no symptom from HPO or Orphanet) and the candidates to check:
    ([row], {OMIM disease: {'name', 'rows', 'genes', 'terms': {HPO id: set of 'hpo'/'iuis'}}}, hp labels, hp defs).
    `sources`: the symptom sources kept, including the ones this step's own import writes, so a rerun is unchanged, and
    'papers', which G2.9f and G2.9l (symptom_papers.py) write for rows that GeneReviews checked and found nothing for."""
    stated = {r['id']: r for r in ii.tsv(DATA / 'iei_stated.tsv')}
    iuis = {r['id']: r for r in ii.tsv(DATA / 'iei.tsv')}
    rows = [r for r in stated.values() if r['symptom_source'] in sources
            and any(d.startswith('OMIM:') for d in r['diseases'].split('|'))]
    paths = {k: v for k, v in ii.sources(check=True).items() if k in ('hpoa', 'hp')}
    _, symptom_terms, labels, alt, _ = ii.immune_terms(paths['hp'])
    defs = {t['id']: t['definition'] for t in bl.obo.terms(paths['hp'])}
    wanted = {d for r in rows for d in r['diseases'].split('|') if d.startswith('OMIM:')}
    annotated, names = collections.defaultdict(set), {}
    for a in ii.tsv(paths['hpoa']):
        if a['database_id'] in wanted:
            names[a['database_id']] = a['disease_name']
            if a['aspect'] == 'P' and a['qualifier'] != 'NOT' and a['hpo_id'] in symptom_terms:
                annotated[a['database_id']].add(a['hpo_id'])
    diseases = {}
    for r in rows:
        own = {alt.get(t, t) for t in iuis[r['id']]['hpo'].split('|') if t} & symptom_terms - {ii.IMMUNE_ROOT}
        for d in r['diseases'].split('|'):
            if not d.startswith('OMIM:'): continue
            x = diseases.setdefault(d, {'name': names.get(d, ''), 'rows': [], 'genes': set(),
                                        'terms': collections.defaultdict(set)})
            x['rows'].append(r['id']); x['genes'].add(r['hgnc_symbol'] or r['gene'])
            for t in annotated[d] - {ii.IMMUNE_ROOT}: x['terms'][t].add('hpo')
            for t in own: x['terms'][t].add('iuis')
    return rows, diseases, labels, defs


def listing(ch):
    """The chapter text as the models read it: headed parts, numbered pieces."""
    n, out = 0, []
    for head, ps in ch['parts']:
        out.append(f'## {head}')
        for p in ps:
            n += 1
            out.append(f'[{n}] {p}')
    return '\n'.join(out)


def one(d, x, nbk, short, ch, labels, defs, model, recheck):
    """The output rows for one disease and its chapter (see the module docstring). Raises Pending in pending mode."""
    head = (f'Disease: {x["name"]} ({d}); gene: {", ".join(sorted(x["genes"]))}\n'
            f'GeneReviews chapter: {ch["title"]} ({nbk})\n\n{listing(ch)}\n')
    terms = sorted(x['terms'])
    ask = lambda t: f'{t} {labels[t]}: {defs.get(t) or "(no definition)"}'
    ck = MODEL(model, CHECK, head + '\nTerms:\n' + '\n'.join(f'{i}. {ask(t)}' for i, t in enumerate(terms, 1)),
               CHECK_SCHEMA)
    got = {a['hpo_id']: a for a in ck.output['terms']}
    sections = {'chapter': [p for _, ps in ch['parts'] for p in ps]}
    found = [t for t in terms if t in got and got[t]['supported'] and find_quote(got[t]['quote'], sections)]
    rk = {}
    if found:
        claims = '\n'.join(f'{i}. {ask(t)}\n   Quote: {" ".join(got[t]["quote"].split())}' for i, t in enumerate(found, 1))
        rk = {a['hpo_id']: a for a in MODEL(recheck, RECHECK, head + '\nClaims:\n' + claims, RECHECK_SCHEMA).output['terms']}
    out = []
    for t in terms:
        a = got.get(t, {'supported': False, 'quote': '', 'reason': 'no answer for this term'})
        reason = ' '.join(a['reason'].split())
        if t in found:
            r = rk.get(t, {'sound': False, 'reason': 'no answer for this term'})
            reason += f' Recheck: {" ".join(r["reason"].split())}'
            verdict = 'accepted' if r['sound'] else 'rejected_on_recheck'
            scope = r.get('scope', '') if r['sound'] else ''
        else:
            verdict, scope = 'quote_not_found' if a['supported'] else 'not_supported', ''
        out.append({'omim': d, 'disease': x['name'], 'hpo_id': t, 'label': labels[t],
                    'candidate_from': '|'.join(sorted(x['terms'][t])), 'rows': '|'.join(x['rows']), 'nbk': nbk,
                    'chapter': short, 'verdict': verdict, 'scope': scope, 'quote': ' '.join(a['quote'].split()) if t in found else '',
                    'reason': reason, 'model': model + (f',{recheck}' if t in found else '')})
    return out


def read(path=OUT):
    if not path.exists(): return []
    with open(path, newline='', encoding='utf-8') as f:
        return list(csv.DictReader((l for l in f if not l.startswith('#')), delimiter='\t'))


def subtype(out, path=SUBTYPE):
    """G2.9k: `out` with each accepted check its subtype review drops marked `rejected_subtype`, the review's reason
    added; stops if an accepted check has no review, so a new one is read before it counts."""
    review = {(r['omim'], r['hpo_id']): r for r in read(path)}
    for r in out:
        if r['verdict'] not in ('accepted', 'rejected_subtype'): continue
        v = review.get((r['omim'], r['hpo_id']))
        if v is None: sys.exit(f'{r["omim"]} {r["hpo_id"]}: accepted, but not in {path.name}; read it against its subtype')
        if v['verdict'] == 'dropped' and r['verdict'] == 'accepted':
            r.update(verdict='rejected_subtype', scope='',
                     reason=f'{r["reason"]} Subtype (G2.9k, PMID {v["pmid"] or "none"}): {v["reason"]}')
    return out


def run(a):
    rows, diseases, labels, defs = todo()
    by_omim = chapters_by_omim(fetch('gr_omim'))
    by_gene = chapters_by_gene(fetch('gr_genes'))
    with_ch = {d: sorted(by_omim[d]) for d in diseases if by_omim.get(d)}
    gene_only = [r for r in rows if not any(by_omim.get(d) for d in r['diseases'].split('|')) and by_gene.get(r['hgnc_symbol'])]
    chs = chapters({s for v in with_ch.values() for _, s in v})
    if a.pending: MODEL.pending()
    out, pending = [], set()
    for d in sorted(with_ch):
        for nbk, short in with_ch[d]:
            try:
                got = one(d, diseases[d], nbk, short, chs[short], labels, defs, a.model, a.recheck)
            except Pending:
                pending.add((d, nbk)); continue
            pmid = pmid_of(nbk)
            for g in got: g.update(pmid=pmid, year=chs[short]['year'])
            out += got
    old = [r for r in read() if (r['omim'], r['nbk']) in pending]  # a chapter still waiting on a call keeps its rows
    out = subtype(sorted(out + old, key=lambda r: (r['omim'], r['nbk'], r['hpo_id'])))
    with open(OUT, 'w', newline='', encoding='utf-8') as f:
        f.write(f'# G2.9j GeneReviews checks (scripts/immunology/genereviews.py, {PROMPT_VERSION}); read by import_iei.py\n')
        w = csv.DictWriter(f, FIELDS, delimiter='\t', lineterminator='\n')
        w.writeheader(); w.writerows(out)
    if a.pending:
        n = MODEL.write_pending(a.pending)
        print(f'{n} model calls pending ({len(pending)} disease-chapter pairs), written to {a.pending}; answer them, then '
              f'`uv run python -m biolean.model_calls fill {a.pending} ANSWERS --model M` and rerun')
    rows_ch = [r for r in rows if any(by_omim.get(d) for d in r['diseases'].split('|'))]
    acc = {r['omim'] for r in out if r['verdict'] == 'accepted'}
    v = collections.Counter(r['verdict'] for r in out)
    print(f"G2.9f's rows (an OMIM disease, no symptom with a paper): {len(rows)}; with a GeneReviews chapter for their "
          f'OMIM disease: {len(rows_ch)} ({len(with_ch)} diseases, {len({s for v_ in with_ch.values() for _, s in v_})} '
          f'chapters); with a chapter for the gene only (another disorder, not checked): {len(gene_only)}')
    own = {r['omim'] for r in out if r['verdict'] == 'accepted' and r['scope'] == 'disease'}
    print(f'{len(out)} (disease, term) checks: ' + ', '.join(f'{k} {v[k]}' for k in VERDICTS if v[k])
          + f'; diseases with an accepted symptom: {len(acc)} ({len(own)} by a quote naming the disease, the rest only by '
          f'statements on the whole disorder); rows: ' + str(sum(any(d in acc for d in r['diseases'].split('|')) for r in rows_ch)))


def main():
    ap = argparse.ArgumentParser(description=__doc__.split('\n')[0])
    sub = ap.add_subparsers(dest='cmd', required=True)
    r = sub.add_parser('run')
    r.add_argument('--model', default='haiku')
    r.add_argument('--recheck', default='opus', help='the second checker of every quote the first finds')
    r.add_argument('--pending', type=pathlib.Path, help='write uncached model calls here instead of running them')
    a = ap.parse_args()
    {'run': run}[a.cmd](a)


if __name__ == '__main__':
    main()
