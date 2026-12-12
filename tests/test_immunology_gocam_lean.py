"""G2.5: the GO-CAM importer lifts asserted edges to class-level statements, keeps each edge's ECO class and reference,
drops statements with no paper, and the generated Lean agrees with the summary."""
import csv, hashlib, pathlib, re, subprocess, sys

import pytest

ROOT = pathlib.Path(__file__).parents[1]
DATA = ROOT / 'data' / 'immunology'
LEAN = ROOT / 'BioLean' / 'Lib' / 'Immune'
SCRIPT = ROOT / 'scripts' / 'immunology' / 'import_gocam.py'
sys.path.insert(0, str(SCRIPT.parent))
import import_gocam as g  # noqa: E402


def ind(i, cls, root, source=None):
    d = {'id': i, 'type': [{'type': 'class', 'id': cls, 'label': cls}], 'root-type': [{'id': root}]}
    if source: d['annotations'] = [{'key': 'source', 'value': source}]
    return d


def fact(s, p, o, *ev):
    return {'subject': s, 'property': p, 'object': o, 'annotations': [{'key': 'evidence', 'value': e} for e in ev]}


MODEL = {'id': 'gomodel:1', 'individuals': [
    ind('a', 'GO:0004713', g.MF), ind('b', 'GO:0004672', g.MF), ind('p', 'UniProtKB:P1', 'CHEBI:x'),
    ind('q', 'UniProtKB:Q1', 'CHEBI:x'), ind('bp', 'GO:0050852', g.BP), ind('pm', 'GO:0005886', g.CC),
    ind('cell', 'CL:0000084', 'CL:0000000'), ind('x', 'CHEBI:1', 'CHEBI:x'),
    ind('e1', 'ECO:0000314', 'ECO:x', 'PMID:11'), ind('e2', 'ECO:0000314', 'ECO:x', 'PMID:12'),
    ind('ref', 'ECO:0000250', 'ECO:x', 'GO_REF:0000024'), ind('nd', 'ECO:0000307', 'ECO:x', 'PMID:13')],
    'facts': [fact('a', g.ENABLED_BY, 'p', 'e1'), fact('b', g.ENABLED_BY, 'q', 'e1'),
              fact('a', g.PART_OF, 'bp', 'e2'), fact('a', g.OCCURS_IN, 'pm', 'e1'), fact('pm', g.PART_OF, 'cell', 'e2'),
              fact('a', g.HAS_INPUT, 'x', 'ref'), fact('a', 'RO:0002629', 'b', 'e2', 'ref'),
              fact('a', 'RO:0002413', 'b', 'e1'), fact('b', g.PART_OF, 'bp', 'nd')]}


def test_edges_lift_to_statements():
    g.KNOWN.clear(); g.KNOWN.update({11, 12, 13})
    st, cellfn, left, edges = g.flatten(g.Model('gomodel:1', MODEL))
    got = {k: sorted(it) for k, it in st}
    ctx = (('ctx', (('component', 'GO:0005886'), ('cellType', 'CL:0000084'))),)
    assert got[('enables', 'UniProtKB:P1', 'protein', 'GO:0004713', 'function', ())] == [('ECO:0000314', 'PMID:11')]
    assert got[('involvedIn', 'UniProtKB:P1', 'protein', 'GO:0050852', 'process', ())] == [('ECO:0000314', 'PMID:12')]
    # the context statement takes the occurs_in edge's evidence and the part_of edge's above it
    assert got[('enables', 'UniProtKB:P1', 'protein', 'GO:0004713', 'function', ctx)] == [
        ('ECO:0000314', 'PMID:11'), ('ECO:0000314', 'PMID:12')]
    # the activity's target is the enabler of the downstream activity; ECO and reference kept per item
    assert got[('effect', 'UniProtKB:P1', 'protein', 'UniProtKB:Q1', 'protein', ('pos',))] == [
        ('ECO:0000250', 'GO_REF:0000024'), ('ECO:0000314', 'PMID:12')]
    # a GO_REF alone is not a paper; ND evidence is not evidence
    assert not g.paper(got[('enables', 'UniProtKB:P1', 'protein', 'GO:0004713', 'function', (('in', 'CHEBI:1', 'chemical'),))])
    assert ('involvedIn', 'UniProtKB:Q1', 'protein', 'GO:0050852', 'process', ()) in got
    assert not got[('involvedIn', 'UniProtKB:Q1', 'protein', 'GO:0050852', 'process', ())]
    assert edges['no paper'] == 2 and left['RO:0002413 (function to function)'] == 1
    assert cellfn == [('CL:0000084', 'GO:0004713', 'function', [('ECO:0000314', 'PMID:11'), ('ECO:0000314', 'PMID:12')])]


def test_every_generated_statement_cites_a_pinned_paper():
    with open(DATA / 'gocam_pmid_years.tsv', newline='') as f:
        years = {r['pmid']: r['year'] for r in csv.DictReader(f, delimiter='\t')}
    n = 0
    for p in sorted(LEAN.glob('GOCAM[0-9]*.lean')):
        for body in re.split(r',\n  (?=\w)', p.read_text().split(':= [\n  ', 1)[1]):
            items = re.findall(r'e\d{7} (\d+) (\d+) "', body)
            if not items: continue
            n += 1
            assert any(pm != '0' and years[pm] == y for pm, y in items), body[:200]
    index = (LEAN / 'GOCAM.lean').read_text()
    total = int(re.search(r'statements.length = (\d+)', index)[1])
    parts = sum(int(m) for p in LEAN.glob('GOCAM[0-9]*.lean') for m in re.findall(r'_length : part\d+.length = (\d+)', p.read_text()))
    assert parts == total and n > 0


def test_generated_files_are_current():
    """Regenerates from the cached GO-CAM archive; skipped when the 100 MB download is not cached."""
    cached = g.bl.CACHE / hashlib.sha256(g.URL.encode()).hexdigest()[:12] / 'noctua-models-json.tgz'
    if not cached.exists(): pytest.skip('GO-CAM archive not cached; run scripts/immunology/import_gocam.py once')
    subprocess.run([sys.executable, str(SCRIPT), '--check'], check=True, capture_output=True)
