"""G2.8: the Reactome import covers every reaction of the G2 list, its per-reaction table agrees with the generated
Lean, the modules keep to the C1 size, and the BioPAX rebuild of the probe sample agrees with the probe."""
import csv, json, pathlib, re, subprocess, sys

import pytest

ROOT = pathlib.Path(__file__).parents[1]
DATA = ROOT / 'data' / 'immunology'
LEAN = ROOT / 'BioLean' / 'Lib' / 'Immune'
SCRIPT = ROOT / 'scripts' / 'immunology' / 'import_reactome.py'
SHARDS = sorted(LEAN.glob('ReactomeReactions[0-9]*.lean'), key=lambda p: int(re.search(r'(\d+)\.lean$', p.name)[1]))


def tsv(name):
    with open(DATA / name, newline='', encoding='utf-8') as f:
        return list(csv.DictReader(f, delimiter='\t'))


STATED, SUMMARY = tsv('reactome_stated.tsv'), json.loads((DATA / 'reactome_import_summary.json').read_text())


def test_every_reaction_is_imported_in_list_order():
    ids = [r['id'] for r in tsv('reactions.tsv')]
    defined = [m for p in SHARDS for m in re.findall(r'^def \w+ : Rx :=\n  let r := rxn "([^"]+)"', p.read_text(), re.M)]
    assert defined == ids == [r['id'] for r in STATED]


def test_table_and_guards_agree():
    total = 0
    for i, p in enumerate(SHARDS, 1):
        text = p.read_text()
        n = int(re.search(rf'^#guard statements{i}.length == (\d+)$', text, re.M)[1])
        assert n <= 5000 or text.count(' : Rx :=') == 1   # C1: about 5,000 statements a module
        total += n
    assert total == sum(int(r['statements']) for r in STATED) == SUMMARY['statements']
    index = (LEAN / 'Reactome.lean').read_text()
    assert f'#guard statements.length == {total}' in index
    with_paper = sum(int(r['papers']) > 0 for r in STATED)
    assert f'#guard (reactions.filter (!·.papers.isEmpty)).length == {with_paper}' in index


def test_share_follows_from_the_table():
    share = SUMMARY['reactions_share']
    assert share['stated_with_paper'] == sum(int(r['papers']) > 0 and r['verdict'] != 'none' for r in STATED)
    assert share['of'] == len(tsv('reactions.tsv')) == 1917
    for r in STATED:
        assert (r['verdict'] == 'full') == (not r['lost'] and r['verdict'] != 'none'), r['id']
        assert (r['paper_source'] == 'none') == (r['papers'] == '0'), r['id']


def test_every_paper_has_a_pmid_and_year():
    for p in SHARDS:
        for pmid, year in re.findall(r'\bref (\d+) (\d+)\b', p.read_text()):
            assert int(pmid) > 0 and 1900 < int(year) < 2100, (p.name, pmid, year)


def test_biopax_rebuild_of_the_probe_sample():
    """First step of G2.8: BioPAX gives the same participants and papers as the content service for all 100."""
    cmp = SUMMARY['probe_sample_from_biopax']
    for col in ('n_inputs', 'n_outputs', 'stoichiometry', 'catalyst', 'n_pmids', 'pmids'):
        assert cmp[col]['agree'] == 100, col
    assert cmp['verdict']['agree'] >= 99


def test_generated_files_are_current():
    """Regenerates offline from the cached BioPAX; skipped when it is not cached."""
    sys.path.insert(0, str(SCRIPT.parent))
    import import_reactome as ir
    if not (ir.CACHE / 'biopax' / 'biopax.zip').exists():
        pytest.skip('biopax.zip not cached; run scripts/immunology/import_reactome.py once')
    subprocess.run([sys.executable, str(SCRIPT), '--check'], check=True, capture_output=True)
