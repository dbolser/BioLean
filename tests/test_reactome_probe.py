"""G2.6: the Reactome probe sample is the seeded draw, its summary agrees with its rows, and the Lean examples are in it."""
import collections, csv, json, pathlib, random, re, subprocess, sys

import pytest

ROOT = pathlib.Path(__file__).parents[1]
DATA = ROOT / 'data' / 'immunology'
LEAN = ROOT / 'BioLean' / 'Examples' / 'ReactomeProbe.lean'
SCRIPT = ROOT / 'scripts' / 'immunology' / 'probe_reactome.py'
sys.path.insert(0, str(SCRIPT.parent))
import probe_reactome as probe  # noqa: E402


def tsv(name):
    with open(DATA / name, newline='', encoding='utf-8') as f:
        return list(csv.DictReader(f, delimiter='\t'))


ROWS, SUMMARY = tsv('reactome_probe_sample.tsv'), json.loads((DATA / 'reactome_probe_summary.json').read_text())


def test_sample_is_the_seeded_draw():
    population = sorted(r['id'] for r in tsv('reactions.tsv'))
    drawn = random.Random(probe.SEED).sample(population, probe.SAMPLE_N)
    assert [r['id'] for r in ROWS] == sorted(drawn)
    assert (SUMMARY['seed'], SUMMARY['sample'], SUMMARY['population']) == (probe.SEED, 100, 1917)


def test_verdict_follows_from_what_is_lost():
    for r in ROWS:
        assert r['verdict'] in ('full', 'loss', 'none')
        if r['verdict'] == 'full': assert not r['lost'], r['id']
        if r['verdict'] == 'loss': assert r['lost'], r['id']
        if r['plain'] == 'yes': assert r['verdict'] == 'full' and r['complexes'] == r['defined_sets'] == '0', r['id']


def test_summary_counts_the_rows():
    assert SUMMARY['verdict'] == dict(sorted(collections.Counter(r['verdict'] for r in ROWS).items()))
    assert sum(SUMMARY['verdict'].values()) == len(ROWS)
    assert SUMMARY['with_paper'] == sum(int(r['n_pmids']) > 0 for r in ROWS)
    assert SUMMARY['plain'] == sum(r['plain'] == 'yes' for r in ROWS)
    assert SUMMARY['gocam']['sample_in_export'] == sum(bool(r['gocam']) for r in ROWS)


def test_papers_agree_with_the_pinned_list():
    listed = {r['id']: r['n_pmids'] for r in tsv('reactions.tsv')}
    for r in ROWS:
        assert r['n_pmids'] == listed[r['id']], r['id']
        assert len(r['pmids'].split()) == int(r['n_pmids'])


def test_lean_examples_are_sampled_rows_with_their_papers_and_verdicts():
    lean = LEAN.read_text()
    by_id = {r['id']: r for r in ROWS}
    sections = re.findall(r'/-! ## \d+\. (R-HSA-\d+),.*?\. (Stated in full|Stated with loss|A black box event|Stoichiometry)', lean)
    assert len(sections) == 9
    for rid, how in sections:
        row = by_id[rid]
        if how == 'Stated in full': assert row['verdict'] == 'full', rid
        if how == 'Stated with loss': assert row['verdict'] == 'loss', rid
        block = lean.split(f'rxn "{rid}"')[1].split(']⟩')[0]
        assert sorted(map(int, re.findall(r'ref (\d+) \d{4}', block))) == sorted(map(int, row['pmids'].split())), rid


def test_check_reproduces_from_the_cache():
    if not (probe.CACHE / 'gocam.zip').exists(): pytest.skip('no Reactome cache on this machine; run the script once')
    done = subprocess.run([sys.executable, str(SCRIPT), '--check'], capture_output=True, text=True)
    assert done.returncode == 0, done.stderr
