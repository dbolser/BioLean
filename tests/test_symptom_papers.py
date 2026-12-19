"""G2.9f: a checked paper for one immune symptom of each inborn error whose OMIM disease had none; G2.9h: the same for
inborn errors with no database disease, from case reports, the disease the IUIS row's own.
The picks, links, pinned rechecks and the Lean agree, and import_iei.py states the accepted quotes, and only those."""
import csv, json, pathlib, re

ROOT = pathlib.Path(__file__).parents[1]
DATA = ROOT / 'data' / 'immunology'
LEAN = ROOT / 'BioLean' / 'Lib' / 'Immune'


def rows(path):
    with open(path, newline='', encoding='utf-8') as f:
        return list(csv.DictReader((l for l in f if not l.startswith('#')), delimiter='\t'))


def disease(key):
    """G2.13e: an inheritance conflict's quotes are filed under its subtype (OMIM:259680.AD); the disease is the OMIM id."""
    return key.split('.')[0] if key.startswith('OMIM:') else key


def links():
    return json.loads((DATA / 'iei_symptom_links.json').read_text(encoding='utf-8'))['links']


def test_one_link_per_picked_row_with_its_term_and_seeds():
    picks, cases = rows(DATA / 'iei_symptom_picks.tsv'), rows(DATA / 'iei_case_picks.tsv')
    second = rows(DATA / 'iei_symptom_picks_second.tsv')  # G2.9l
    ls = links()
    assert len(picks) + len(cases) + len(second) == len(ls) == len({k['id'] for k in ls})
    by_row = {k['row']: k for k in ls if '-HP' not in k['id']}
    # G2.9k-a: a sentence chosen by hand (`sentence_search.py seed`) is kept on a rerun, and is from one of the seeds
    assert all(set(k.get('seed_sentences', {})) <= set(k['seed_pmids']) for k in ls)
    assert any(k.get('seed_sentences') for k in ls)
    first = {p['row']: p for p in picks}
    for p in second:  # G2.9l: a second term for a G2.9f row, its link's id ends in the term
        k = next(k for k in ls if k['id'] == by_row[p['row']]['id'] + '-' + p['hpo_id'].replace(':', ''))
        assert (k['row'], k['omim'], k['target']) == (p['row'], p['omim'], p['label']) and p['hpo_id'] != first[p['row']]['hpo_id']
        # G2.9l-a: the disease's seeds, then the pick's own (pipe-separated), each once
        hand = [x for x in p['seed_pmid'].split('|') if x]
        # (subsets, since G2.9k-a keeps seeds added by hand with `sentence_search.py seed` on either link)
        sib, sib_pick = by_row[p['row']], first[p['row']]
        disease = [x for x in sib['seed_pmids'] if x not in sib_pick['seed_pmid'].split('|') and x not in sib.get('seed_sentences', {})]
        assert set(disease + hand) <= set(k['seed_pmids']) and all(x.isdigit() for x in hand + k['seed_pmids'])
    stated = {r['id']: r for r in rows(DATA / 'iei_stated.tsv')}
    for p in picks:
        k = by_row[p['row']]
        assert (k['omim'], k['hpo_id'], k['target']) == (p['omim'], p['hpo_id'], p['label'])
        assert k['effect'] == 'raises' and k['seed_pmids'] and all(s.isdigit() for s in k['seed_pmids'])
        assert p['omim'] in stated[p['row']]['diseases'].split('|')
        # G2.9l-d: the pick's own seeds (pipe-separated) join the link's seeds
        hand = [x for x in p['seed_pmid'].split('|') if x]
        assert all(x.isdigit() for x in hand) and set(hand) <= set(k['seed_pmids']), p['row']
        # a row that had a symptom with a paper from HPO, Orphanet or GeneReviews never needed one
        assert stated[p['row']]['symptom_source'] in ('', 'papers'), p['row']
    iuis = {r['id']: r for r in rows(DATA / 'iei.tsv')}
    for p in cases:  # G2.9h: no database disease, a step; the case reports are the seeds
        k, s = by_row[p['row']], stated[p['row']]
        assert k['omim'] == ii().iuis_disease(iuis[p['row']])[0] and (k['hpo_id'], k['target']) == (p['hpo_id'], p['label'])
        assert set(p['seed_pmids'].split('|')) <= set(k['seed_pmids']) and all(x.isdigit() for x in k['seed_pmids'])
        assert int(s['step_papers']) and s['diseases'] in ('', k['omim']) and s['match'] in ('none', 'conflict', 'ambiguous', 'case_report')
        assert (s['match'] == 'case_report') == (s['symptom_source'] == 'papers'), p['row']


def ii():
    import sys
    sys.path.insert(0, str(ROOT / 'scripts' / 'immunology'))
    import import_iei
    return import_iei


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
        assert (disease(r['omim']), r['hpo_id'], r['rows']) == (k['omim'], k['hpo_id'], k['row'])
        assert r['found_in'] in ('abstract', 'full text') and r['quote'] and 1900 < int(r['year']) <= 2026
        # the model as the subagent route (G2.9f, 'haiku (agent)') or the claude CLI (G2.9h, 'claude-haiku-5-5') wrote it
        first, recheck = (re.match(r'([^:]*): (.*)', r[k]).groups() for k in ('first_check', 'recheck'))
        assert 'haiku' in first[0] and first[1].startswith('supports, sound.') and 'opus' in recheck[0]
        assert (r['verdict'] == 'accepted') == recheck[1].startswith('supports, sound.')


def test_pin_keeps_reviewer_rejections_when_the_recheck_lost_them(tmp_path):
    """Bug from G2.13e (PR 419): rerunning the Opus `check` without `--rejected` wrote its marks with the reviewer's
    rejections undone, and `pin` would have accepted 4 more rows. `pin` reads the marks through `rechecked`, which
    applies rejected.tsv itself: from Opus marks with every rejection undone, it gives the committed verdicts."""
    import sys
    sys.path.insert(0, str(ROOT / 'scripts' / 'immunology'))
    import symptom_papers as sp
    opus = rows(sp.OPUS)
    undone = 0
    for r in opus:  # as a check rerun without `--rejected` writes them
        if r['reason'].startswith('rejected in review'):
            r.update(sound='yes', reason=r['reason'].split(" Checker's reason: ", 1)[1])
            undone += 1
    assert undone and undone == len(rows(sp.REJECTED))
    lost = tmp_path / 'marks.tsv'
    sp.le.write_marks(lost, opus)
    verdict = lambda rs: [(r['link'], r['pmid'], r['quote'], r['mark'], r['sound']) for r in rs]
    assert verdict(sp.rechecked(lost)) == verdict(rows(sp.OPUS))
    assert verdict(sp.rechecked(sp.OPUS)) == verdict(rows(sp.OPUS))  # applying them again changes nothing


def test_accepted_quotes_are_the_paper_symptoms_in_lean():
    accepted = {}
    for r in rows(DATA / 'iei_symptom_papers.tsv'):
        if r['verdict'] == 'accepted': accepted.setdefault((r['omim'], r['hpo_id']), {}).setdefault(r['pmid'], r)
    lean = {}
    for p in LEAN.glob('IEISymptoms*.lean'):
        for d, t, items in re.findall(r'^  hasPhenotype (OMIM_\d+|BIOLEAN_iei_\w+) (HP_\d+) \[(.*)\]\]?,?$', p.read_text(), re.M):
            ep = re.findall(r'\b(EPR?) (\d+) (\d{4}) "((?:[^"\\]|\\.)*)"', items)
            if ep: lean[(d, t.replace('_', ':'))] = (ep, items)
    accepted = {(re.sub(r'\W', '_', disease(d)), t): v for (d, t), v in accepted.items()}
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


def test_inheritance_conflicts_take_only_their_subtypes_papers():
    """G2.13e: a reviewed inheritance conflict (G2.13c) is seeded only with its pick's papers, says its subtype, and its
    Lean row takes only the subtype's own symptoms list, never HPO's for the disease."""
    matches = {r['id']: r for r in rows(DATA / 'iei_uniprot_matches.tsv')}
    conflicts = {'IL1R1 / CRMO3 IL1R1 disorder / T7.3', 'STING1 / STING-like disease / T7.1'}
    picks = rows(DATA / 'iei_symptom_picks.tsv') + rows(DATA / 'iei_symptom_picks_second.tsv')
    index = (LEAN / 'IEI.lean').read_text(encoding='utf-8')
    for k in (k for k in links() if k['row'] in conflicts):
        own = {x for p in picks if p['row'] == k['row'] and p['hpo_id'] == k['hpo_id'] for x in p['seed_pmid'].split('|')}
        assert set(k['seed_pmids']) == own and k['context'].endswith(f'({matches[k["row"]]["inheritance"]})')
    for r in rows(DATA / 'iei_symptom_papers.tsv'):
        if r['rows'] in conflicts: assert r['omim'] == f'{matches[r["rows"]]["disease"]}.{matches[r["rows"]]["inheritance"]}'
    for i in conflicts:
        block = index.split(f'id := "{i}"')[1].split('cellCounts')[0]
        sym = re.search(r'symptoms := (.*),', block).group(1)
        d = matches[i]['disease'].replace(':', '_')
        assert sym in ('[]', f'symptoms_{d}_{matches[i]["inheritance"]}'), sym
