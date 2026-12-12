"""Markers of the G2 immune cells from HuBMAP's ASCT+B tables, each with the paper the table's row cites (task G2.16c).

HuBMAP's Anatomical Structures, Cell Types and Biomarkers tables (CC BY 4.0, https://humanatlas.io/asctb-tables) give,
per row, an anatomical structure, a cell type (CT/1 to CT/n, the last the row's own cell, a CL id), its biomarkers (genes
and proteins, by HGNC id) and the references that support the row (REF/n, with a DOI, PMID or PMCID in REF/n/ID). This
script reads the tables of the immune organs, pinned by version and sha256 below, and writes:

  data/immunology/asctb_markers.tsv   one row per (G2 cell, HGNC gene, table): the marker type (gene: transcript
                                      marker, protein: antibody marker), and the PMIDs of the rows that state it
  data/immunology/asctb_refs.tsv      each reference the tables give: its PMID (or none), year and species
  data/immunology/asctb_hgnc.tsv      each marker's HGNC record: approved symbol and name, other symbols and names

A marker is kept only when the table's label for it is a name of its HGNC id (approved, previous or alias symbol, or
approved or previous name), or blank, and the id has an HGNC record: one table writes GATA3 with CD79B's id, which states neither
gene, and one gives CLEC4E an id HGNC never issued. Its symbol is HGNC's.
A marker type (gene or protein) stays with the references of the rows that give it.

A reference counts as a paper only with a PubMed record: PMIDs as given, PMCIDs through NCBI's id converter, DOIs through
PubMed's DOI index, kept when the record's own DOI matches (G2.16 used Europe PMC, which took 20 to 30 s a query on
2026-12-12). DOIs with no PubMed record (meeting abstracts, book
chapters, preprints) and ISBNs (textbooks) are kept in asctb_refs.tsv with an empty PMID and do not count. Species is
read from the paper's MeSH headings in PubMed (Humans, Mice, Rats); empty when the record has none.

import_cl.py turns asctb_markers.tsv into `cell expresses gene` statements. Only markers whose row cites a paper are
written; a row's cell must be a G2 cell (data/immunology/cells.tsv), a marker an HGNC id.

Usage: uv run python scripts/immunology/import_asctb.py [--check]
  --check   rebuild from the cached tables and pinned refs, offline, and fail if the committed files differ.
"""
import argparse, collections, csv, io, json, pathlib, re, sys, time, urllib.parse, urllib.request
import xml.etree.ElementTree as ET

ROOT = pathlib.Path(__file__).parents[2]
sys.path.insert(0, str(pathlib.Path(__file__).parent))
import build_lists as bl  # noqa: E402
import import_cl  # noqa: E402

CDN = 'https://cdn.humanatlas.io/digital-objects/asct-b'
# organ -> (version, sha256 of the raw CSV). Latest versions on lod.humanatlas.io, 2026-12-12. The blood table is
# HuBMAP's "blood-pelvis" (there is no other blood table); bone marrow comes as a whole-body and a pelvis table.
TABLES = {
    'blood-pelvis': ('v1.4', '2f040d26a3a77cb2810d0433737225b3597f4fed90650ee7470e343066b17294'),
    'bone-marrow': ('v1.6', 'bea487a53adcf580c7cf48247edfc9cfa401ac1f1cb9e6bfb24b72925dd65be6'),
    'bonemarrow-pelvis': ('v1.3', '246c40412cbabb2f7ba65df381c458e0defdaf8ec19c6458b1b044f88d8e6da4'),
    'lymph-node': ('v1.4', '8df2cbe29b8ca376158b28916930927ed6173df69a3f0641797586ca2e1d9ebe'),
    'palatine-tonsil': ('v1.2', 'e15dbc5536b823255c8bb99ccc6702fc8dfab938fafd668908dc028f7a785c3e'),
    'spleen': ('v1.6', '159d5e9774668af7a19fd3114ed00246e77d12c8dfa80a182a44d5f7a0d28cae'),
    'thymus': ('v1.5', 'd16e238834ee3c89dc4e3117fd01463beb8d1299f8ceb1ca0b3af2fff37fb780'),
}
DATA = ROOT / 'data' / 'immunology'
MARKERS = DATA / 'asctb_markers.tsv'
REFS = DATA / 'asctb_refs.tsv'
HGNC_TSV = DATA / 'asctb_hgnc.tsv'
HGNC_REST = 'https://rest.genenames.org/fetch/hgnc_id'
EUTILS = 'https://eutils.ncbi.nlm.nih.gov/entrez/eutils'
SPECIES = {'Humans': 'human', 'Mice': 'mouse', 'Rats': 'rat'}


def url(organ):
    v, _ = TABLES[organ]
    return f'{CDN}/{organ}/{v}/assets/asct-b-vh-{organ}.csv'


def norm_ref(s):
    """A REF/n/ID value as one key: `PMID:n`, `PMCID:PMCn`, `DOI:10...` (lower case) or `ISBN:...`; None otherwise."""
    s = urllib.parse.unquote(s.strip().rstrip('.'))  # one DOI is written with %2f for its slash
    # Elsevier DOIs typed without their parentheses: s0002-94401061680-x is s0002-9440(10)61680-x
    s = re.sub(r'(?i)/(s\d{4}-\d{3}[\dx])(\d{2})(\d{5}-[\dx])$', r'/\1(\2)\3', s)
    if m := re.fullmatch(r'(?i)PMID:?\s*(\d+)', s): return f'PMID:{m[1]}'
    if m := re.fullmatch(r'(?i)PMCID:?\s*(PMC\d+)', s): return f'PMCID:{m[1].upper()}'
    if m := re.fullmatch(r'(?i)(?:https?://(?:dx\.)?doi\.org/|DOI:\s*)(10\.\S+)', s): return 'DOI:' + m[1].lower()
    if m := re.fullmatch(r'(?i)ISBN:?\s*([\dX-]+)', s): return f'ISBN:{m[1]}'
    # hand-typed links: a PMC article page, or a DOI inside a journal URL or with stray spaces ("10.1182/ blood...")
    if m := re.search(r'/pmc/articles/(PMC\d+)', s): return f'PMCID:{m[1]}'
    if m := re.fullmatch(r'https?://www\.nature\.com/articles/([\w.-]+)', s): return f'DOI:10.1038/{m[1].lower()}'
    if m := re.search(r'(10\.\d{4,9}/\S+)', re.sub(r'(doi\.org/|10\.\d{4,9}/)\s+', r'\1', s)):
        return 'DOI:' + re.sub(r'/full$', '', m[1]).lower()
    return None


def ref_keys(cell):
    """The ref keys of one REF/n/ID cell (several may be joined by ';'), and the parts that are not a paper id."""
    parts = [p.strip() for p in cell.split(';') if p.strip()]
    return [k for p in parts if (k := norm_ref(p))], [p for p in parts if not norm_ref(p)]


def rows(path):
    """(cell, [(marker type, HGNC id, label)], [ref keys], [unparsed refs]) per data row of one table."""
    table = list(csv.reader(open(path, encoding='utf-8')))
    hi = next(i for i, r in enumerate(table) if r and r[0] == 'AS/1')
    head = table[hi]
    ct = [i for i, h in enumerate(head) if re.fullmatch(r'CT/\d+/ID', h)]
    bm = [(i, h.split('/')[0]) for i, h in enumerate(head) if re.fullmatch(r'B(Gene|Protein)/\d+/ID', h)]
    ref = [i for i, h in enumerate(head) if re.fullmatch(r'REF/\d+/ID', h)]
    for r in table[hi + 1:]:
        r = r + [''] * (len(head) - len(r))
        cts = [r[i].strip() for i in ct if r[i].strip()]
        if not cts: continue
        markers = [('gene' if t == 'BGene' else 'protein', r[i].strip(), r[i - 1].strip())
                   for i, t in bm if re.fullmatch(r'HGNC:\d+', r[i].strip())]
        got = [ref_keys(r[i]) for i in ref if r[i].strip()]
        yield cts[-1], markers, [k for ks, _ in got for k in ks], [b for _, bs in got for b in bs]


def esearch_doi(doi):
    """PMIDs PubMed indexes under this DOI."""
    q = urllib.parse.urlencode({'db': 'pubmed', 'term': f'"{doi}"[DOI]', 'retmode': 'json', 'tool': 'biolean'})
    time.sleep(0.4)
    return [int(x) for x in import_cl.get_json(f'{EUTILS}/esearch.fcgi?{q}')['esearchresult']['idlist']]


def efetch(pmids):
    """{pmid: (year, DOI or '', species)} for PubMed records, from their XML: year of the journal issue (or the article
    date), the record's DOI and the species MeSH headings."""
    out = {}
    for i in range(0, len(pmids), 150):
        q = urllib.parse.urlencode({'db': 'pubmed', 'id': ','.join(map(str, pmids[i:i + 150])), 'retmode': 'xml',
                                    'tool': 'biolean'})
        time.sleep(0.4)
        root = ET.fromstring(bl.get(f'{EUTILS}/efetch.fcgi?{q}'))
        if other := [x.tag for x in root if x.tag != 'PubmedArticle']:
            sys.exit(f'PubMed returned records this parser does not read ({", ".join(sorted(set(other)))}) for '
                     f'{pmids[i:i + 150]}; add their fields before pinning')
        for art in root.iter('PubmedArticle'):
            pm = int(art.findtext('MedlineCitation/PMID'))
            year = (art.findtext('.//JournalIssue/PubDate/Year') or art.findtext('.//ArticleDate/Year')
                    or (art.findtext('.//JournalIssue/PubDate/MedlineDate') or '')[:4])
            doi = next((x.text or '' for x in art.iter('ArticleId') if x.get('IdType') == 'doi'), '')
            mesh = {d.text for d in art.iter('DescriptorName')}
            out[pm] = (year, doi.lower(), '|'.join(v for k, v in SPECIES.items() if k in mesh))
    return out


def lookup(keys):
    """{ref key: (PMID or None, year, species)}: PMIDs as given, PMCIDs through NCBI's id converter, DOIs by PubMed's
    DOI index, kept only when the PubMed record's own DOI is the same; ISBNs have none."""
    pm = {}
    pmcids = [k.partition(':')[2] for k in keys if k.startswith('PMCID:')]
    if pmcids:
        q = urllib.parse.urlencode({'ids': ','.join(pmcids), 'format': 'json', 'tool': 'biolean'})
        recs = {x['requested-id']: x.get('pmid') for x in import_cl.get_json(f'{import_cl.IDCONV}?{q}')['records']}
        pm.update({f'PMCID:{v}': int(recs[v]) if recs.get(v) else None for v in pmcids})
    for k in keys:
        if k.startswith('PMID:'): pm[k] = int(k[5:])
        elif k.startswith('DOI:'): pm[k] = esearch_doi(k[4:])
        elif k.startswith('ISBN:'): pm[k] = None
    want = sorted({p for v in pm.values() for p in (v if isinstance(v, list) else [v]) if p})
    recs = efetch(want)
    if lost := [p for p in want if p not in recs]: sys.exit(f'PubMed returned no record for PMIDs {lost}')
    out = {}
    for k, v in pm.items():
        if isinstance(v, list):  # a DOI: keep the record whose own DOI matches
            v = [p for p in v if p in recs and recs[p][1] == k[4:]]
            if len(v) > 1: sys.exit(f'{k}: more than one PubMed record {v}')
            v = v[0] if v else None
        out[k] = (v, recs[v][0], recs[v][2]) if v in recs else (None, '', '')
    return out


def resolve(keys, check):
    """{ref key: (PMID or None, year, species)}, pinned in REFS; missing keys are looked up once."""
    have = {}
    if REFS.exists():
        with open(REFS, newline='', encoding='utf-8') as f:
            have = {r['ref']: (int(r['pmid']) if r['pmid'] else None, r['year'], r['species'])
                    for r in csv.DictReader(f, delimiter='\t')}
    missing = sorted(set(keys) - have.keys())
    if missing and check: sys.exit(f'{len(missing)} ASCT+B refs are not pinned; run without --check')
    if missing: have.update(lookup(missing))
    return {k: have[k] for k in sorted(set(keys))}


def hgnc_get(g):
    """HGNC's records for one id, waiting out its rate limit (HTTP 429)."""
    req = urllib.request.Request(f'{HGNC_REST}/{g[5:]}', headers={'Accept': 'application/json', 'User-Agent': 'biolean'})
    for attempt in range(6):
        time.sleep(0.2)
        try:
            with urllib.request.urlopen(req, timeout=60) as r: return json.load(r)['response']['docs']
        except urllib.error.HTTPError as e:
            if e.code != 429 or attempt == 5: raise
            time.sleep(5 * (attempt + 1))


def hgnc(ids, check):
    """{HGNC id: (approved symbol, the names a table may use for it)}, pinned in HGNC_TSV; missing ids are fetched once
    from HGNC's REST service. The names: approved, previous and alias symbols, approved and previous names, upper case."""
    have = {}
    if HGNC_TSV.exists():
        with open(HGNC_TSV, newline='', encoding='utf-8') as f:
            have = {r['hgnc']: r for r in csv.DictReader(f, delimiter='\t')}
    missing = sorted(set(ids) - have.keys(), key=lambda g: int(g[5:]))
    if missing and check: sys.exit(f'{len(missing)} HGNC ids are not pinned; run without --check')
    try:
        for g in missing:
            docs = hgnc_get(g)
            if len(docs) > 1: sys.exit(f'{g}: HGNC returned {len(docs)} records')
            d = docs[0] if docs else {'symbol': '', 'name': '', 'status': 'no record'}  # an id HGNC never issued
            have[g] = {'hgnc': g, 'symbol': d['symbol'], 'name': d['name'], 'status': d['status'],
                       'other_names': '|'.join(d.get('prev_symbol', []) + d.get('alias_symbol', []) + d.get('prev_name', []))}
    finally:  # keep what was fetched, so a rerun resumes
        if missing:
            with open(HGNC_TSV, 'w', newline='', encoding='utf-8') as f:
                f.write('hgnc\tsymbol\tname\tstatus\tother_names\n')
                for g in sorted(have, key=lambda g: int(g[5:])):
                    r = have[g]; f.write(f'{g}\t{r["symbol"]}\t{r["name"]}\t{r["status"]}\t{r["other_names"]}\n')
    return {g: (have[g]['symbol'], {x.upper() for x in [have[g]['symbol'], have[g]['name'], *have[g]['other_names'].split('|')] if x})
            for g in ids}


def build(check=False):
    with open(DATA / 'cells.tsv', newline='', encoding='utf-8') as f:
        cells = {r['id']: r['label'] for r in csv.DictReader(f, delimiter='\t')}
    stats = collections.Counter()
    found = collections.defaultdict(set)  # (cell, hgnc, organ, marker type) -> ref keys of the rows that state it
    all_keys, cell_rows, cell_ref_rows, unparsed = set(), set(), set(), collections.Counter()
    rows_of = []
    for organ, (v, sha) in TABLES.items():
        path = import_cl.fetch(url(organ), sha, check)
        for cell, markers, keys, bad in rows(path):
            for b in bad: unparsed[b[:40]] += 1
            all_keys.update(keys)
            if cell not in cells: stats['rows of other cells'] += 1; continue
            stats['rows of G2 cells'] += 1
            cell_rows.add(cell)
            if keys: cell_ref_rows.add(cell)
            rows_of.append((organ, cell, markers, keys))
    names = hgnc({g for *_, ms, _ in rows_of for _, g, _ in ms}, check)
    mismatched = collections.Counter()
    for organ, cell, markers, keys in rows_of:
        for t, g, lab in markers:
            # a row whose label is not a name of its HGNC id (GATA3 written with CD79B's id) states neither: left out
            if not names[g][0] or lab and lab.upper() not in names[g][1]:
                mismatched[(g, names[g][0] or 'no HGNC record', lab)] += 1; continue
            found[(cell, g, organ, t)].update(keys)
    refs = resolve(all_keys, check)
    out = io.StringIO()
    w = csv.writer(out, delimiter='\t', lineterminator='\n')
    w.writerow(['cell', 'cell_label', 'hgnc', 'symbol', 'type', 'table', 'pmids', 'species', 'other_refs'])
    for (cell, g, organ, t), keys in sorted(found.items()):
        pm = sorted({refs[k][0] for k in keys if refs[k][0]})
        sp = sorted({s for k in keys if refs[k][0] for s in refs[k][2].split('|') if s})
        other = sorted(k for k in keys if not refs[k][0])
        w.writerow([cell, cells[cell], g, names[g][0], t, f'{organ} {TABLES[organ][0]}', '|'.join(map(str, pm)),
                    '|'.join(sp), '|'.join(other)])
    rf = io.StringIO()
    rf.write('ref\tpmid\tyear\tspecies\n')
    for k, (p, y, s) in refs.items(): rf.write(f'{k}\t{p or ""}\t{y}\t{s}\n')
    return {MARKERS: out.getvalue(), REFS: rf.getvalue()}, stats, cell_rows, cell_ref_rows, refs, unparsed, mismatched


def main():
    ap = argparse.ArgumentParser(description=__doc__.split('\n')[0])
    ap.add_argument('--check', action='store_true')
    check = ap.parse_args().check
    files, stats, cell_rows, cell_ref_rows, refs, unparsed, mismatched = build(check)
    if check:
        stale = [str(p.relative_to(ROOT)) for p, s in files.items() if not p.exists() or p.read_text() != s]
        if stale: sys.exit(f'stale, re-run the script: {stale}')
    else:
        for p, s in files.items(): p.write_text(s)
    by = collections.Counter(k.split(':')[0] for k in refs)
    with_pm = collections.Counter(k.split(':')[0] for k, v in refs.items() if v[0])
    print(f'ASCT+B tables: {", ".join(f"{o} {v}" for o, (v, _) in TABLES.items())}')
    print(f'{stats["rows of G2 cells"]} rows name a G2 cell ({len(cell_rows)} cells; {len(cell_ref_rows)} with a reference); '
          f'{stats["rows of other cells"]} rows name another cell')
    print('references: ' + ', '.join(f'{k} {with_pm[k]} of {n} with a PubMed record' for k, n in sorted(by.items())))
    if mismatched: print(f'markers left out, the label is not a name of the HGNC id ({sum(mismatched.values())} in all): '
                         + ', '.join(f'{g} ({s}) as {lab!r} {n}' for (g, s, lab), n in sorted(mismatched.items())))
    if unparsed: print('unparsed REF ids:', ', '.join(f'{k!r} {n}' for k, n in unparsed.most_common()))


if __name__ == '__main__':
    main()
