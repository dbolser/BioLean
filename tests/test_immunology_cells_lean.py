"""G2.2: the Cell Ontology import covers every G2 immune cell, and its summary agrees with the Lean it generated."""
import csv, hashlib, json, pathlib, re, subprocess, sys

import pytest

ROOT = pathlib.Path(__file__).parents[1]
DATA = ROOT / 'data' / 'immunology'
LEAN = ROOT / 'BioLean' / 'Lib' / 'Immune' / 'Cells.lean'
GO_LEAN = ROOT / 'BioLean' / 'Lib' / 'Immune' / 'CellGOFunctions.lean'
MARK_LEAN = ROOT / 'BioLean' / 'Lib' / 'Immune' / 'CellMarkers.lean'
SCRIPT = ROOT / 'scripts' / 'immunology' / 'import_cl.py'
ASCTB = ROOT / 'scripts' / 'immunology' / 'import_asctb.py'
QUOTE_LEAN = ROOT / 'BioLean' / 'Lib' / 'Immune' / 'CellQuotes.lean'
QUOTES = ROOT / 'scripts' / 'immunology' / 'cell_quotes.py'
MARK = r'(?:Cell\.quote \w+ <\| )?(?:Cell\.mark \w+ <\| )?'  # G2.16b quotes, G2.16c HuBMAP markers: added last


def has_function(r):
    return any(int(r[k]) > 0 for k in ('functions', 'go_functions', 'gocam_functions', 'mouse_go_functions',
                                       'def_text_functions', 'search_functions', 'logdef_functions', 'quoted_functions'))  # G2.17h


def has_marker(r):
    return int(r['markers']) > 0 or int(r['hubmap_markers']) > 0 or int(r['quoted_markers']) > 0  # G2.18a candidates


def tsv(name):
    with open(DATA / name, newline='', encoding='utf-8') as f:
        return list(csv.DictReader(f, delimiter='\t'))


def test_every_g2_cell_is_imported():
    ids = [r['id'] for r in tsv('cells.tsv')]
    stated = tsv('cells_stated.tsv')
    assert [r['id'] for r in stated] == ids
    lean = LEAN.read_text()
    defined = re.findall(r'^def cell_(CL_\d{7}) : Cell', lean, re.M)
    assert defined == [i.replace(':', '_') for i in ids]


def test_lean_pins_the_summary_counts():
    stated = tsv('cells_stated.tsv')
    lean = LEAN.read_text()
    pinned = dict(re.findall(r'theorem with_(\w+) : .* = (\d+) := by decide', lean))
    assert int(pinned['lineage']) == sum(int(r['lineage']) > 0 for r in stated)
    assert int(pinned['markers']) == sum(has_marker(r) for r in stated)
    assert int(pinned['functions']) == sum(has_function(r) for r in stated)
    all3 = sum(int(r['lineage']) > 0 and has_marker(r) and has_function(r) for r in stated)
    assert re.search(rf'theorem with_all : .*\n    {all3} := by decide', lean)
    assert re.search(rf'theorem cells_length : cells.length = {len(stated)} ', lean)


def test_each_statement_cites_its_cl_axiom():
    lean = LEAN.read_text()
    assert 'kind := .curatedDb, eco := some "ECO:0000305"' in lean and 'Cell Ontology releases/' in lean
    # every statement is a helper applied to (how CL states it, the cell, the object), and the cell is the declared one
    bodies = re.findall(rf'^def cell_(CL_\d{{7}}) : Cell := {MARK}(?:Cell\.go (?:\w+|\([^)]*\)) <\| )?(?:Cell\.cite \[[^]]*\] )?⟨(\w+),\n(.*?)⟩\n', lean, re.M | re.S)
    assert len(bodies) == len(tsv('cells.tsv'))
    for decl, ctor, body in bodies:
        assert ctor == decl
        items = re.findall(r'(\w+) \.(\w+) (\w+) (\w+)', body)
        assert len(items) == body.count(' .'), decl
        for helper, how, subject, obj in items:
            assert how in ('subclass', 'equivalence', 'inferred') and subject == decl, (decl, helper, how, subject)


def test_definition_papers_are_cited():
    """G2.12: each cell cites exactly the PMIDs of its row in cells_stated.tsv, each with a pinned year."""
    lean = LEAN.read_text()
    with open(DATA / 'cells_pmid_years.tsv', newline='', encoding='utf-8') as f:
        years = {r['pmid']: r['year'] for r in csv.DictReader(f, delimiter='\t')}
    cited = {c: re.findall(r'\((\d+), (\d{4})\)', ps)
             for c, ps in re.findall(rf'^def cell_(CL_\d{{7}}) : Cell := {MARK}(?:Cell\.go (?:\w+|\([^)]*\)) <\| )?(?:Cell\.cite \[([^]]*)\] )?⟨', lean, re.M)}
    stated = tsv('cells_stated.tsv')
    for r in stated:
        want = [p for p in r['def_pmids'].split('|') if p]
        got = cited[r['id'].replace(':', '_')]
        assert [p for p, _ in got] == want, r['id']
        assert all(years[p] == y for p, y in got), r['id']
    go_pmids = set(re.findall(r'\b(?:go[A-Z]+|cam\d{7}|mgi[A-Z]+|defText|fnPaper|ld[A-Z]+) ([1-9]\d*) \d{4} "', GO_LEAN.read_text()))
    go_pmids |= set(re.findall(r'\bhub ([1-9]\d*) \d{4} "', MARK_LEAN.read_text()))
    go_pmids |= set(re.findall(r'\bquote ([1-9]\d*) \d{4} "', QUOTE_LEAN.read_text()))
    assert set(years) == {p for r in stated for p in r['def_pmids'].split('|') if p} | go_pmids
    pinned = dict(re.findall(r'theorem with_(\w+) : .* = (\d+) := by decide', lean))
    # cells whose lineage has a paper: the definition's, or a checked quote (G2.16b)
    assert int(pinned['paper']) == sum(bool(r['def_pmids']) or int(r['quoted_lineage']) > 0 for r in stated)
    all_paper = sum(bool(r['def_pmids']) and int(r['lineage']) > 0 and has_marker(r) and has_function(r)
                    for r in stated)
    # G2.16b: a cell with no definition paper counts when quotes (or HuBMAP, GO) give each group a paper
    fn_paper = ('go_functions', 'mouse_go_functions', 'def_text_functions', 'logdef_functions', 'quoted_functions')
    quoted = sum(not r['def_pmids'] and int(r['quoted_lineage']) > 0 and has_marker(r) and has_function(r)
                 and (int(r['hubmap_markers']) > 0 or int(r['quoted_markers']) > 0)
                 and any(int(r[k]) > 0 for k in fn_paper) for r in stated)
    assert int(pinned['all_paper']) == all_paper + quoted


def test_go_functions():
    """G2.14: each cell with GO functions gets exactly its list, after `Cell.cite`, one statement per GO term, each
    `cell capable_of term` with at least one paper."""
    lean, go = LEAN.read_text(), GO_LEAN.read_text()
    stated = {r['id'].replace(':', '_'): int(r['go_functions']) for r in tsv('cells_stated.tsv')}
    used = dict(re.findall(r'^def cell_(CL_\d{7}) : Cell := ' + MARK + r'Cell\.go \(?go_(CL_\d{7})[ )]', lean, re.M))
    assert all(k == v for k, v in used.items())
    assert set(used) == {c for c, n in stated.items() if n}
    lists = re.findall(r'^def go_(CL_\d{7}) : List Statement := \[\n(.*?)\]\n\n', go, re.M | re.S)
    assert {c for c, _ in lists} == set(used)
    for cell, body in lists:
        items = re.findall(r'^  (goCapableOf[PF]) (CL_\d{7}) (GO_\d{7})\n    \[(.*?)\]', body, re.M | re.S)
        assert len(items) == stated[cell], cell
        assert all(c == cell and re.search(r'go[A-Z]+ [1-9]\d* \d{4} "', ev) for _, c, _, ev in items), cell


def test_mouse_functions():
    """G2.17: each cell with mouse GO functions gets exactly its list in `Cell.go`; each statement is
    `mouse cell capable_of term` with mouse evidence citing a paper, and the kernel checks the taxa agree."""
    lean, go = LEAN.read_text(), GO_LEAN.read_text()
    stated = {r['id'].replace(':', '_'): int(r['mouse_go_functions']) for r in tsv('cells_stated.tsv')}
    used = dict(re.findall(r'^def cell_(CL_\d{7}) : Cell := ' + MARK + r'Cell\.go \(?(?:\w+ \+\+ )*mgi_(CL_\d{7})(?: \+\+ \w+)*\)? <\|', lean, re.M))
    assert all(k == v for k, v in used.items())
    assert set(used) == {c for c, n in stated.items() if n}
    lists = re.findall(r'^def mgi_(CL_\d{7}) : List Statement := \[\n(.*?)\]\n\n', go, re.M | re.S)
    assert {c for c, _ in lists} == set(used)
    for cell, body in lists:
        items = re.findall(r'^  (mgiCapableOf[PF]) (CL_\d{7}) (GO_\d{7})\n    \[(.*?)\]', body, re.M | re.S)
        assert len(items) == stated[cell], cell
        assert all(c == cell and re.search(r'mgi[A-Z]+ [1-9]\d* \d{4} "', ev) for _, c, _, ev in items), cell
    assert 'taxon := some Taxa.mouse' in go and 'inCtx { taxon := Taxa.mouse }' in go
    assert re.search(r'^#guard \((mgi_CL_\d{7}( \+\+ )?)+\)\.all Statement\.taxonConsistent$', go, re.M)
    stated_rows = tsv('cells_stated.tsv')
    pinned = dict(re.findall(r'theorem with_(\w+) : .* = (\d+) :=', lean))
    human_def = set()
    for name in ('cell_def_functions.tsv', 'cell_function_papers.tsv'):  # G2.17b, and G2.17d's searched papers
        with open(DATA / name, newline='', encoding='utf-8') as f:
            human_def |= {r['id'] for r in csv.DictReader((l for l in f if not l.startswith('#')), delimiter='\t')
                          if r['verdict'] == 'accepted' and r['taxon'] == 'human'}
    base = lambda r: bool(r['def_pmids']) and int(r['lineage']) > 0 and has_marker(r)
    # functions with a paper for sure (CL axioms carry the definition's; GO annotations, logical definitions and human
    # definition text their own)
    sure = sum(base(r) and (int(r['functions']) > 0 or int(r['go_functions']) > 0 or int(r['logdef_functions']) > 0
                            or r['id'] in human_def)
               for r in stated_rows)
    # plus GO-CAM functions (whose items may cite only a GO_REF) and quoted candidate functions (G2.17h/G2.17e; some mouse)
    most = sum(base(r) and (int(r['functions']) > 0 or int(r['go_functions']) > 0 or int(r['gocam_functions']) > 0
                            or int(r['logdef_functions']) > 0 or int(r['quoted_functions']) > 0
                            or r['id'] in human_def) for r in stated_rows)
    # plus cells with no definition paper whose lineage has a checked quote (G2.16b; some may be mouse quotes)
    most += sum(not r['def_pmids'] and int(r['quoted_lineage']) > 0 for r in stated_rows)
    assert sure <= int(pinned['all_paper_no_mouse']) <= most < int(pinned['all_paper'])


def test_definition_text_functions():
    """G2.17b: each accepted row of cell_def_functions.tsv is one `cell capable_of process` in the cell's `deftext_` list
    in `Cell.go`, citing the row's paper with its quote; mouse-evidence rows are stated in a mouse context."""
    lean, go = LEAN.read_text(), GO_LEAN.read_text()
    with open(DATA / 'cell_def_functions.tsv', newline='', encoding='utf-8') as f:
        rows = [r for r in csv.DictReader((l for l in f if not l.startswith('#')), delimiter='\t')]
    acc = [r for r in rows if r['verdict'] == 'accepted']
    assert acc and all(r['pmid'] and r['quote'] and r['go_id'].startswith('GO:') for r in acc)
    stated = {r['id'].replace(':', '_'): int(r['def_text_functions']) for r in tsv('cells_stated.tsv')}
    assert {c for c, n in stated.items() if n} == {r['id'].replace(':', '_') for r in acc}
    used = dict(re.findall(r'^def cell_(CL_\d{7}) : Cell := ' + MARK + r'Cell\.go \(?(?:\w+ \+\+ )*deftext_(CL_\d{7})(?: \+\+ \w+)*\)? <\|', lean, re.M))
    assert all(k == v for k, v in used.items()) and set(used) == {c for c, n in stated.items() if n}
    for r in acc:
        c = r['id'].replace(':', '_')
        body = re.search(rf'^def deftext_{c} : List Statement := \[\n(.*?)\]\n\n', go, re.M | re.S)[1]
        helper = 'defMouseCapableOfP' if r['taxon'] == 'mouse' else 'defCapableOfP'
        assert f'{helper} {c} {r["go_id"].replace(":", "_")}\n    [defText {r["pmid"]} ' in body, c
        assert r['quote'].replace('"', '\\"') in body, c
        assert body.rstrip().endswith('(some Taxa.mouse)]') == (r['taxon'] == 'mouse'), c
    assert re.search(r'^#guard \((deftext_CL_\d{7}( \+\+ )?)+\)\.all Statement\.taxonConsistent$', go, re.M)


def test_logdef_functions():
    """G2.17c: each cell with functions through GO's logical definitions gets exactly its `logdef_` list, last in
    `Cell.go`; each item is `capable_of` or `participates_in` a process, each evidence item a paper with a pinned year
    and the go-plus property; no term that makes the cell (differentiation) is used."""
    lean, go = LEAN.read_text(), GO_LEAN.read_text()
    stated = {r['id'].replace(':', '_'): int(r['logdef_functions']) for r in tsv('cells_stated.tsv')}
    assert sum(stated.values()) > 0
    used = dict(re.findall(r'^def cell_(CL_\d{7}) : Cell := ' + MARK + r'Cell\.go \(?(?:\w+ \+\+ )*logdef_(CL_\d{7})\)? <\|', lean, re.M))
    assert all(k == v for k, v in used.items()) and set(used) == {c for c, n in stated.items() if n}
    lists = re.findall(r'^def logdef_(CL_\d{7}) : List Statement := \[\n(.*?)\]\n\n', go, re.M | re.S)
    assert {c for c, _ in lists} == set(used)
    props = {'occurs in', 'results in movement of', 'process has causal agent', 'has participant', 'has primary input',
             'acts on population of'}
    for cell, body in lists:
        items = re.findall(r'^  (ld(?:CapableOf|ParticipatesIn)P) (CL_\d{7}) (GO_\d{7})\n    \[(.*?)\]', body, re.M | re.S)
        assert len(items) == stated[cell], cell
        for helper, c, _, ev in items:
            assert c == cell
            got = re.findall(r'ld[A-Z]+ [1-9]\d* \d{4} "[^"]*" "[^"]*" "([^"]*)"', ev)
            assert got and set(got) <= props, (cell, got)
            assert all((p in ('has primary input', 'acts on population of')) == (helper == 'ldParticipatesInP') for p in got)


def test_generated_files_are_current():
    """Regenerates from the cached cl.obo; skipped when the 20 MB download is not cached."""
    sys.path.insert(0, str(SCRIPT.parent))
    import import_cl
    cached = import_cl.bl.CACHE / hashlib.sha256(import_cl.CL_URL.encode()).hexdigest()[:12] / 'cl.obo'
    if not cached.exists(): pytest.skip('cl.obo not cached; run scripts/immunology/import_cl.py once')
    import import_gocam
    if not (import_gocam.bl.CACHE / hashlib.sha256(import_gocam.URL.encode()).hexdigest()[:12] / 'noctua-models-json.tgz').exists():
        pytest.skip('GO-CAM archive not cached; run scripts/immunology/import_gocam.py once')
    subprocess.run([sys.executable, str(SCRIPT), '--check'], check=True, capture_output=True)


STANZA = """[Term]
id: CL:9
name: made-up cell
is_a: CL:1 {is_inferred="true"} ! parent
intersection_of: CL:1 ! parent
intersection_of: RO:0002104 PR:1 ! has plasma membrane part p1
intersection_of: CL:4030046 PR:2 ! lacks plasma membrane part p2
relationship: RO:0002104 PR:1 ! stated twice
relationship: RO:0002215 GO:1 {comment="x"} ! capable of
relationship: part_of UBERON:1
relationship: RO:0000056 GO:2 ! participates in
def: "A cell, [sic] \\"quoted\\"." [GOC:x, PMID:2, PMID:1, PMID:2, ISBN:1, PMCID:PMC3, doi:/10.1/x, DOI:10.1/x] {comment="y"}
"""


def test_axioms_parse(tmp_path):
    sys.path.insert(0, str(SCRIPT.parent))
    import import_cl
    (tmp_path / 'x.obo').write_text(STANZA)
    got = sorted(import_cl.axioms('CL:9', import_cl.stanzas(tmp_path / 'x.obo')))
    assert got == [('CL:4030046', 'PR:2', 'equivalence'), ('RO:0000056', 'GO:2', 'subclass'),
                   ('RO:0002104', 'PR:1', 'subclass'), ('RO:0002215', 'GO:1', 'subclass'), ('is_a', 'CL:1', 'inferred'), ('part_of', 'UBERON:1', 'subclass')]
    assert import_cl.RELS['CL:4030046'][3] is True  # lacks_plasma_membrane_part is a negation
    assert import_cl.def_refs(import_cl.stanzas(tmp_path / 'x.obo')['CL:9']) == [2, 1, 'PMCID:PMC3', 'DOI:10.1/x']


def test_hubmap_markers():
    """G2.16c: each cell with a cited ASCT+B marker gets exactly its `hubmap_` list through `Cell.mark`, one
    `cell expresses gene` per HGNC gene, citing exactly the PMIDs asctb_markers.tsv gives it, each with its species."""
    lean, mark = LEAN.read_text(), MARK_LEAN.read_text()
    stated = {r['id'].replace(':', '_'): int(r['hubmap_markers']) for r in tsv('cells_stated.tsv')}
    used = dict(re.findall(r'^def cell_(CL_\d{7}) : Cell := (?:Cell\.quote \w+ <\| )?Cell\.mark hubmap_(CL_\d{7}) <\|', lean, re.M))
    assert all(k == v for k, v in used.items()) and set(used) == {c for c, n in stated.items() if n}
    want = {}
    for r in tsv('asctb_markers.tsv'):
        for p in filter(None, r['pmids'].split('|')):
            want.setdefault((r['cell'].replace(':', '_'), r['hgnc'].replace(':', '_')), set()).add(p)
    species = {r['pmid']: r['species'] for r in tsv('asctb_refs.tsv') if r['pmid']}
    lists = re.findall(r'^def hubmap_(CL_\d{7}) : List Statement := \[\n(.*?)\]\n\n', mark, re.M | re.S)
    assert {c for c, _ in lists} == set(used)
    got = {}
    for cell, body in lists:
        items = re.findall(r'^  hubExpresses (CL_\d{7}) (HGNC_\d+)\n    \[(.*?)\]', body, re.M | re.S)
        assert len(items) == stated[cell], cell
        for c, g, ev in items:
            assert c == cell
            for p, sp in re.findall(r'hub ([1-9]\d*) \d{4} "[^"]+ v[\d.]+" "(?:protein|RNA|protein and RNA)" "([^"]+)"', ev):
                assert sp == (species[p].replace('|', ' and ') or 'not given'), (c, p)
                got.setdefault((c, g), set()).add(p)
    assert got == want
    # every marker names a gene HGNC issued, by its approved symbol; one marker type per row
    hgnc = {r['hgnc']: r['symbol'] for r in tsv('asctb_hgnc.tsv')}
    assert all(r['symbol'] and r['symbol'] == hgnc[r['hgnc']] and r['type'] in ('gene', 'protein')
               for r in tsv('asctb_markers.tsv'))
    assert 'eco := some "ECO:0000304"' in mark and '⟨.ro, 2292, false⟩' in mark


def test_asctb_refs_parse():
    sys.path.insert(0, str(ASCTB.parent))
    import import_asctb as a
    assert a.norm_ref('https://doi.org/10.1038/NI.1889') == 'DOI:10.1038/ni.1889'
    assert a.norm_ref('https://doi.org/ 10.1182/ bloodadvances.2017015073') == 'DOI:10.1182/bloodadvances.2017015073'
    assert a.norm_ref('https://doi.org/10.1038/nri3298 2012.') == 'DOI:10.1038/nri3298'
    assert a.norm_ref('https://doi.org/10.1369%2fjhc.4a6514.2005') == 'DOI:10.1369/jhc.4a6514.2005'
    assert a.norm_ref('https://doi.org/10.1016/S0002-94401061680-X') == 'DOI:10.1016/s0002-9440(10)61680-x'
    assert a.norm_ref('https://www.frontiersin.org/articles/10.3389/fendo.2023.1063083/full') == 'DOI:10.3389/fendo.2023.1063083'
    assert a.norm_ref('https://www.ncbi.nlm.nih.gov/pmc/articles/PMC9645817/') == 'PMCID:PMC9645817'
    assert a.norm_ref('PMID: 123') == 'PMID:123' and a.norm_ref('ISBN:978-1') == 'ISBN:978-1'
    assert a.norm_ref('https://www.pathologyoutlines.com/topic/x.html') is None
    assert a.ref_keys('https://www.nature.com/articles/s41586-021-03929-x; https://www.panglaodb.se/m') == (
        ['DOI:10.1038/s41586-021-03929-x'], ['https://www.panglaodb.se/m'])


def test_asctb_files_are_current():
    """Rebuilds asctb_markers.tsv from the cached tables and pinned refs; skipped when the tables are not cached."""
    sys.path.insert(0, str(ASCTB.parent))
    import import_asctb as a
    for organ in a.TABLES:
        u = a.url(organ)
        if not (a.bl.CACHE / hashlib.sha256(u.encode()).hexdigest()[:12] / u.rsplit('/', 1)[-1]).exists():
            pytest.skip('ASCT+B tables not cached; run scripts/immunology/import_asctb.py once')
    subprocess.run([sys.executable, str(ASCTB), '--check'], check=True, capture_output=True)


def test_checked_quotes():
    """G2.16b: each pinned quote is one evidence item of its cell's CL statement in `CellQuotes.lean`, through
    `Cell.quote`; mouse quotes state it in a mouse context, and only cells with no definition paper have quotes."""
    lean, ql = LEAN.read_text(), QUOTE_LEAN.read_text()
    with open(DATA / 'cell_quotes.tsv', newline='', encoding='utf-8') as f:
        rows = list(csv.DictReader((l for l in f if not l.startswith('#')), delimiter='\t'))
    stated = {r['id']: r for r in tsv('cells_stated.tsv')}
    kept = [r for r in rows if r['species'] in ('human', 'not stated', 'mouse')]
    cells = {r['cell'] for r in kept}
    # G2.17h: a cell with a definition paper is quoted only for a candidate function pinned by hand
    with open(DATA / 'cell_function_candidates.tsv', newline='', encoding='utf-8') as f:
        cand = {(r['cell'], r['go_id']) for r in csv.DictReader((l for l in f if not l.startswith('#')), delimiter='\t')}
    # G2.18a: or for a candidate marker pinned by hand
    with open(DATA / 'cell_marker_candidates.tsv', newline='', encoding='utf-8') as f:
        cmk = {(r['cell'], r['marker']) for r in csv.DictReader((l for l in f if not l.startswith('#')), delimiter='\t')}
    assert all(not stated[r['cell']]['def_pmids'] or (r['statement'] == 'function' and (r['cell'], r['object']) in cand)
               or (r['statement'] == 'marker' and (r['cell'], r['object']) in cmk) for r in kept)
    used = set(re.findall(r'^def cell_(CL_\d{7}) : Cell := Cell\.quote quoted_(CL_\d{7}) <\|', lean, re.M))
    assert {a for a, b in used if a == b} == {c.replace(':', '_') for c in cells} and all(a == b for a, b in used)
    for r in kept:
        c, o, mouse = r['cell'].replace(':', '_'), r['object'].replace(':', '_'), r['species'] == 'mouse'
        body = re.search(rf'^def quoted_{c} : .*?\n\n', ql, re.M | re.S)[0]
        # the item's evidence runs to the next helper (a quote may hold brackets)
        item = re.search(rf'q{"Mouse" if mouse else "(?!Mouse)"}[A-Z]\w+ {c} {o}\n    \[(.*?)(?=\n   (?:\[?q[A-Z])|\)\n)', body, re.S)
        assert item and f'quote {r["pmid"]} ' in item[1], (c, o, r['pmid'])
        assert r['quote'].replace('"', '\\"')[:40] in item[1]
    for g, col in (('lineage', 'quoted_lineage'), ('markers', 'quoted_markers'), ('functions', 'quoted_functions')):
        want = {(r['cell'], r['rel'], r['object'], r['species'] == 'mouse') for r in kept
                if {'is_a': 'lineage', 'marker': 'markers', 'function': 'functions'}[r['statement']] == g}
        for cid, r in stated.items():
            assert int(r[col]) == sum(w[0] == cid for w in want), (cid, col)
    if kept:
        assert re.search(r'^#guard \(.*\)\.all Statement\.taxonConsistent$', ql, re.M)


def test_cell_quotes_confirmed_needs_both_models():
    sys.path.insert(0, str(QUOTES.parent))
    import cell_quotes as cq
    links = [{'id': 'CL_1-isa', 'cell': 'CL:1', 'agent': 'x cell', 'effect': 'is_a',
              'objects': {'y cell': {'rel': 'is_a', 'curie': 'CL:2'}}}]
    base = {'link': 'CL_1-isa', 'pmid': '5', 'quote': 'q', 'year': '2001', 'reason': 'r', 'mark': 'supports',
            'object': 'y cell', 'species': 'mouse', 'sound': 'yes'}
    haiku = [base, base | {'pmid': '6'}, base | {'pmid': '7', 'sound': 'no'}]
    opus = [base, base | {'pmid': '6', 'sound': 'no'}, base | {'pmid': '7'}, base | {'pmid': '8', 'object': 'none'}]
    got = cq.confirmed(links, haiku, opus)
    assert [(r['pmid'], r['rel'], r['object'], r['species']) for r in got] == [('5', 'is_a', 'CL:2', 'mouse')]
    assert cq.confirmed(links, haiku, opus, {('CL_1-isa', '5')}) == []


def test_review_round_takes_the_statements_without_a_stated_quote():
    """G2.16d and G2.16e: the reviews round reruns every statement (is_a, marker, function) with no quote import_cl.py
    states (an 'other' species quote is left out there), unseeded."""
    sys.path.insert(0, str(QUOTES.parent))
    import cell_quotes as cq
    links = [{'id': f'CL_{i}-{e}', 'cell': f'CL:{i}', 'effect': e, 'seed_pmids': ['1']}
             for i in (1, 2, 3) for e in ('is_a', 'marker')]
    quotes = [{'cell': 'CL:1', 'statement': 'is_a', 'species': 'mouse'}, {'cell': 'CL:2', 'statement': 'is_a', 'species': 'other'},
              {'cell': 'CL:3', 'statement': 'marker', 'species': 'human'}, {'cell': 'CL:1', 'statement': 'marker', 'species': 'not stated'}]
    got = cq.review_links(links, quotes)
    assert [k['id'] for k in got] == ['CL_2-is_a', 'CL_2-marker', 'CL_3-is_a'] and all(k['seed_pmids'] == [] for k in got)
    assert links[0]['seed_pmids'] == ['1']  # the first round's links are not changed


def test_cell_quote_links_are_current():
    """The links file is what `cell_quotes.py links` writes from the cached sources; skipped without them."""
    sys.path.insert(0, str(SCRIPT.parent))
    import import_cl
    cached = import_cl.bl.CACHE / hashlib.sha256(import_cl.CL_URL.encode()).hexdigest()[:12] / 'cl.obo'
    if not cached.exists(): pytest.skip('cl.obo not cached; run scripts/immunology/import_cl.py once')
    subprocess.run([sys.executable, str(QUOTES), 'links', '--check'], check=True, capture_output=True)
    subprocess.run([sys.executable, str(QUOTES), 'reviews', '--check'], check=True, capture_output=True)
    subprocess.run([sys.executable, str(QUOTES), 'lineage', '--check'], check=True, capture_output=True)
    subprocess.run([sys.executable, str(QUOTES), 'marker-candidates', '--check'], check=True, capture_output=True)
    subprocess.run([sys.executable, str(QUOTES), 'candidate-lineage', '--check'], check=True, capture_output=True)
    subprocess.run([sys.executable, str(QUOTES), 'candidates', '--check'], check=True, capture_output=True)
    subprocess.run([sys.executable, str(QUOTES), 'gates', '--check'], check=True, capture_output=True)
    sys.path.insert(0, str(QUOTES.parent))
    import cell_quotes as cq
    for block in cq.REVIEW_BLOCKS:
        subprocess.run([sys.executable, str(QUOTES), 'block-reviews', '--block', block, '--check'], check=True, capture_output=True)
    links = json.loads((DATA / 'cell_quote_links.json').read_text())['links']
    assert all(p.isdigit() for k in links for p in k['seed_pmids'])  # seeds are PMIDs, nothing else


def test_cell_synonyms_leave_out_a_broader_name():
    """C22: a cell's meaning lists its exact synonyms less those that name a broader cell, a CL term above included."""
    sys.path.insert(0, str(SCRIPT.parent))
    import import_cl as ic
    def t(name, *lines): return {'name': name, 'lines': list(lines)}
    terms = {'CL:1': t('lymphocyte', ('synonym', '"lymphocytic cell" EXACT []')),
             'CL:2': t('liver-resident lymphocyte', ('is_a', 'CL:1 ! lymphocyte'),
                       ('synonym', '"liver lymphocyte" EXACT []'), ('synonym', '"lr-L" EXACT []'),
                       ('synonym', '"Lymphocytic cells" EXACT []'), ('synonym', '"liver-resident L" EXACT []'),
                       ('synonym', '"hepatic lymphocyte" NARROW []'))}
    assert ic.exact_synonyms(terms['CL:2']) == ['liver lymphocyte', 'lr-L', 'Lymphocytic cells', 'liver-resident L']
    assert ic.cell_synonyms('CL:2', terms) == ['lr-L', 'liver-resident L']


def test_no_cell_meaning_lists_a_synonym_that_widens_it():
    """C22: every cell links file's meaning ("Also called: ..." or the function links' "(exact synonyms: ...)") lists
    none of the exact synonyms `cell_synonyms` leaves out; skipped without the cached cl.obo. It fails on the files
    before C22 (CD16+ monocyte, liver NK cell, CD8+CD28- T cell)."""
    sys.path.insert(0, str(SCRIPT.parent))
    import import_cl
    cached = import_cl.bl.CACHE / hashlib.sha256(import_cl.CL_URL.encode()).hexdigest()[:12] / 'cl.obo'
    if not cached.exists(): pytest.skip('cl.obo not cached; run scripts/immunology/import_cl.py once')
    terms = import_cl.stanzas(cached)
    n = 0
    for path in sorted(DATA.glob('cell_*links.json')):
        for k in json.loads(path.read_text(encoding='utf-8'))['links']:
            c = k['cell']
            if 'Also called: ' in k['meaning']:
                listed = k['meaning'].split('Also called: ', 1)[1].split(' What ', 1)[0].removesuffix('.')
            elif '(exact synonyms: ' in k.get('agent', ''):  # a synonym may hold ")": "CD8+CD25+ T(reg)"
                listed = k['agent'].split('(exact synonyms: ', 1)[1].split(') (', 1)[0].removesuffix(')')
            else: continue
            names = {x.strip() for x in listed.split('; ')}
            dropped = set(import_cl.exact_synonyms(terms[c])) - set(import_cl.cell_synonyms(c, terms))
            assert not names & dropped, (path.name, k['id'], names & dropped)
            n += 1
    assert n > 100


def _toy_terms():
    """A parent, a cell and its child, with PR markers whose definitions name their human genes (G2.18a)."""
    def t(name, *lines): return {'name': name, 'lines': list(lines)}
    return {
        'CL:1': t('parent cell', ('relationship', 'RO:0002104 PR:1')),
        'CL:2': t('made-up cell', ('is_a', 'CL:1'), ('def', '"A cell that is CD123-positive." [PMID:1]')),
        'CL:3': t('child cell', ('is_a', 'CL:2'), ('relationship', 'RO:0002104 PR:2')),
        'PR:1': t('protein one', ('def', '"A translation product of the human ONE gene." []')),
        'PR:2': t('interleukin-3 receptor', ('def', '"A translation product of the human IL3RA gene." []'),
                  ('synonym', '"CD123" EXACT []')),
        'PR:22': t('interleukin-3 receptor (human)', ('is_a', 'PR:2 ! interleukin-3 receptor')),
        'PR:3': t('protein three', ('def', '"A translation product of the human THREE gene." []')),
    }


def _row(marker, symbol, cell='CL:2', label='made-up cell'):
    return {'cell': cell, 'label': label, 'marker': marker, 'marker_label': symbol, 'source': 's', 'seed_pmids': ''}


def test_candidate_markers_d9():
    """G2.18a, D9: a candidate marker may not be a marker of the cell's CL parent or child (by gene, so an HGNC id or
    a species-specific PR form of a kin's PR marker counts too), unless the cell's own CL definition names it."""
    sys.path.insert(0, str(SCRIPT.parent))
    import import_cl as ic
    terms = _toy_terms()
    assert ic.marker_gene('PR:22', terms) == 'IL3RA'  # through its PR parent
    assert ic.candidate_markers(terms, {}, [_row('PR:3', 'THREE'), _row('HGNC:9', 'NINE')]) == {
        ('CL:2', 'PR:3'): ('protein', 'protein three'), ('CL:2', 'HGNC:9'): ('gene', 'NINE')}
    for bad in (_row('PR:1', 'ONE'), _row('HGNC:5', 'ONE')):  # the parent's marker, as PR or as its gene
        with pytest.raises(SystemExit, match='D9'): ic.candidate_markers(terms, {}, [bad])
    with pytest.raises(SystemExit, match='D9'):  # a HuBMAP marker of the child, too
        ic.candidate_markers(terms | {'CL:3': {'name': 'child cell', 'lines': [('is_a', 'CL:2')]}},
                             {'CL:3': {'HGNC:7': ('THREE', [])}}, [_row('PR:3', 'THREE')])
    # the child's CD123, but the cell's own definition says "CD123-positive": CL's statement, not a stand-in
    assert ('CL:2', 'PR:22') in ic.candidate_markers(terms, {}, [_row('PR:22', 'IL3RA')])
    no_def = terms | {'CL:2': {'name': 'made-up cell', 'lines': [('is_a', 'CL:1')]}}
    with pytest.raises(SystemExit, match='D9'): ic.candidate_markers(no_def, {}, [_row('PR:2', 'IL3RA')])
    with pytest.raises(SystemExit, match='CL or HuBMAP marker'):  # candidates are for cells with no marker
        ic.candidate_markers(terms, {'CL:2': {'HGNC:7': ('X', [])}}, [_row('PR:3', 'THREE')])
    with pytest.raises(SystemExit, match='not THREE'): ic.candidate_markers(terms, {}, [_row('PR:1', 'THREE')])


def test_candidate_marker_quotes_need_a_pinned_candidate():
    """G2.18a: a quoted `expresses` marker the cell has no CL axiom for is accepted only when it is a pinned candidate."""
    sys.path.insert(0, str(SCRIPT.parent))
    import import_cl as ic
    rows = [{'cell': 'CL:2', 'statement': 'marker', 'rel': 'RO:0002292', 'object': 'PR:3', 'species': 'mouse',
             'pmid': '5', 'quote': 'q'}]
    facts = {'CL:2': {g: [] for g in ic.GROUPS}}
    old = ic.quote_rows, ic.QUOTES
    try:
        ic.quote_rows, ic.QUOTES = (lambda: rows), SCRIPT  # any existing path
        got, _ = ic.cell_quotes({'CL:2'}, facts, {('CL:2', 'PR:3'): ('protein', 'p')})
        assert got == {'CL:2': {('markers', 'RO:0002292', 'PR:3', True): [(5, 'q', 'mouse')]}}
        with pytest.raises(SystemExit, match='nor a candidate'): ic.cell_quotes({'CL:2'}, facts)
    finally:
        ic.quote_rows, ic.QUOTES = old


def test_candidate_function_quotes_keep_the_pinned_relation(tmp_path, monkeypatch):
    """G2.19g: a candidate function is pinned capable_of or participates_in; a quote counts only under its pinned
    relation, and a row with any other relation, or a pair pinned twice with two relations, stops the import."""
    sys.path.insert(0, str(SCRIPT.parent))
    import import_cl as ic
    head = 'cell\tlabel\tgo_id\tgo_label\trel\tsource\tseed_pmids\n'
    cand = tmp_path / 'c.tsv'
    cand.write_text(head + 'CL:2\tc\tGO:1\tc proliferation\tRO:0000056\ts\t\n'
                    'CL:2\tc\tGO:2\tc chemotaxis\tRO:0002215\ts\t\n')
    monkeypatch.setattr(ic, 'CANDIDATES', cand)
    assert ic.candidate_functions() == {('CL:2', 'GO:1'): 'RO:0000056', ('CL:2', 'GO:2'): 'RO:0002215'}
    row = lambda rel, go: {'cell': 'CL:2', 'statement': 'function', 'rel': rel, 'object': go, 'species': 'human',
                           'pmid': '5', 'quote': 'q'}
    facts = {'CL:2': {g: [] for g in ic.GROUPS}}
    monkeypatch.setattr(ic, 'QUOTES', SCRIPT)  # any existing path
    monkeypatch.setattr(ic, 'quote_rows', lambda: [row('RO:0000056', 'GO:1'), row('RO:0002215', 'GO:2')])
    got, _ = ic.cell_quotes({'CL:2'}, facts)
    assert set(got['CL:2']) == {('functions', 'RO:0000056', 'GO:1', False), ('functions', 'RO:0002215', 'GO:2', False)}
    monkeypatch.setattr(ic, 'quote_rows', lambda: [row('RO:0002215', 'GO:1')])
    with pytest.raises(SystemExit, match='nor a candidate'): ic.cell_quotes({'CL:2'}, facts)
    cand.write_text(head + 'CL:2\tc\tGO:1\tc proliferation\tRO:0002216\ts\t\n')
    with pytest.raises(SystemExit, match='rel'): ic.candidate_functions()
    cand.write_text(head + 'CL:2\tc\tGO:1\tx\tRO:0000056\ts\t\nCL:2\tc\tGO:1\tx\tRO:0002215\ts\t\n')
    with pytest.raises(SystemExit, match='two relations'): ic.candidate_functions()


def test_participates_in_candidates_tell_the_checker_the_cell_undergoes_it():
    """G2.19g (CodeRabbit on PR 288): a participates_in object's target says the cell undergoes the process, so the
    relation is in the prompt; capable_of objects keep the bare GO label, so earlier batches' prompts are unchanged."""
    sys.path.insert(0, str(QUOTES.parent))
    import cell_quotes as cq
    links = json.loads(cq.CANDIDATE_LINKS.read_text(encoding='utf-8'))['links']
    objs = [(t, o) for k in links for t, o in k['objects'].items()]
    assert any(o['rel'] == 'RO:0000056' for _, o in objs)
    assert all(t.endswith(cq.UNDERGONE) == (o['rel'] == 'RO:0000056') for t, o in objs)
    assert all(k['targets'] == list(k['objects']) for k in links)


def test_candidate_marker_rows_pass_d9():
    """The committed candidate markers pass import_cl's rules (D9 among them); skipped without the cached cl.obo."""
    sys.path.insert(0, str(SCRIPT.parent))
    import import_cl
    cached = import_cl.bl.CACHE / hashlib.sha256(import_cl.CL_URL.encode()).hexdigest()[:12] / 'cl.obo'
    if not cached.exists(): pytest.skip('cl.obo not cached; run scripts/immunology/import_cl.py once')
    terms = import_cl.stanzas(cached)
    with open(DATA / 'cells.tsv', newline='', encoding='utf-8') as f:
        cells = {r['id'] for r in csv.DictReader(f, delimiter='\t')}
    got = import_cl.candidate_markers(terms, import_cl.asctb_markers(cells))
    assert len(got) == len(import_cl.candidate_marker_rows()) and {c for c, _ in got} <= cells


def test_block_cells(tmp_path):
    """`block_cells` reads the cells of one commented block of a candidate file, up to the next comment line."""
    sys.path.insert(0, str(SCRIPT.parent))
    import cell_quotes as cq
    f = tmp_path / 'c.tsv'
    f.write_text('# head\ncell\tlabel\nCL:1\ta\n# G2.18d batch 1 (x)\nCL:2\tb\nCL:2\tb\nCL:3\tc\n# G2.18d batch 2\nCL:4\td\n')
    assert cq.block_cells(f, 'G2.18d batch 1') == ['CL:2', 'CL:3']
    assert cq.block_cells(f, 'G2.18d batch 2') == ['CL:4']


def test_block_round_gives_each_block_its_own_links_file_and_round():
    """`block-reviews --block`: batch 1 keeps its round and links file; batch 2 gets its own, so a second run never
    overwrites the first's (G2.18d); every review block's round is a known round."""
    sys.path.insert(0, str(SCRIPT.parent))
    import cell_quotes as cq
    assert cq.block_round('G2.18d batch 1') == ('g2.18d-reviews', DATA / 'cell_g2.18d_review_links.json')
    assert cq.block_round('G2.18d batch 2') == ('g2.18d2-reviews', DATA / 'cell_g2.18d2_review_links.json')
    files = [cq.block_round(b)[1] for b in cq.REVIEW_BLOCKS]
    assert len(set(files)) == len(files) and all(cq.block_round(b)[0] in cq.ROUNDS for b in cq.REVIEW_BLOCKS)
    with pytest.raises(SystemExit): cq.block_round('batch 2')


def test_g2_18b_reviews_round_skips_the_cycling_cells():
    """G2.18b's reviews round rereads its short tissue and T cells, not the cycling cells REVIEW_SKIP names (their
    searches ran dry on Ki-67 and TOP2A; they need new queries, not more papers)."""
    sys.path.insert(0, str(SCRIPT.parent))
    import cell_quotes as cq
    rnd, path = cq.block_round('G2.18b batch 2')
    assert (rnd, path) == ('g2.18b2-reviews', DATA / 'cell_g2.18b2_review_links.json')
    cells = {k['cell'] for k in json.loads(path.read_text(encoding='utf-8'))['links']}
    assert cells and not cells & cq.REVIEW_SKIP['G2.18b batch 2']
    assert cq.REVIEW_SKIP['G2.18b batch 2'] <= set(cq.block_cells(cq.ic.MARKER_CANDIDATES, 'G2.18b batch 2'))


def test_g2_19f_reviews_round_rereads_processes_not_cells():
    """G2.19f's reviews round rereads the block's processes left without a confirmed quote, each statement cut to
    those objects and unseeded, though its cells (T cell, basophil) have other functions confirmed (G2.19f batch 3)."""
    sys.path.insert(0, str(SCRIPT.parent))
    import cell_quotes as cq
    rnd, path = cq.block_round('G2.19f batch 2')
    assert rnd in cq.ROUNDS and path == DATA / 'cell_g2.19f2_review_links.json'
    links = json.loads(path.read_text(encoding='utf-8'))['links']
    rows = {(r['cell'], r['go_id']) for r in cq.candidate_rows() if r['block'].startswith('G2.19f batch 2')}
    got = {(k['cell'], o['curie']) for k in links for o in k['objects'].values()}
    assert got and got <= rows and all(k['seed_pmids'] == [] and list(k['objects']) == k['targets'] for k in links)
    assert ('CL:0000084', 'GO:0002517') in got  # T cell tolerance induction, though T cell has other functions


def test_g2_19f_reviews_round_rereads_mouse_only_processes():
    """A process counts on a human or unstated quote only, so the reviews round rereads one whose only confirmed
    quotes are mouse (G2.19f-a; CodeRabbit on PR 283), and each statement carries its processes' GO definitions."""
    sys.path.insert(0, str(SCRIPT.parent))
    import cell_quotes as cq
    assert 'mouse' not in cq.PROCESS_SPECIES and set(cq.PROCESS_SPECIES) < set(cq.ic.QUOTE_SPECIES)
    rnd, path = cq.block_round('G2.19f batch 3')
    assert rnd in cq.ROUNDS and path == DATA / 'cell_g2.19f3_review_links.json'
    links = json.loads(path.read_text(encoding='utf-8'))['links']
    got = {(k['cell'], o['curie']) for k in links for o in k['objects'].values()}
    # B cell and macrophage tolerance induction, lymphocyte mediated immunity: mouse quotes only after batch 3
    assert {('CL:0000236', 'GO:0002514'), ('CL:0000235', 'GO:0010931'), ('CL:0000542', 'GO:0002449')} <= got
    for f in (path, DATA / 'cell_g2.19f2_review_links.json'):
        for k in json.loads(f.read_text(encoding='utf-8'))['links']:
            assert all(f'What {t} is: ' in k['meaning'] for t in k['targets'])
    have = cq.confirmed_elsewhere('g2.19f3-reviews')  # mouse included: the cells share counts them
    assert ('CL:0000236', 'function', 'GO:0002514') in have


def test_g2_19f_batch_4_reviews_round_rereads_its_mouse_only_processes():
    """G2.19g-a: batch 4's reviews round rereads exactly its 5 processes with mouse quotes only, as participates_in
    statements cut to those processes."""
    sys.path.insert(0, str(SCRIPT.parent))
    import cell_quotes as cq
    rnd, path = cq.block_round('G2.19f batch 4')
    assert rnd == 'g2.19f4-reviews' and rnd in cq.ROUNDS and path == DATA / 'cell_g2.19f4_review_links.json'
    links = json.loads(path.read_text(encoding='utf-8'))['links']
    got = {(k['cell'], o['curie']) for k in links for o in k['objects'].values()}
    assert got == {('CL:0000814', 'GO:0001866'), ('CL:0000819', 'GO:0002359'), ('CL:0000236',
                   'GO:0002358'), ('CL:0000819', 'GO:0001922'), ('CL:0000235', 'GO:0061519')}
    assert all(k['seed_pmids'] == [] for k in links)


def test_g2_19f_batch_5_reviews_round_rereads_its_misses():
    """G2.19f batch 6: batch 5's reviews round rereads its 4 unconfirmed/mouse-only processes with GO definitions, and
    `stale_rows` judges each review round against its own links file rather than `CANDIDATE_LINKS`."""
    sys.path.insert(0, str(SCRIPT.parent))
    import cell_quotes as cq
    rnd, path = cq.block_round('G2.19f batch 5')
    assert rnd == 'g2.19f5-reviews' and rnd in cq.ROUNDS and path == DATA / 'cell_g2.19f5_review_links.json'
    assert cq.round_links(rnd) == path
    links = json.loads(path.read_text(encoding='utf-8'))['links']
    got = {(k['cell'], o['curie']) for k in links for o in k['objects'].values()}
    assert got == {('CL:0000542', 'GO:0090715'), ('CL:0000623', 'GO:0035746'),
                   ('CL:0000084', 'GO:0070238'), ('CL:0000815', 'GO:0002462')}
    assert all(k['seed_pmids'] == [] for k in links)
    for k in links:
        assert all(f'What {o["curie"]}' not in k['meaning'] and 'What ' in k['meaning'] for o in k['objects'].values())


def test_g2_19f_batch_6_reviews_round_rereads_its_misses():
    """G2.19f batch 7: batch 6's reviews round rereads its 9 misses and 3 mouse-only processes, unseeded and with GO
    definitions; GO:0002404, pinned under its child GO:0002405, is not reread."""
    sys.path.insert(0, str(SCRIPT.parent))
    import cell_quotes as cq
    rnd, path = cq.block_round('G2.19f batch 6')
    assert rnd == 'g2.19f6-reviews' and rnd in cq.ROUNDS and cq.round_links(rnd) == path
    links = json.loads(path.read_text(encoding='utf-8'))['links']
    got = {o['curie'] for k in links for o in k['objects'].values()}
    assert got == {'GO:0002346', 'GO:0002453', 'GO:0002454', 'GO:0045067', 'GO:0045068', 'GO:0002681', 'GO:0002261',
                   'GO:0090718', 'GO:0002427', 'GO:0002466', 'GO:0034130', 'GO:0140635'}
    assert all(k['seed_pmids'] == [] for k in links)


def test_g2_19f_batch_7_reviews_round_rereads_its_misses():
    """G2.19f batch 8: batch 7's reviews round rereads its 8 misses and 2 mouse-only processes, unseeded; GO:0002354,
    whose one quote is pinned under GO:0002516, is not reread."""
    sys.path.insert(0, str(SCRIPT.parent))
    import cell_quotes as cq
    rnd, path = cq.block_round('G2.19f batch 7')
    assert rnd == 'g2.19f7-reviews' and rnd in cq.ROUNDS and cq.round_links(rnd) == path
    links = json.loads(path.read_text(encoding='utf-8'))['links']
    got = {o['curie'] for k in links for o in k['objects'].values()}
    assert got == {'GO:0002341', 'GO:0002343', 'GO:0002350', 'GO:0002356', 'GO:0002570', 'GO:0002571', 'GO:0002464',
                   'GO:0001802', 'GO:0002342', 'GO:0002348'}
    assert all(k['seed_pmids'] == [] for k in links)


def test_g2_19f_batch_8_reviews_round_rereads_its_misses():
    """G2.19f batch 9: batch 8's reviews round rereads its 18 misses and 1 mouse-only process, unseeded."""
    sys.path.insert(0, str(SCRIPT.parent))
    import cell_quotes as cq
    rnd, path = cq.block_round('G2.19f batch 8')
    assert rnd == 'g2.19f8-reviews' and rnd in cq.ROUNDS and cq.round_links(rnd) == path
    links = json.loads(path.read_text(encoding='utf-8'))['links']
    got = {o['curie'] for k in links for o in k['objects'].values()}
    assert got == {'GO:0002203', 'GO:0002299', 'GO:0002338', 'GO:0002388', 'GO:0002389', 'GO:0002400', 'GO:0002401',
                   'GO:0002463', 'GO:0002493', 'GO:0002494', 'GO:0002497', 'GO:0002498', 'GO:0002499', 'GO:0002563',
                   'GO:0002745', 'GO:0002746', 'GO:0002748', 'GO:0002751', 'GO:0097282'}
    assert all(k['seed_pmids'] == [] for k in links)


def test_g2_19f_batch_9_reviews_round_rereads_its_misses():
    """G2.19f batch 10: batch 9's reviews round rereads its 5 misses, 2 mouse-only and 1 fish-only processes, unseeded."""
    sys.path.insert(0, str(SCRIPT.parent))
    import cell_quotes as cq
    rnd, path = cq.block_round('G2.19f batch 9')
    assert rnd == 'g2.19f9-reviews' and rnd in cq.ROUNDS and cq.round_links(rnd) == path
    links = json.loads(path.read_text(encoding='utf-8'))['links']
    got = {o['curie'] for k in links for o in k['objects'].values()}
    assert got == {'GO:0001795', 'GO:0002425', 'GO:0002482', 'GO:0002487', 'GO:0002490', 'GO:0002492', 'GO:0002569',
                   'GO:0090719'}
    assert all(k['seed_pmids'] == [] for k in links)


def test_gate_links_pair_each_sample_cell_with_its_candidate_function():
    """G2.18g: every cell of the sample block has an is_a and a marker statement in the gate links and a function
    statement in the candidate links; no two kin cells of the block share a candidate GO process (D9)."""
    sys.path.insert(0, str(QUOTES.parent))
    import cell_quotes as cq
    cells = cq.block_cells(cq.CANDIDATES, cq.GATE_BLOCK)
    gates = json.loads(cq.GATE_LINKS.read_text())['links']
    fns = {k['cell'] for k in json.loads(cq.CANDIDATE_LINKS.read_text())['links']}
    assert len(cells) == 10 and {(k['cell'], k['effect']) for k in gates} == {(c, e) for c in cells for e in ('is_a', 'marker')}
    assert set(cells) <= fns
    rows = {(r['cell'], r['go_id']) for r in cq.candidate_rows() if r['cell'] in cells}
    parents = {(k['cell'], o['curie']) for k in gates if k['effect'] == 'is_a' for o in k['objects'].values()}
    assert not [(c, p, g) for c, p in parents for cc, g in rows if cc == c and (p, g) in rows]
