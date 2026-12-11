"""G2.2: the Cell Ontology import covers every G2 immune cell, and its summary agrees with the Lean it generated."""
import csv, hashlib, pathlib, re, subprocess, sys

import pytest

ROOT = pathlib.Path(__file__).parents[1]
DATA = ROOT / 'data' / 'immunology'
LEAN = ROOT / 'BioLean' / 'Lib' / 'Immune' / 'Cells.lean'
SCRIPT = ROOT / 'scripts' / 'immunology' / 'import_cl.py'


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
    for group in ('lineage', 'markers', 'functions'):
        assert int(pinned[group]) == sum(int(r[group]) > 0 for r in stated), group
    assert re.search(rf'theorem cells_length : cells.length = {len(stated)} ', lean)


def test_each_statement_cites_its_cl_axiom():
    lean = LEAN.read_text()
    assert 'kind := .curatedDb, eco := some "ECO:0000305"' in lean and 'Cell Ontology releases/' in lean
    # every statement line is a helper applied to (axiom kind, the cell, the object)
    for cell, body in re.findall(r'^def cell_(CL_\d{7}) : Cell := ⟨\1,\n(.*?)⟩\n', lean, re.M | re.S):
        for item in re.findall(r'(\w+) (true|false) (\w+) (\w+)', body):
            assert item[2] == cell, (cell, item)


def test_generated_files_are_current():
    """Regenerates from the cached cl.obo; skipped when the 20 MB download is not cached."""
    sys.path.insert(0, str(SCRIPT.parent))
    import import_cl
    cached = import_cl.bl.CACHE / hashlib.sha256(import_cl.CL_URL.encode()).hexdigest()[:12] / 'cl.obo'
    if not cached.exists(): pytest.skip('cl.obo not cached; run scripts/immunology/import_cl.py once')
    subprocess.run([sys.executable, str(SCRIPT), '--check'], check=True, capture_output=True)
