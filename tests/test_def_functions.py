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


def test_pinned_accepted_rows_name_both_checkers_and_a_species():
    for r in rows('cell_def_functions.tsv'):
        if r['verdict'] == 'accepted':
            assert r['pmid'] in r['reason'] and 'Recheck:' in r['reason'] and r['quote'], r['id']
            assert r['taxon'] in ('human', 'mouse'), r['id']
            assert r['pmid'] in (dict((x['id'], x['def_pmids']) for x in rows('cells_stated.tsv'))[r['id']]).split('|')
        if r['verdict'] == 'no_function':
            assert not (r['go_id'] or r['pmid'] or r['quote']), r['id']


def test_reference_sample_is_in_the_run():
    import def_functions as d
    got = {r['id'] for r in rows('cell_def_functions.tsv')}
    ref = rows('cell_def_functions_reference.tsv')
    assert len(ref) == 40 and all(r['id'] in got for r in ref)
    assert d.agree(None) == (38, 40)  # the two that differ are noted in the reference (the recheck was right)


def test_candidates_prefer_shared_words():
    import def_functions as d
    bp = {'GO:1': ('cytokine production', ''), 'GO:2': ('chemokine production', ''), 'GO:3': ('cell killing', '')}
    assert d.candidates('cytokine production', bp)[0] == 'GO:1'
    assert 'GO:3' not in d.candidates('cytokine production', bp)


CELL = {'id': 'CL:9', 'label': 'made-up cell', 'def': 'A cell that secretes   antibody.', 'pmids': [1]}
ABSTRACT = {'title': 't', 'abstract': 'Made-up cells secrete antibody in mice. Other text here.'}


def run_one(monkeypatch, extract, check, recheck):
    """`one` on CELL with stubbed model answers (by system prompt) and abstract."""
    import def_functions as d
    answers = {d.EXTRACT: extract, d.CHECK: check, d.RECHECK: recheck}
    monkeypatch.setattr(d, 'call', lambda model, system, prompt, schema: (answers[system], model, 0.0))
    monkeypatch.setattr(d, 'abstract', lambda p: ABSTRACT)
    bp = {'GO:1': ('antibody secretion', '')}
    return d.one(CELL, 'haiku', bp, {'antibody secretion': {'GO:1'}}, 'opus')


GOOD = {'has_function': True, 'phrase': 'secretes antibody', 'go_name': 'antibody secretion'}
SOUND = {'supports': True, 'quote': 'Made-up cells secrete antibody in mice', 'reason': 'r'}


def test_one_accepts_a_rechecked_quote_with_its_species(monkeypatch):
    r = run_one(monkeypatch, GOOD, SOUND, {'sound': True, 'species': 'mouse', 'reason': 'ok'})
    assert (r['verdict'], r['go_id'], r['pmid'], r['taxon']) == ('accepted', 'GO:1', 1, 'mouse')
    assert r['model'] == 'haiku,opus'


def test_one_prefers_human_evidence(monkeypatch):
    import def_functions as d
    cell = {**CELL, 'pmids': [1, 2]}
    rechecks = iter([{'sound': True, 'species': 'mouse', 'reason': 'm'}, {'sound': True, 'species': 'human', 'reason': 'h'}])
    answers = {d.EXTRACT: GOOD, d.CHECK: SOUND}
    monkeypatch.setattr(d, 'call', lambda model, system, prompt, schema:
                        (answers[system] if system in answers else next(rechecks), model, 0.0))
    monkeypatch.setattr(d, 'abstract', lambda p: ABSTRACT)
    r = d.one(cell, 'haiku', {'GO:1': ('antibody secretion', '')}, {'antibody secretion': {'GO:1'}}, 'opus')
    assert (r['verdict'], r['pmid'], r['taxon']) == ('accepted', 2, 'human')


def test_one_rejects_what_the_rechecker_rejects(monkeypatch):
    r = run_one(monkeypatch, GOOD, SOUND, {'sound': False, 'species': 'mouse', 'reason': 'broader population'})
    assert r['verdict'] == 'rejected_on_recheck' and 'broader population' in r['reason']
    r = run_one(monkeypatch, GOOD, SOUND, {'sound': True, 'species': 'other', 'reason': 'rat'})
    assert r['verdict'] == 'rejected_on_recheck' and 'other species' in r['reason']


def test_one_rejects_a_quote_not_in_the_abstract(monkeypatch):
    r = run_one(monkeypatch, GOOD, {**SOUND, 'quote': 'Made-up cells secrete antibody in humans'}, None)
    assert r['verdict'] == 'not_supported' and 'quote not found' in r['reason']


def test_one_needs_the_phrase_in_the_definition(monkeypatch):
    r = run_one(monkeypatch, {**GOOD, 'phrase': 'kills tumour cells'}, SOUND, None)
    assert r['verdict'] == 'phrase_not_in_definition'
    r = run_one(monkeypatch, {**GOOD, 'phrase': '<b></b>'}, SOUND, None)  # empty once markup is removed
    assert r['verdict'] == 'phrase_not_in_definition'


def test_fill_checks_model_and_schema(tmp_path, monkeypatch):
    import argparse, json, pytest, def_functions as d
    monkeypatch.setattr(d, 'CACHE', tmp_path)
    pend = [{'key': 'k1', 'model': 'opus', 'system': '', 'prompt': '', 'schema': d.RECHECK_SCHEMA}]
    (tmp_path / 'p.json').write_text(json.dumps(pend))
    def fill(answer, model='opus'):
        (tmp_path / 'a.json').write_text(json.dumps([{'key': 'k1', 'answer': answer}]))
        d.fill(argparse.Namespace(pending=tmp_path / 'p.json', answers=tmp_path / 'a.json', model=model, model_used=None))
    with pytest.raises(SystemExit, match='not a boolean'):
        fill({'sound': 'false', 'species': 'human', 'reason': 'r'})
    with pytest.raises(SystemExit, match='not in'):
        fill({'sound': True, 'species': 'rat', 'reason': 'r'})
    with pytest.raises(SystemExit, match='asked for opus'):
        fill({'sound': True, 'species': 'human', 'reason': 'r'}, model='haiku')
    fill({'sound': True, 'species': 'human', 'reason': 'r'})
    assert json.loads((tmp_path / 'model' / 'k1.json').read_text())['model'] == 'opus (agent)'
