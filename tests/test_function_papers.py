"""G2.17d: a searched paper for each function a cell's CL definition states but its cited abstracts did not show.
The links, pinned rechecks, species and the Lean agree, and import_cl.py states the accepted quotes, and only those."""
import csv, json, pathlib, re, sys

ROOT = pathlib.Path(__file__).parents[1]
DATA = ROOT / 'data' / 'immunology'
GO_LEAN = ROOT / 'BioLean' / 'Lib' / 'Immune' / 'CellGOFunctions.lean'
LEAN = ROOT / 'BioLean' / 'Lib' / 'Immune' / 'Cells.lean'


def rows(path):
    with open(path, newline='', encoding='utf-8') as f:
        return list(csv.DictReader((l for l in f if not l.startswith('#')), delimiter='\t'))


def links():
    return json.loads((DATA / 'cell_function_links.json').read_text(encoding='utf-8'))['links']


def test_one_link_per_unshown_definition_function():
    todo = [r for r in rows(DATA / 'cell_def_functions.tsv') if r['verdict'] in ('not_supported', 'rejected_on_recheck')]
    ls = links()
    assert len(todo) == len(ls) == 11
    for r, k in zip(todo, ls):
        assert (k['cell'], k['go_id'], k['target'], k['effect']) == (r['id'], r['go_id'], r['go_label'], 'raises')
        assert r['phrase'] in k['meaning'] and 'seed_pmids' not in k
        assert ('human cells only' in k['meaning']) == r['label'].endswith(', human')


def test_pinned_rechecks_follow_the_first_check():
    sys.path.insert(0, str(ROOT / 'scripts' / 'immunology'))
    import function_papers as fp
    got = rows(DATA / 'cell_function_papers.tsv')
    haiku = {(r['link'], r['pmid']) for r in rows(DATA / 'function_papers' / 'haiku' / 'marks.tsv')
             if r['sound'] == 'yes' and r['mark'] == 'supports'}
    assert {(r['link'], r['pmid']) for r in got} == haiku  # every quote Haiku passed, and only those, was rechecked
    ls = {k['id']: k for k in links()}
    for r in got:
        assert r['verdict'] in fp.VERDICTS and r['id'] == ls[r['link']]['cell']
        # the model as the CLI names it: an alias, the agent route, or (since C21-e-fa-d's recheck) its full id
        assert r['first_check'].startswith(('haiku', 'claude-haiku')) and ': supports, sound.' in r['first_check']
        model, _, verdict = r['recheck'].partition(': ')
        ok = 'opus' in model and verdict.startswith('supports, sound.')
        assert (r['verdict'] == 'rejected_on_recheck') == (not ok)
        if r['verdict'] == 'accepted':
            assert r['taxon'] in fp.taxa(r['label']) and r['species_note']


def test_accepted_quotes_are_the_searched_functions_in_lean():
    go, lean = GO_LEAN.read_text(), LEAN.read_text()
    acc = [r for r in rows(DATA / 'cell_function_papers.tsv') if r['verdict'] == 'accepted']
    stated = {r['id'].replace(':', '_'): int(r['search_functions']) for r in rows(DATA / 'cells_stated.tsv')}
    cells = {r['id'].replace(':', '_') for r in acc}
    assert {c for c, n in stated.items() if n} == cells
    assert set(re.findall(r'^def fnpaper_(CL_\d{7}) :', go, re.M)) == cells
    assert {c for c in cells if f'fnpaper_{c}' in lean} == cells
    for r in acc:
        c = r['id'].replace(':', '_')
        body = re.search(rf'^def fnpaper_{c} : List Statement := \[\n(.*?)\]\n\n', go, re.M | re.S)[1]
        helper = 'fnMouseCapableOfP' if r['taxon'] == 'mouse' else 'fnCapableOfP'
        assert f'{helper} {c} {r["go_id"].replace(":", "_")}\n    [fnPaper {r["pmid"]} {r["year"]} ' in body, c
        assert r['quote'].replace('"', '\\"') in body, c


def test_decidual_names_only_on_the_two_uterine_nk_links():
    """G2.17i: dNK1 and dNK2 (Vento-Tormo 2018) are named on uNK1 and uNK2's links only, so the other links stay cached."""
    named = {k['cell']: k for k in links() if 'decidua of pregnancy' in k['agent']}
    assert set(named) == {'CL:4052051', 'CL:4052052'}
    for cell, n in (('CL:4052051', 'dNK1'), ('CL:4052052', 'dNK2')):
        assert n in named[cell]['agent'] and f'a quote about {n} cells names this cell type' in named[cell]['meaning']
