"""C21-e-fa-d: the two-vote folders name verdicts judged under an older wording of their link, and `recheck` puts a
new verdict in place without touching any other row."""
import json, pathlib, sys

ROOT = pathlib.Path(__file__).parents[1]
sys.path.insert(0, str(ROOT / 'scripts' / 'immunology'))
import two_vote  # noqa: E402

le = two_vote.le


def link(meaning='old wording'):
    return {'id': 'L1', 'agent': 'cell X', 'effect': 'raises', 'target': 'process Y', 'context': 'immune cells',
            'meaning': meaning}


def row(pmid, h, **kw):
    r = {c: '' for c in le.MARK_COLUMNS} | {'id': f'L1-{pmid}', 'link': 'L1', 'pmid': pmid, 'quote': f'quote {pmid}',
                                            'found_in': 'abstract', 'mark': 'supports', 'sound': 'yes',
                                            'proposed_stance': 'support', 'searcher_model': 'haiku',
                                            'reason': 'first', le.LINK_HASH_COLUMN: h}
    return r | kw


def setup(tmp):
    old, new = (le.parse_links({'links': [link(m)]})[0] for m in ('old wording', 'new wording'))
    links = tmp / 'links.json'
    links.write_text(json.dumps({'links': [link('new wording')]}), encoding='utf-8')
    folder = tmp / 'vote'
    rows = [row('1', le.link_hash(old)), row('2', le.link_hash(new)), row('3', ''),
            row('4', le.link_hash(old), found_in='not found', mark='irrelevant', sound='no')]
    le.write_marks(folder / 'marks.tsv', rows)
    (folder / 'summary.json').write_text(json.dumps({'links': [{'link': 'L1', 'papers_read': 9}], 'cost_searcher_usd': 0.0,
                                                     'cost_checker_usd': 0.0}), encoding='utf-8')
    return links, folder, new


def test_stale_names_only_a_judged_row_under_another_wording(tmp_path):
    links, folder, new = setup(tmp_path)
    found = two_vote.stale(le.read_tsv(folder / 'marks.tsv'), {'L1': new})
    # row 2 is under today's wording, row 3 does not say, row 4 was never judged (its quote was not found)
    assert [r['pmid'] for r, _ in found] == ['1'] and 'check it again' not in found[0][1]


def test_name_flags_a_counted_row(tmp_path, capsys):
    links, folder, new = setup(tmp_path)
    found = two_vote.stale(le.read_tsv(folder / 'marks.tsv'), {'L1': new})
    two_vote.name('vote', found, {('L1', '1', 'quote 1')})
    err = capsys.readouterr().err
    assert err.startswith('vote: L1-1 (1) (counts) judged under link') and err.rstrip().endswith('check it again')


def test_recheck_replaces_the_asked_rows_and_nothing_else(tmp_path):
    links, folder, new = setup(tmp_path)
    before = (folder / 'marks.tsv').read_text(encoding='utf-8').splitlines()
    asked = []

    def fake_check(argv):  # the checker turns the quote down under the new wording
        a = le.parser().parse_args(argv)
        asked.append(a)
        got = le.read_tsv(pathlib.Path(a.quotes))
        out = [r | {'mark': 'irrelevant', 'sound': 'no', 'reason': 'new', 'id': '', 'searcher_model': '',
                    le.STATEMENT_COLUMN: le.statement(new), le.LINK_HASH_COLUMN: le.link_hash(new)} for r in got]
        le.write_marks(pathlib.Path(a.out) / 'marks.tsv', out)

    old_rows, new_rows = two_vote.recheck(folder, links, 'L1', 'opus', {('1', 'quote 1')}, check=fake_check)
    assert asked[0].checker_model == 'opus' and asked[0].ids == 'L1'
    assert [(r['mark'], r['sound']) for r in old_rows] == [('supports', 'yes')]
    assert [(r['mark'], r['sound'], r['id'], r['searcher_model']) for r in new_rows] == [('irrelevant', 'no', 'L1-1', 'haiku')]
    after = (folder / 'marks.tsv').read_text(encoding='utf-8').splitlines()
    assert after[0] == before[0]  # no `statement` column added to a file that had none
    assert [i for i, (x, y) in enumerate(zip(before, after)) if x != y] == [1]
    assert le.link_hash(new) in after[1]
    s = json.loads((folder / 'summary.json').read_text(encoding='utf-8'))
    assert s['links'][0]['papers_read'] == 9 and s['sound_quotes'] == 2  # the link's counts follow its rows


def test_no_counted_quote_rests_on_a_stale_vote():
    """After C21-e-fa-d every quote cell_quotes.py and function_papers.py count was judged, by both votes, under the
    link as it reads now; stale rows that count for nothing stay, named."""
    import cell_quotes as cq, function_papers as fp
    links = [k for f in cq.ALL_LINKS if f.exists() for k in json.loads(f.read_text(encoding='utf-8'))['links']]
    for votes in cq.stale_rows(links, cq.rejected_pairs()).values():
        for _, found, counted in votes:
            assert not [r for r, _ in found if (r['link'], r['pmid'], r['quote']) in counted]
    for _, found, counted in fp.stale_votes():
        assert not [r for r, _ in found if (r['link'], r['pmid'], r['quote']) in counted]
