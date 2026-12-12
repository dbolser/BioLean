"""G2.17b: the pinned answers of scripts/immunology/def_functions.py are whole and consistent."""
import csv, pathlib, sys

ROOT = pathlib.Path(__file__).parents[1]
DATA = ROOT / 'data' / 'immunology'
sys.path.insert(0, str(ROOT / 'scripts' / 'immunology'))


def rows(name):
    with open(DATA / name, newline='', encoding='utf-8') as f:
        return list(csv.DictReader((l for l in f if not l.startswith('#')), delimiter='\t'))


def test_one_row_per_cell_with_known_verdicts():
    import def_functions as d
    got = rows('cell_def_functions.tsv')
    assert len(got) == len({r['id'] for r in got}) == 177
    assert {r['verdict'] for r in got} <= set(d.VERDICTS)
    stated = {r['id']: r for r in rows('cells_stated.tsv')}
    for r in got:  # every cell had a definition paper and a marker but no function before G2.17b
        s = stated[r['id']]
        assert s['def_pmids'] and int(s['markers']) > 0 and int(s['functions']) == 0, r['id']
        assert all(int(s[k]) == 0 for k in ('go_functions', 'gocam_functions', 'mouse_go_functions')), r['id']


def test_accepted_rows_passed_both_checkers():
    for r in rows('cell_def_functions.tsv'):
        if r['verdict'] == 'accepted':
            assert r['pmid'] in r['reason'] and 'Recheck:' in r['reason'] and r['quote'], r['id']
            assert r['pmid'] in (dict((x['id'], x['def_pmids']) for x in rows('cells_stated.tsv'))[r['id']]).split('|')
        if r['verdict'] == 'no_function':
            assert not (r['go_id'] or r['pmid'] or r['quote']), r['id']


def test_reference_sample_is_in_the_run():
    got = {r['id']: r for r in rows('cell_def_functions.tsv')}
    ref = rows('cell_def_functions_reference.tsv')
    assert len(ref) == 40 and all(r['id'] in got for r in ref)
    same = sum((got[r['id']]['verdict'] == 'accepted') == (r['accept'] == 'yes') for r in ref)
    assert same == 38  # the two that differ are noted in the reference (the recheck was right)


def test_candidates_prefer_shared_words():
    import def_functions as d
    bp = {'GO:1': ('cytokine production', ''), 'GO:2': ('chemokine production', ''), 'GO:3': ('cell killing', '')}
    assert d.candidates('cytokine production', bp)[0] == 'GO:1'
    assert 'GO:3' not in d.candidates('cytokine production', bp)
