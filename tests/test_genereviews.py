"""G2.9j: GeneReviews chapters as the paper for inborn-error symptoms HPO cites only to OMIM or infers.
The pinned checks of scripts/immunology/genereviews.py are whole and consistent, and import_iei.py states the accepted
ones, and only those, as GR evidence."""
import csv, json, pathlib, re, sys

ROOT = pathlib.Path(__file__).parents[1]
DATA = ROOT / 'data' / 'immunology'
LEAN = ROOT / 'BioLean' / 'Lib' / 'Immune'
sys.path.insert(0, str(ROOT / 'scripts' / 'immunology'))


def rows(name):
    with open(DATA / name, newline='', encoding='utf-8') as f:
        return list(csv.DictReader((l for l in f if not l.startswith('#')), delimiter='\t'))


def test_pinned_checks_have_known_verdicts_and_one_row_per_term():
    import genereviews as g
    got = rows('iei_genereviews.tsv')
    assert got and {r['verdict'] for r in got} <= set(g.VERDICTS)
    keys = [(r['omim'], r['nbk'], r['hpo_id']) for r in got]
    assert len(keys) == len(set(keys))
    stated = {r['id']: r for r in rows('iei_stated.tsv')}
    for r in got:
        assert r['omim'].startswith('OMIM:') and re.fullmatch(r'NBK\d+', r['nbk']) and int(r['pmid']) > 0
        assert 1993 <= int(r['year']) <= 2026  # the chapter's last update
        assert set(r['candidate_from'].split('|')) <= {'hpo', 'iuis'}
        for i in r['rows'].split('|'):  # every row checked had no symptom from HPO or Orphanet (papers came later, G2.9l)
            assert r['omim'] in stated[i]['diseases'].split('|'), i
            assert stated[i]['symptom_source'] in ('', 'genereviews', 'papers'), i
        if r['verdict'] == 'accepted':
            assert r['quote'] and 'Recheck:' in r['reason'] and r['model'] == 'haiku,opus', r
            assert r['scope'] in ('disease', 'disorder'), r
        else:
            assert not r['scope'], r
        if r['verdict'] in ('not_supported', 'quote_not_found'): assert not r['quote'] and r['model'] == 'haiku', r


def test_accepted_checks_are_the_genereviews_symptoms_in_lean():
    accepted = {(r['omim'], r['hpo_id']): r for r in rows('iei_genereviews.tsv') if r['verdict'] == 'accepted'}
    lean = {}
    for p in LEAN.glob('IEISymptoms*.lean'):
        for d, t, items in re.findall(r'^  hasPhenotype (OMIM_\d+) (HP_\d+) \[(.*)\]\]?,?$', p.read_text(), re.M):
            gr = re.findall(r'GR (\d+) (\d{4}) "(NBK\d+)" "((?:[^"\\]|\\.)*)"', items)
            if gr: lean[(d.replace('_', ':'), t.replace('_', ':'))] = (gr, items)
    assert accepted and lean.keys() == accepted.keys()
    for k, (gr, items) in lean.items():
        r = accepted[k]
        assert [x[:3] for x in gr] == [(r['pmid'], r['year'], r['nbk'])]
        assert json.loads(f'"{gr[0][3]}"') == r['quote']
        assert not re.search(r'\b(PCS|TAS|ORPHA) \d+', items), k  # a GeneReviews disease has no HPO or Orphanet paper
    stated = rows('iei_stated.tsv')
    gr_rows = [s for s in stated if s['symptom_source'] == 'genereviews']
    assert {i for r in accepted.values() for i in r['rows'].split('|')} == {s['id'] for s in gr_rows}
    ents = (LEAN / 'IEIEntities.lean').read_text()
    assert re.search(r'def GR \(pmid year : Nat\) \(chapter quote : String\) : Evidence :=\n  \{ pmid, year, '
                     r'kind := \.\w+, eco := some "ECO:0000304"', ents)


XML = b'''<book-part-wrapper><book-part><book-part-meta><title-group><title>Made-up <italic>Syndrome</italic></title>
</title-group><pub-history><date><year>2008</year></date><date><year>2024</year></date></pub-history>
<abstract><sec><title>Clinical characteristics</title><p>Neutropenia is   common.</p></sec>
<sec><title>Diagnosis/testing</title><p>Not this.</p></sec></abstract></book-part-meta>
<body><sec id="x.Diagnosis"><p>Nor this.</p></sec><sec id="x.Clinical_Characteristics">
<sec id="x.Clinical_Description"><title>Clinical Description</title><p>Infections recur [Smith 2001].</p>
<list><list-item><p>Item one.</p></list-item></list>
<table-wrap><table><tr><td>Feature</td><td>%</td></tr><tr><td>Eczema</td><td>40</td></tr></table></table-wrap></sec>
<sec id="x.Phenotype_Correlations_by_Gene"><title>Phenotype Correlations by Gene</title><p>GENE1: mild.</p></sec>
<sec id="x.Prevalence"><p>Rare.</p></sec></sec></body></book-part></book-part-wrapper>'''


def test_chapter_reads_the_clinical_sections_only():
    import genereviews as g
    ch = g.chapter(XML)
    assert ch['title'] == 'Made-up Syndrome' and ch['year'] == 2024
    assert ch['parts'] == [('Summary: clinical characteristics', ['Neutropenia is common.']),
                           ('Clinical Description', ['Infections recur [Smith 2001].', 'Item one.', 'Feature | %',
                                                     'Eczema | 40']),
                           ('Phenotype Correlations by Gene', ['GENE1: mild.'])]
    assert g.listing(ch).splitlines()[1] == '[1] Neutropenia is common.'


def test_chapters_by_omim_skips_the_header(tmp_path):
    import genereviews as g
    p = tmp_path / 'm.txt'
    p.write_text('#NBK_id\tGR_shortname\tOMIM\nNBK1\tfa\t227650\nNBK1\tfa\t600901\n')
    assert g.chapters_by_omim(p) == {'OMIM:227650': {('NBK1', 'fa')}, 'OMIM:600901': {('NBK1', 'fa')}}


CH = {'title': 'Made-up Syndrome', 'year': 2024,
      'parts': [('Clinical Description', ['Recurrent bacterial infections occur in most affected people.'])]}
X = {'name': 'Made-up disease', 'rows': ['r1'], 'genes': {'G1'},
     'terms': {'HP:1': {'hpo'}, 'HP:2': {'iuis'}, 'HP:3': {'hpo', 'iuis'}}}
LABELS = {'HP:1': 'Recurrent infections', 'HP:2': 'Eczema', 'HP:3': 'Neutropenia'}


def run_one(monkeypatch, check, recheck):
    import genereviews as g
    calls = []

    def model(m, system, prompt, schema):
        calls.append((m, system))
        out = {g.CHECK: check, g.RECHECK: recheck}[system]
        return type('R', (), {'output': {'terms': out}})()
    monkeypatch.setattr(g, 'MODEL', model)
    return {r['hpo_id']: r for r in g.one('OMIM:1', X, 'NBK1', 'x', CH, LABELS, {}, 'haiku', 'opus')}, calls


QUOTE = 'Recurrent bacterial infections occur in most affected people'


def test_one_accepts_only_quotes_found_and_rechecked(monkeypatch):
    check = [{'hpo_id': 'HP:1', 'supported': True, 'quote': QUOTE, 'reason': 'r1'},
             {'hpo_id': 'HP:2', 'supported': True, 'quote': 'Eczema is seen in most affected people', 'reason': 'r2'},
             {'hpo_id': 'HP:3', 'supported': False, 'quote': '', 'reason': 'r3'}]
    got, calls = run_one(monkeypatch, check, [{'hpo_id': 'HP:1', 'sound': True, 'scope': 'disorder', 'reason': 'ok'}])
    assert [m for m, _ in calls] == ['haiku', 'opus']
    assert (got['HP:1']['verdict'], got['HP:1']['scope'], got['HP:1']['quote']) == ('accepted', 'disorder', QUOTE)
    assert got['HP:1']['model'] == 'haiku,opus' and 'Recheck: ok' in got['HP:1']['reason']
    assert (got['HP:2']['verdict'], got['HP:2']['quote']) == ('quote_not_found', '')
    assert got['HP:3']['verdict'] == 'not_supported' and got['HP:3']['candidate_from'] == 'hpo|iuis'


def test_one_rejects_what_the_rechecker_rejects_or_skips(monkeypatch):
    check = [{'hpo_id': t, 'supported': True, 'quote': QUOTE, 'reason': 'r'} for t in ('HP:1', 'HP:3')]
    got, _ = run_one(monkeypatch, check, [{'hpo_id': 'HP:1', 'sound': False, 'scope': 'disease', 'reason': 'broader'}])
    assert got['HP:1']['verdict'] == 'rejected_on_recheck' and not got['HP:1']['scope']
    assert got['HP:3']['verdict'] == 'rejected_on_recheck' and 'no answer' in got['HP:3']['reason']
    assert got['HP:2']['verdict'] == 'not_supported' and 'no answer' in got['HP:2']['reason']


def test_one_makes_no_recheck_call_without_a_found_quote(monkeypatch):
    got, calls = run_one(monkeypatch, [], None)
    assert [m for m, _ in calls] == ['haiku'] and {r['verdict'] for r in got.values()} == {'not_supported'}


def test_subtype_review_covers_every_accepted_check_and_drops_only_its_own():
    """G2.9k: every accepted check was read against its subtype's reports; a dropped one is pinned rejected_subtype."""
    import copy, genereviews as g
    got, review = rows('iei_genereviews.tsv'), {(r['omim'], r['hpo_id']): r for r in rows('iei_genereviews_subtype.tsv')}
    assert {v['verdict'] for v in review.values()} <= {'holds', 'dropped'}
    assert all(bool(v['pmid']) == bool(v['quote']) for v in review.values())
    checked = {(r['omim'], r['hpo_id']): r['verdict'] for r in got if r['verdict'] in ('accepted', 'rejected_subtype')}
    assert checked.keys() == review.keys()
    assert all((v == 'rejected_subtype') == (review[k]['verdict'] == 'dropped') for k, v in checked.items())
    assert g.subtype(copy.deepcopy(got)) == got  # the pinned file is already reviewed


def test_subtype_drops_and_stops_on_an_unreviewed_check(tmp_path):
    import pytest, genereviews as g
    p = tmp_path / 'r.tsv'
    p.write_text('omim\thpo_id\tgene\tverdict\tpmid\tquote\treason\nOMIM:1\tHP:1\tG\tdropped\t\t\tnot in its reports\n')
    out = g.subtype([{'omim': 'OMIM:1', 'hpo_id': 'HP:1', 'verdict': 'accepted', 'scope': 'disorder', 'reason': 'r.'},
                     {'omim': 'OMIM:1', 'hpo_id': 'HP:2', 'verdict': 'not_supported', 'scope': '', 'reason': ''}], p)
    assert (out[0]['verdict'], out[0]['scope']) == ('rejected_subtype', '') and 'not in its reports' in out[0]['reason']
    with pytest.raises(SystemExit):
        g.subtype([{'omim': 'OMIM:2', 'hpo_id': 'HP:1', 'verdict': 'accepted', 'scope': 'disease', 'reason': ''}], p)
