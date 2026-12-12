"""G2.9f: a checked paper for one immune symptom of each inborn error whose OMIM disease had none.
The picks, links, pinned rechecks and the Lean agree, and import_iei.py states the accepted quotes, and only those."""
import csv, json, pathlib, re

ROOT = pathlib.Path(__file__).parents[1]
DATA = ROOT / 'data' / 'immunology'
LEAN = ROOT / 'BioLean' / 'Lib' / 'Immune'


def rows(path):
    with open(path, newline='', encoding='utf-8') as f:
        return list(csv.DictReader((l for l in f if not l.startswith('#')), delimiter='\t'))


def links():
    return json.loads((DATA / 'iei_symptom_links.json').read_text(encoding='utf-8'))['links']


def test_one_link_per_picked_row_with_its_term_and_seeds():
    picks = rows(DATA / 'iei_symptom_picks.tsv')
    ls = links()
    assert len(picks) == len(ls) == len({k['id'] for k in ls})
    by_row = {k['row']: k for k in ls}
    stated = {r['id']: r for r in rows(DATA / 'iei_stated.tsv')}
    for p in picks:
        k = by_row[p['row']]
        assert (k['omim'], k['hpo_id'], k['target']) == (p['omim'], p['hpo_id'], p['label'])
        assert k['effect'] == 'raises' and k['seed_pmids'] and all(s.isdigit() for s in k['seed_pmids'])
        assert p['omim'] in stated[p['row']]['diseases'].split('|')
        assert not p['seed_pmid'] or p['seed_pmid'] in k['seed_pmids'], p['row']
        # a row that had a symptom with a paper from HPO, Orphanet or GeneReviews never needed one
        assert stated[p['row']]['symptom_source'] in ('', 'papers'), p['row']


def test_pinned_rechecks_follow_the_first_check():
    import sys
    sys.path.insert(0, str(ROOT / 'scripts' / 'immunology'))
    import symptom_papers as sp
    got = rows(DATA / 'iei_symptom_papers.tsv')
    ls = {k['id']: k for k in links()}
    haiku = {(r['link'], r['pmid']) for r in rows(DATA / 'symptom_papers' / 'haiku' / 'marks.tsv')
             if r['sound'] == 'yes' and r['mark'] == 'supports'}
    assert got and {r['verdict'] for r in got} <= set(sp.VERDICTS)
    assert {(r['link'], r['pmid']) for r in got} == haiku  # every quote Haiku passed, and only those, was rechecked
    for r in got:
        k = ls[r['link']]
        assert (r['omim'], r['hpo_id'], r['rows']) == (k['omim'], k['hpo_id'], k['row'])
        assert r['found_in'] in ('abstract', 'full text') and r['quote'] and 1900 < int(r['year']) <= 2026
        assert r['first_check'].startswith('haiku') and ': supports, sound.' in r['first_check']
        assert r['recheck'].startswith('opus')
        assert (r['verdict'] == 'accepted') == r['recheck'].startswith(('opus: supports, sound.', 'opus (agent): supports, sound.'))


def test_accepted_quotes_are_the_paper_symptoms_in_lean():
    accepted = {}
    for r in rows(DATA / 'iei_symptom_papers.tsv'):
        if r['verdict'] == 'accepted': accepted.setdefault((r['omim'], r['hpo_id']), {}).setdefault(r['pmid'], r)
    lean = {}
    for p in LEAN.glob('IEISymptoms*.lean'):
        for d, t, items in re.findall(r'^  hasPhenotype (OMIM_\d+) (HP_\d+) \[(.*)\]\]?,?$', p.read_text(), re.M):
            ep = re.findall(r'\b(EPR?) (\d+) (\d{4}) "((?:[^"\\]|\\.)*)"', items)
            if ep: lean[(d.replace('_', ':'), t.replace('_', ':'))] = (ep, items)
    assert accepted and lean.keys() == accepted.keys()
    for k, (ep, items) in lean.items():
        want = accepted[k]
        assert sorted(int(x[1]) for x in ep) == sorted(map(int, want))
        for code, pmid, year, quote in ep:
            r = want[pmid]
            assert year == r['year'] and code == ('EP' if r['study_type'] == 'human' else 'EPR')
            assert json.loads(f'"{quote}"') == r['quote']
        assert not re.search(r'\b(PCS|TAS|ORPHA|GR) \d+', items), k  # these diseases had no other paper
    stated = rows(DATA / 'iei_stated.tsv')
    assert ({i for v in accepted.values() for r in v.values() for i in r['rows'].split('|')}
            == {s['id'] for s in stated if s['symptom_source'] == 'papers'})
    ents = (LEAN / 'IEIEntities.lean').read_text()
    for code, eco in (('EP', 'ECO:0000180'), ('EPR', 'ECO:0000304')):
        assert re.search(rf'def {code} \(pmid year : Nat\) \(quote : String\) : Evidence :=\n  \{{ pmid, year, '
                         rf'kind := \.\w+, eco := some "{eco}"', ents), code
