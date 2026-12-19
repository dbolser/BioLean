"""Stale verdicts in the two-vote folders (task C21-e-fa-d): name them, and check one link's again in place.

A two-vote folder (`link_evidence.TWO_VOTE`: the immune-cell rounds, and G2.17d's function papers) counts a quote only
when its first checker (Haiku) and its recheck (Opus, the `-opus` folder) both mark it sound and supporting, so neither
`review --recheck` nor `run --recheck` may merge one vote into the other (G2.20a). Each row records the link it was
judged under (`link_hash`, C21-e-fa-c); a row whose link has been reworded since (C22 dropped synonyms that name a
broader cell) answers an older question. `stale` names such rows, as `link_evidence.py review` does, so `pin` can say
which counted quotes rest on them.

`recheck` asks one vote's checker again about some rows of one link, under the link as it reads now: it runs
`link_evidence.py check` on just those rows into a scratch folder, then puts each new row in place of the old one in the
committed marks file (the proposed stance, id and searcher are kept), and refreshes that link's summary counts. Every
other row and link stays byte for byte. Rows the cache has answered under today's link cost nothing.
"""
import json, pathlib, sys, tempfile

ROOT = pathlib.Path(__file__).parents[2]
sys.path.insert(0, str(ROOT / 'scripts' / 'evidence'))
import link_evidence as le  # noqa: E402

KEEP = ('id', 'proposed_stance', 'searcher_model')  # what the first run proposed, not what the checker answered


def stale(rows, links):
    """(row, why) for each row whose verdict answers another wording of its link than `links` (id -> Link) holds now."""
    return [(r, why) for r in rows if r['link'] in links and (why := le.judged_elsewhere(r, links[r['link']]))]


def name(where, found, counted=frozenset()):
    """Name stale rows on stderr, as `review` does; those in `counted` (link, pmid, quote) are flagged as counting."""
    for r, why in found:
        n = ' (counts)' if (r['link'], r['pmid'], r['quote']) in counted else ''
        print(f'{where}: {r["id"] or r["link"]} ({r["pmid"]}){n} {why}: check it again', file=sys.stderr)


def recheck(folder, links_path, link_id, model, keys, *, check=None, full_text=None):
    """Check the rows of `link_id` in `folder`/marks.tsv whose (pmid, quote) is in `keys` again with `model`, and put
    the answers in place. Returns the rows as they were and as they are now, in file order. `check` runs the checker
    (default `link_evidence.main`; tests pass a fake)."""
    folder, keys = pathlib.Path(folder), set(keys)
    links = {k.id: k for k in le.parse_links(json.loads(pathlib.Path(links_path).read_text(encoding='utf-8')))}
    rows = le.read_tsv(folder / 'marks.tsv')
    mine = [r for r in rows if r['link'] == link_id and (r['pmid'], r['quote']) in keys]
    if len(mine) != len(keys):
        sys.exit(f'{folder}: {len(keys) - len(mine)} of the rows asked for are not in marks.tsv for {link_id}')
    with tempfile.TemporaryDirectory() as tmp:
        quotes, out = pathlib.Path(tmp) / 'quotes.tsv', pathlib.Path(tmp) / 'out'
        le.write_marks(quotes, mine, links[link_id].kind == 'cell')
        argv = ['check', '--links', str(links_path), '--ids', link_id, '--quotes', str(quotes), '--out', str(out),
                '--checker-model', model] + (['--full-text', full_text] if full_text else [])
        (check or le.main)(argv)
        new = {(r['pmid'], le.norm(r['quote'])): r for r in le.read_tsv(out / 'marks.tsv')}
    before, after = [], []
    for i, r in enumerate(rows):
        if r in mine:
            s = new.get((r['pmid'], le.norm(r['quote'])))
            if s is None: sys.exit(f'{folder}: the check wrote no row for {link_id} {r["pmid"]}')
            before.append(dict(r))
            # the file's own columns only (a check also writes `statement`, which these files never held)
            rows[i] = {k: s.get(k, '') for k in r} | {k: r[k] for k in KEEP if r.get(k)} | {'quote': r['quote']}
            after.append(rows[i])
    summary = json.loads((folder / 'summary.json').read_text(encoding='utf-8'))
    every = list(links.values())
    summary['links'] = [le.retained_summary(links[x['link']], x, rows) if x['link'] == link_id else x
                        for x in summary.get('links', [])]
    le.finish(folder, every, rows, summary, {}, None)
    return before, after
