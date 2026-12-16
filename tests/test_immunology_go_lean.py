"""G2.3: the GO annotation import covers every G2 gene product, its evidence is mapped through the C4 table, and the
summary it prints agrees with the Lean it generated."""
import collections, csv, pathlib, re, subprocess, sys

import pytest

from biolean.evidence import lookup

ROOT = pathlib.Path(__file__).parents[1]
DATA = ROOT / 'data' / 'immunology'
LEAN = ROOT / 'BioLean' / 'Lib' / 'Immune'
SCRIPT = ROOT / 'scripts' / 'immunology' / 'import_go.py'
PARTS = sorted(LEAN.glob('GOAnnotations[0-9]*.lean')) + [LEAN / 'GOAnnotationsOthers.lean']
STMT = re.compile(r'^  (\w+?)([PR]) (\w+) (\(?GO_\d{7}[^\[]*) \[(.*)\]', re.M)


def tsv(name):
    with open(DATA / name, newline='', encoding='utf-8') as f:
        return list(csv.DictReader(f, delimiter='\t'))


def statements():
    """(helper, subject, object expression, evidence items) of every generated statement."""
    return [(h + k, s, o.strip(), re.findall(r'(\w+) (\d+) (\d+)', ev))
            for p in PARTS for h, k, s, o, ev in STMT.findall(p.read_text())]


def test_every_g2_gene_is_imported_in_list_order():
    """The G2 genes in list order, then (G2.19b) the gene products with no experimental line, none on the list."""
    ids = [r['id'] for r in tsv('genes.tsv')]
    defined = [m for p in PARTS for m in re.findall(r'^def gene_(\S+) : Gene := ⟨"([^"]+)"', p.read_text(), re.M)]
    others = [r['id'] for r in tsv('go_stated.tsv') if r['list'] == 'other gene products']
    assert [curie for _, curie in defined] == ids + others
    assert others == sorted(others) and not set(others) & set(ids)
    assert all(name == re.sub(r'\W', '_', curie) for name, curie in defined)
    index = (LEAN / 'GOAnnotations.lean').read_text()
    assert re.search(rf'theorem others_length : others.length = {len(others)} ', index)


def test_summary_tsv_matches_the_lean():
    stmts = statements()
    rows = tsv('go_stated.tsv')
    assert sum(int(r['statements']) for r in rows if r['list'] != 'processes') == len(stmts)
    stated = {re.search(r'GO_(\d{7})', o)[1] for _, _, o, _ in stmts}
    procs = [r for r in rows if r['list'] == 'processes']
    assert [r['id'] for r in procs] == [r['id'] for r in tsv('processes.tsv')]
    assert {r['id'][3:] for r in procs if int(r['statements'])} == stated & {r['id'][3:] for r in procs}
    index = (LEAN / 'GOAnnotations.lean').read_text()
    assert re.search(rf'theorem statements_length : statements.length = {len(stmts)} ', index)
    assert re.search(rf'theorem genes_length : genes.length = {len(tsv("genes.tsv"))} ', index)


def test_evidence_uses_the_c4_table_and_pinned_years():
    helpers = (LEAN / 'GOHelpers.lean').read_text()
    years = {r['pmid']: r['year'] for r in tsv('go_pmid_years.tsv')}
    makers = re.findall(r'def (\w+) \(pmid year : Nat\) : Evidence :=\n  \{ pmid, year, kind := \.(\w+), '
                        r'eco := some "(ECO:\d{7})"', helpers)
    for code, kind, eco in makers:
        assert (lookup(code).kind, lookup(code).eco_id) == (kind, eco)
    defined = set(re.findall(r'^def (\w+) \(pmid year : Nat\)', helpers, re.M))
    assert defined and len(defined) == len(makers)
    for _, _, _, ev in statements():
        assert ev
        for code, pmid, year in ev:
            assert code in defined and years[pmid] == year


def test_context_comes_only_from_cell_anatomy_and_component():
    for _, _, obj, _ in statements():
        if '.inCtx' in obj:
            fields = re.findall(r'(\w+) := (\w+)', obj)
            assert fields and all(f in ('anatomy', 'cellType', 'component') for f, _ in fields), obj


def test_generated_files_are_current():
    """Regenerates from the cached GO files; skipped when the downloads are not cached."""
    sys.path.insert(0, str(SCRIPT.parent))
    import import_go
    bl = import_go.bl
    bl.URL['uberon'] = import_go.UBERON_URL
    for key in ('go', 'gaf', 'cl', 'uberon'):
        name = bl.URL[key].rsplit('/', 1)[-1]
        if not (bl.CACHE / bl.hashlib.sha256(bl.URL[key].encode()).hexdigest()[:12] / name).exists():
            pytest.skip(f'{name} not cached; run scripts/immunology/import_go.py once')
    subprocess.run([sys.executable, str(SCRIPT), '--check'], check=True, capture_output=True)


def test_other_library_tables_share_one_shape_and_count_as_go_stated_says():
    """G2.19a: the cells, Reactome and GO-CAM importers write their processes in one shape, and go_stated.tsv's
    `other_libraries` names exactly the rows with a paper and a human or unstated species."""
    cols = ['process', 'subject', 'route', 'relation', 'species', 'papers']
    counted = collections.defaultdict(set)
    for lib in ('cells', 'reactome', 'gocam'):
        rows = tsv(f'{lib}_processes.tsv')
        assert rows and list(rows[0]) == cols
        for r in rows:
            assert re.fullmatch(r'GO:\d{7}', r['process']) and all(p.isdigit() for p in filter(None, r['papers'].split('|')))
            if r['papers'] and r['species'] in ('human', 'unstated'): counted[r['process']].add(f'{lib}:{r["route"]}')
    procs = [r for r in tsv('go_stated.tsv') if r['list'] == 'processes']
    assert all(set(r['other_libraries'].split()) == counted.get(r['id'], set()) for r in procs)
    index = (LEAN / 'GOAnnotations.lean').read_text()
    share = sum(1 for r in procs if int(r['statements']) or r['other_libraries'])
    assert re.search(rf'G2 processes share:\s+{share} of {len(procs)},', index)


def test_other_codes_cite_a_paper_and_others_have_no_experiment():
    """G2.19b: an evidence item under a non-experimental code cites a paper that is not PAINT's, and a gene product
    outside the genes list has only such items."""
    sys.path.insert(0, str(SCRIPT.parent))
    import build_lists as bl
    stmts = statements()
    others = {re.sub(r'\W', '_', r['id']) for r in tsv('go_stated.tsv') if r['list'] == 'other gene products'}
    assert others
    for _, subject, _, ev in stmts:
        for code, pmid, _ in ev:
            if code not in bl.EXPERIMENTAL: assert int(pmid) not in (0, 21873635)
        if subject in others: assert all(code not in bl.EXPERIMENTAL for code, _, _ in ev)
