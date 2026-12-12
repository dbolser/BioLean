"""Import the human experimental GO annotations of the immune branch into Lean, and print the G2 processes and genes
shares (task G2.3; plan docs/plan-2026-12-goals.md section 2.3).

Rows: the lines of the pinned human GAF (GO release 2026-08-05) that build_lists.py counted for the genes list: a
UniProtKB protein or RNAcentral miRNA, taxon 9606, an experimental evidence code, no NOT, and a GO process inside
immune system process by GO's regulates closure. Each line becomes `gene product <relation> process`:

  relation   the GAF qualifier: involved_in (RO:0002331) or one of the acts_upstream_of family (RO:0002263,
             RO:0002264, RO:0004032 to RO:0004035). These RO relations declare no domain or range.
  context    occurs_in(CL:...), occurs_in(UBERON:...) and occurs_in(GO cellular component) in the annotation
             extension refine the process (`Entity.inCtx`: cell type, anatomy, component). Other extensions
             (has_input, part_of, happens_during, ...) are dropped; dropping a conjunct only weakens the claim. A
             second filler for the same slot is dropped too. "|" separates whole alternative extensions, and each
             alternative is its own statement.
  evidence   one item per paper and GO code: the PMID, its publication year (PubMed), the kind and ECO id from
             `biolean.evidence.lookup` (data/evidence/evidence_codes.tsv).

Lines that give the same claim are one statement with all their evidence. Proteins are `Kind.protein`; a mature miRNA
is a molecule and BioLean has no RNA kind, so miRNAs are `Kind.chemical`.

PMID years are pinned in data/immunology/go_pmid_years.tsv. A PMID missing there is looked up with NCBI E-utilities
(esummary) and added; `--check` never touches the network. The year is PubMed's sort date, the year of the issue: a
paper online in one year and printed in the next gets the later year. Standard library plus `biolean.evidence`.

Usage: uv run python scripts/immunology/import_go.py [--check]
  --check   regenerate in memory and fail if the committed files differ; offline, it stops if a download is not cached.
"""
import argparse, collections, csv, gzip, io, json, pathlib, re, sys, time, urllib.parse, urllib.request

ROOT = pathlib.Path(__file__).parents[2]
sys.path.insert(0, str(pathlib.Path(__file__).parent))
sys.path.insert(0, str(ROOT))
import build_lists as bl  # noqa: E402
from biolean.evidence import lookup  # noqa: E402

DATA = ROOT / 'data' / 'immunology'
YEARS = DATA / 'go_pmid_years.tsv'
OUT_TSV = DATA / 'go_stated.tsv'
OUT_LEAN = ROOT / 'BioLean' / 'Lib' / 'Immune'
PARTS = 4  # statement modules; one module of all 2,856 statements is avoidable build memory
ESUMMARY = 'https://eutils.ncbi.nlm.nih.gov/entrez/eutils/esummary.fcgi'
# Labels of the anatomy in annotation extensions: the UBERON release before GO 2026-08-05.
UBERON_URL = 'https://github.com/obophenotype/uberon/releases/download/v2026-06-23/uberon-basic.obo'
UBERON_SHA256 = 'b27618d347df171d0dbbfc6178217487b98b96424641b8c8b4ece77256e67a14'

# GAF qualifier -> (RO relation, Lean helper stem, English)
QUALS = {
    'involved_in': ('⟨.ro, 2331, false⟩', 'involvedIn', 'involved in'),
    'acts_upstream_of': ('⟨.ro, 2263, false⟩', 'upstreamOf', 'acts upstream of'),
    'acts_upstream_of_or_within': ('⟨.ro, 2264, false⟩', 'upstreamOrWithin', 'acts upstream of or within'),
    'acts_upstream_of_or_within_positive_effect': ('⟨.ro, 4032, false⟩', 'upstreamOrWithinPos',
                                                   'acts upstream of or within, positive effect'),
    'acts_upstream_of_or_within_negative_effect': ('⟨.ro, 4033, false⟩', 'upstreamOrWithinNeg',
                                                   'acts upstream of or within, negative effect'),
    'acts_upstream_of_positive_effect': ('⟨.ro, 4034, false⟩', 'upstreamOfPos', 'acts upstream of, positive effect'),
    'acts_upstream_of_negative_effect': ('⟨.ro, 4035, false⟩', 'upstreamOfNeg', 'acts upstream of, negative effect'),
}
SUBJECT = {'protein': ('protein', 'P'), 'miRNA': ('chemical', 'R')}  # GAF type -> (Lean kind, helper suffix)
SLOTS = ('anatomy', 'cellType', 'component')  # Ctx fields, in `Entity.inCtx`'s order


def lean_name(curie): return re.sub(r'\W', '_', curie)


def lean_str(s): return '"' + s.replace('\\', '\\\\').replace('"', '\\"') + '"'


def slot(filler, go_terms):
    """The Ctx slot of an occurs_in filler, or None."""
    if filler.startswith('CL:'): return 'cellType'
    if filler.startswith('UBERON:'): return 'anatomy'
    if filler.startswith('GO:') and go_terms.get(filler, {}).get('namespace') == 'cellular_component': return 'component'
    return None


def contexts(ext, go_terms, dropped):
    """The contexts (tuples of (slot, filler) in SLOTS order) of a GAF extension column, one per "|" alternative."""
    out = []
    for alt in (ext.split('|') if ext else ['']):
        ctx = {}
        for conj in filter(None, alt.split(',')):
            m = re.fullmatch(r'(\w+)\(([^)]+)\)', conj)
            rel, filler = m.groups() if m else (conj, '')
            s = slot(filler, go_terms) if rel == 'occurs_in' else None
            if s is None: dropped[f'{rel}({filler.split(":")[0]})'] += 1
            elif s in ctx: dropped[f'second occurs_in for {s}'] += 1
            else: ctx[s] = filler
        out.append(tuple((s, ctx[s]) for s in SLOTS if s in ctx))
    return out


def read(go_path, gaf_path):
    """Statements {(gene, qualifier, GO id, context): {(pmid, code)}}, gene info, GO terms and counts."""
    terms, alt, down, reg = bl.ontology(go_path)
    both = {k: down[k] | reg[k] for k in down.keys() | reg.keys()}
    full = bl.closure(bl.PROCESS_ROOT, both) & terms.keys()
    stmts, genes, dropped, lines = collections.defaultdict(set), {}, collections.Counter(), 0
    with gzip.open(gaf_path, 'rt', encoding='utf-8') as f:
        for line in f:
            if line.startswith('!'): continue
            c = line.rstrip('\n').split('\t')
            db, acc, symbol, qual, go, ref, code, typ, taxon = c[0], c[1], c[2], c[3], c[4], c[5], c[6], c[11], c[12]
            go = alt.get(go, go)
            # the same filter as build_lists.gene_list, so the genes here are the 1,364 of genes.tsv
            if code not in bl.EXPERIMENTAL or 'NOT' in qual.split('|') or go not in full: continue
            if (db, typ) not in bl.GENE_TYPES or taxon.split('|')[0] != 'taxon:9606': continue
            if qual not in QUALS: sys.exit(f'unknown GAF qualifier {qual!r}')
            pmids = [r for r in ref.split('|') if r.startswith('PMID:')]
            if len(pmids) != 1: sys.exit(f'expected one PMID, got {ref!r}')
            lines += 1
            gene = f'{db}:{acc}'
            genes.setdefault(gene, (symbol, typ))
            for ctx in contexts(c[15] if len(c) > 15 else '', terms, dropped):
                stmts[(gene, qual, go, ctx)].add((int(pmids[0][5:]), code))
    return stmts, genes, terms, down, dropped, lines


def years(pmids, offline, path=YEARS, unknown_ok=False):
    """PMID -> publication year, from the pinned file `path`; missing PMIDs are fetched from PubMed and pinned.
    With `unknown_ok`, a PMID PubMed does not know (a typo in the source) is pinned with year 0 instead of stopping."""
    have = {}
    if path.exists():
        with open(path, newline='', encoding='utf-8') as f:
            have = {int(r['pmid']): int(r['year']) for r in csv.DictReader(f, delimiter='\t')}
    missing = sorted(set(pmids) - have.keys())
    if missing and offline: sys.exit(f'{len(missing)} PMIDs have no pinned year; run without --check')
    for i in range(0, len(missing), 200):
        batch = missing[i:i + 200]
        body = urllib.parse.urlencode({'db': 'pubmed', 'id': ','.join(map(str, batch)), 'retmode': 'json',
                                       'tool': 'biolean'}).encode()
        req = urllib.request.Request(ESUMMARY, data=body, headers={'User-Agent': 'biolean-go-import'})
        with urllib.request.urlopen(req, timeout=120) as r: res = json.load(r)['result']
        for p in batch:
            doc = res.get(str(p), {})
            m = re.match(r'(\d{4})', doc.get('sortpubdate') or doc.get('pubdate') or '')
            if not m and not unknown_ok: sys.exit(f'PubMed gives no year for PMID {p}: {doc.get("error", doc)}')
            have[p] = int(m[1]) if m else 0
        time.sleep(0.4)  # NCBI asks for at most 3 requests a second without a key
    if missing:
        with open(path, 'w', newline='', encoding='utf-8') as f:
            f.write('pmid\tyear\n')
            for p in sorted(have): f.write(f'{p}\t{have[p]}\n')
    return have


HEADER = '''/-! # GO human immune annotations: {what}

Generated by `scripts/immunology/import_go.py` from GO release {release} (`HUMAN-uniprot.gaf.gz`, sha256 {sha}).
Do not edit.

{doc} -/
'''


def emit_entities(ents, sha):
    out = io.StringIO()
    out.write('import BioLean.Evidence\n\n')
    out.write(HEADER.format(what='entities', release=bl.GO_RELEASE, sha=sha[:12], doc=(
        f'The {len(ents)} terms the imported annotations name: gene products (UniProtKB proteins; RNAcentral miRNAs as '
        'chemicals, BioLean has no RNA kind), GO processes and the cell types, anatomy and GO components of their '
        'contexts. Gene products are labelled by their GAF symbol, terms by their released label.')))
    out.write('\nnamespace BioLean.Immune.GO\n\n')
    for c in sorted(ents):
        k, label = ents[c]
        out.write(f'def {lean_name(c)} : Entity .{k} := ⟨{lean_str(c)}, {lean_str(label)}⟩\n')
    out.write('\nend BioLean.Immune.GO\n')
    return out.getvalue()


def emit_helpers(used, sha):
    """The helpers every statement module uses: evidence per GO code, and one statement maker per relation and kind."""
    out = io.StringIO()
    out.write('import BioLean.Evidence\n\n')
    out.write(HEADER.format(what='helpers', release=bl.GO_RELEASE, sha=sha[:12], doc='''
One evidence maker per GO evidence code: the paper, its year, the kind and ECO id from
`data/evidence/evidence_codes.tsv` (`biolean.evidence.lookup`). One statement maker per GAF relation and subject kind,
so `Rel.accepts` is decided once per helper, not once per statement.'''.strip()))
    out.write(f'''
namespace BioLean.Immune.GO
open BioLean

def release : String := "GO release {bl.GO_RELEASE}"

''')
    for code in sorted(used['codes']):
        e = lookup(code)
        out.write(f'/-- GO {code}: {e.eco_label} ({e.eco_id}). -/\n'
                  f'def {code} (pmid year : Nat) : Evidence :=\n'
                  f'  {{ pmid, year, kind := {e.lean_kind}, eco := some {lean_str(e.eco_id)}, '
                  f'note := s!"GO {code}, {{release}}" }}\n\n')
    out.write('def stmt (c : Claim) (ev : List Evidence) : Statement :=\n'
              '  { id := s!"GO:{c}", text := toString c, claim := c, evidence := ev }\n\n'
              'abbrev E := Entity\n')
    for qual, typ in sorted(used['helpers']):
        rel, stem, _ = QUALS[qual]
        kind, suf = SUBJECT[typ]
        out.write(f'def {stem}{suf} (a : E .{kind}) (b : E .process) := stmt (.rel {rel} a b)\n')
    out.write('\n/-- One gene product and its imported statements. -/\n'
              'structure Gene where\n  curie : String\n  statements : List Statement\n\nend BioLean.Immune.GO\n')
    return out.getvalue()


def statement_line(key, ev, genes, years_):
    gene, qual, go, ctx = key
    _, stem, _ = QUALS[qual]
    obj = lean_name(go)
    if ctx: obj = f'({obj}.inCtx {{ {", ".join(f"{s} := {lean_name(f)}" for s, f in ctx)} }})'
    items = ', '.join(f'{code} {p} {years_[p]}' for p, code in sorted(ev))
    return f'{stem}{SUBJECT[genes[gene][1]][1]} {lean_name(gene)} {obj} [{items}]'


def emit_part(i, gene_ids, by_gene, genes, years_, sha):
    out = io.StringIO()
    out.write('import BioLean.Lib.Immune.GOEntities\nimport BioLean.Lib.Immune.GOHelpers\n\n')
    n = sum(len(by_gene[g]) for g in gene_ids)
    out.write(HEADER.format(what=f'statements, part {i}', release=bl.GO_RELEASE, sha=sha[:12], doc=(
        f'{len(gene_ids)} gene products and their {n} statements. Each is `gene product <relation> process`, the process '
        'refined by any cell, anatomy or component the annotation names, with one evidence item per paper and GO code.')))
    out.write('\nnamespace BioLean.Immune.GO\nopen BioLean\n\n')
    for g in gene_ids:
        out.write(f'/-- {genes[g][0]} -/\ndef gene_{lean_name(g)} : Gene := ⟨{lean_str(g)}, [\n  ')
        out.write(',\n  '.join(statement_line(k, by_gene[g][k], genes, years_) for k in sorted(by_gene[g])))
        out.write(']⟩\n\n')
    out.write(f'def part{i} : List Gene := [\n  ' + ',\n  '.join(f'gene_{lean_name(g)}' for g in gene_ids) + ']\n\n')
    out.write('end BioLean.Immune.GO\n')
    return out.getvalue()


def emit_index(nparts, counts, sha):
    out = io.StringIO()
    out.write(''.join(f'import BioLean.Lib.Immune.GOAnnotations{i}\n' for i in range(1, nparts + 1)) + '\n')
    out.write(HEADER.format(what='index', release=bl.GO_RELEASE, sha=sha[:12], doc=f'''The {counts["genes"]} gene products of the G2 genes list (`data/immunology/genes.tsv`) and their {counts["statements"]}
statements, from {counts["lines"]} GAF lines citing {counts["pmids"]} papers.

G2 genes share: {counts["genes_stated"]} of {counts["genes_list"]} gene products have a statement.
G2 processes share: {counts["proc_stated"]} of {counts["proc_list"]} immune processes are the process of at least one
statement (the rest of the statements are about regulation terms, which GO links by `regulates`).
{counts["single"]} of the {counts["statements"]} statements rest on a single paper.'''))
    out.write('\nnamespace BioLean.Immune.GO\nopen BioLean\n\n')
    out.write('/-- Every imported gene product, in the order of the G2 genes list. -/\ndef genes : List Gene :=\n  '
              + ' ++ '.join(f'part{i}' for i in range(1, nparts + 1)) + '\n\n')
    out.write('def statements : List Statement := genes.flatMap (·.statements)\n\n')
    out.write(f'''/-! The counts the script printed, checked by the kernel. -/
theorem genes_length : genes.length = {counts["genes"]} := by decide +kernel
theorem with_statements : (genes.filter (!·.statements.isEmpty)).length = {counts["genes_stated"]} := by decide +kernel
theorem statements_length : statements.length = {counts["statements"]} := by decide +kernel

end BioLean.Immune.GO
''')
    return out.getvalue()


def main():
    ap = argparse.ArgumentParser(description=__doc__.split('\n')[0])
    ap.add_argument('--check', action='store_true')
    check = ap.parse_args().check
    bl.URL['uberon'] = UBERON_URL
    def source(key):
        """The cached download of bl.URL[key]; --check stops rather than download it."""
        path = bl.CACHE / bl.hashlib.sha256(bl.URL[key].encode()).hexdigest()[:12] / bl.URL[key].rsplit('/', 1)[-1]
        if check and not path.exists(): sys.exit(f'{bl.URL[key]} is not cached; run without --check once')
        return bl.fetch(key)
    go_path, gaf_path, cl_path, uberon_path = (source(k) for k in ('go', 'gaf', 'cl', 'uberon'))
    if bl.sha256(uberon_path) != UBERON_SHA256: sys.exit(f'{uberon_path}: sha256 differs from the pinned uberon-basic.obo')
    sha = bl.sha256(gaf_path)
    pinned = {s['url']: s['sha256'] for e in json.loads((DATA / 'manifest.json').read_text()) for s in e['sources']}
    for key, p in (('go', go_path), ('gaf', gaf_path), ('cl', cl_path)):
        if bl.sha256(p) != pinned[bl.URL[key]]: sys.exit(f'{p}: sha256 differs from data/immunology/manifest.json')
    stmts, genes, terms, down, dropped, lines = read(go_path, gaf_path)
    years_ = years({p for ev in stmts.values() for p, _ in ev}, check)
    labels = {t['id']: t['name'] for p in (cl_path, uberon_path) for t in bl.obo.terms(p) if t['id'][:3] in ('CL:', 'UBE')}

    with open(DATA / 'genes.tsv', newline='', encoding='utf-8') as f:
        gene_list = [r['id'] for r in csv.DictReader(f, delimiter='\t')]
    with open(DATA / 'processes.tsv', newline='', encoding='utf-8') as f:
        proc_list = [(r['id'], r['label']) for r in csv.DictReader(f, delimiter='\t')]
    if set(genes) != set(gene_list): sys.exit('the GAF gene products differ from data/immunology/genes.tsv')

    by_gene = collections.defaultdict(dict)
    ents, used = {}, {'codes': set(), 'helpers': set()}
    for (gene, qual, go, ctx), ev in stmts.items():
        by_gene[gene][(gene, qual, go, ctx)] = ev
        ents[gene] = (SUBJECT[genes[gene][1]][0], genes[gene][0])
        ents[go] = ('process', terms[go]['name'])
        for s, f in ctx:
            label = terms[f]['name'] if s == 'component' else labels.get(f)
            if label is None: sys.exit(f'no label for {f} in the pinned CL or UBERON release')
            ents[f] = ({'cellType': 'cellType', 'anatomy': 'anatomy', 'component': 'component'}[s], label)
        used['codes'] |= {code for _, code in ev}
        used['helpers'].add((qual, genes[gene][1]))

    # per process and per gene: statements and distinct papers
    papers = lambda keys: len({p for k in keys for p, _ in stmts[k]})
    proc_keys, gene_keys = collections.defaultdict(list), collections.defaultdict(list)
    for k in stmts: proc_keys[k[2]].append(k); gene_keys[k[0]].append(k)
    rows = io.StringIO()
    w = csv.writer(rows, delimiter='\t', lineterminator='\n')
    w.writerow(['list', 'id', 'label', 'statements', 'papers'])
    for pid, label in proc_list: w.writerow(['processes', pid, label, len(proc_keys[pid]), papers(proc_keys[pid])])
    for g in gene_list: w.writerow(['genes', g, genes[g][0], len(gene_keys[g]), papers(gene_keys[g])])

    counts = dict(genes=len(gene_list), genes_list=len(gene_list), statements=len(stmts), lines=lines,
                  pmids=len({p for ev in stmts.values() for p, _ in ev}),
                  genes_stated=sum(1 for g in gene_list if gene_keys[g]), proc_list=len(proc_list),
                  proc_stated=sum(1 for p, _ in proc_list if proc_keys[p]),
                  single=sum(1 for ev in stmts.values() if len({p for p, _ in ev}) == 1))
    size = -(-len(gene_list) // PARTS)
    chunks = [gene_list[i:i + size] for i in range(0, len(gene_list), size)]
    files = {OUT_TSV: rows.getvalue(), OUT_LEAN / 'GOEntities.lean': emit_entities(ents, sha),
             OUT_LEAN / 'GOHelpers.lean': emit_helpers(used, sha),
             OUT_LEAN / 'GOAnnotations.lean': emit_index(len(chunks), counts, sha)}
    for i, ids in enumerate(chunks, 1):
        files[OUT_LEAN / f'GOAnnotations{i}.lean'] = emit_part(i, ids, by_gene, genes, years_, sha)
    if check:
        stale = [str(p.relative_to(ROOT)) for p, s in files.items() if not p.exists() or p.read_text() != s]
        if stale: sys.exit(f'stale, re-run the script: {stale}')
    else:
        OUT_LEAN.mkdir(parents=True, exist_ok=True)
        for p, s in files.items(): p.write_text(s)

    pct = lambda a, b: f'{a} of {b}, {100 * a / b:.1f} percent'
    one_paper = lambda keys_by: sum(1 for ks in keys_by.values() if ks and papers(ks) == 1)
    proc_in = {p: proc_keys[p] for p, _ in proc_list}
    print(f'GO release {bl.GO_RELEASE}: {lines} GAF lines, {counts["statements"]} statements, '
          f'{counts["pmids"]} papers, {len(ents)} entities, {len(chunks)} statement modules')
    print(f'G2 processes share (an immune process with a statement): {pct(counts["proc_stated"], len(proc_list))}')
    # beside the headline: a process with an involved_in statement on a descendant by is_a or part_of follows by is_a
    # inheritance and RO's involved_in o part_of chain, but is not stated (the acts_upstream_of family has no such chain)
    involved = {k[2] for k in stmts if k[1] == 'involved_in'}
    derivable = sum(1 for p, _ in proc_list if proc_keys[p] or involved & bl.closure(p, down))
    print(f'  beside it, derivable from a statement about a descendant (is_a, part_of): {pct(derivable, len(proc_list))}')
    print(f'G2 genes share (a gene product with a statement): {pct(counts["genes_stated"], len(gene_list))}')
    print(f'single paper: {pct(counts["single"], counts["statements"])} statements; '
          f'{one_paper(proc_in)} of {counts["proc_stated"]} stated processes and '
          f'{one_paper(gene_keys)} of {counts["genes_stated"]} genes rest on one paper')
    print('statements by relation:', ', '.join(f'{QUALS[q][2]} {n}' for q, n in
                                                collections.Counter(k[1] for k in stmts).most_common()))
    print('with context:', ', '.join(f'{s} {n}' for s, n in collections.Counter(
        s for k in stmts for s, _ in k[3]).most_common()))
    print('extension parts dropped (once per alternative):', ', '.join(f'{r} {n}' for r, n in dropped.most_common()))


if __name__ == '__main__':
    main()
