"""Checked quotes for the lineage, markers and functions of the immune cells whose definition cites no paper (task G2.16b).

A cell counts for the G2 cells share when its lineage, a marker and a function are each stated with a paper. 33 cells
have all three in CL but no paper on their lineage, because their CL definitions cite only textbooks, curators or web
pages (G2.16); 20 of them have no cited marker either, and a few have no function with a paper. This script turns each
missing piece into one statement about the cell for the G3.5 evidence search (`scripts/evidence/link_evidence.py`,
cell mode):

    is_a      the cell is one of its CL is_a parents ("a neutrophil is a granulocyte");
    marker    the cell carries one of its CL markers (has plasma membrane part, high or low amount, expresses);
    function  the cell can do one of its CL functions (only when no function of the cell has a paper).

Any one object of the statement will do; the checker names the one the quote states. Step out first (rule 4): each
statement is seeded with papers already in the repository before any open search: the definition papers of the cell's
CL parents and children (for is_a and marker), the PMIDs of its CL comment, the papers HuBMAP's ASCT+B rows cite for it
(G2.16c), and the papers of its GO function annotations (G2.14, G2.17, G2.17c), at most SEEDS of them.

Haiku searches and checks; Opus rechecks every quote Haiku marks sound (`check --checker-model opus`), and only quotes
Opus also marks sound, for a listed object, count, less any a reviewer rejected (cell_quotes_rejected.tsv). `pin` writes them to data/immunology/cell_quotes.tsv with the
species of the cells each quote is about; import_cl.py states them in Lean (`CellQuotes.lean`).

Usage:
  uv run python scripts/immunology/cell_quotes.py links          # write data/immunology/cell_quote_links.json
  uv run python scripts/evidence/link_evidence.py run --links data/immunology/cell_quote_links.json \\
      --out data/evidence/immune_cells --searcher-model haiku --checker-model haiku --link-workers 6 --pending P
  uv run python scripts/immunology/cell_quotes.py sound          # Haiku's sound quotes, for the Opus recheck
  uv run python scripts/evidence/link_evidence.py check --links data/immunology/cell_quote_links.json \\
      --quotes data/evidence/immune_cells/sound.tsv --out data/evidence/immune_cells-opus --checker-model opus --pending P
  uv run python scripts/immunology/cell_quotes.py pin            # write data/immunology/cell_quotes.tsv
"""
import argparse, collections, csv, json, pathlib, re, sys

ROOT = pathlib.Path(__file__).parents[2]
sys.path.insert(0, str(pathlib.Path(__file__).parent))
import import_cl as ic  # noqa: E402

LINKS = ROOT / 'data' / 'immunology' / 'cell_quote_links.json'
QUOTES = ROOT / 'data' / 'immunology' / 'cell_quotes.tsv'
MARKS = ROOT / 'data' / 'evidence' / 'immune_cells' / 'marks.tsv'
SOUND = ROOT / 'data' / 'evidence' / 'immune_cells' / 'sound.tsv'
OPUS = ROOT / 'data' / 'evidence' / 'immune_cells-opus' / 'marks.tsv'
REJECTED = ROOT / 'data' / 'immunology' / 'cell_quotes_rejected.tsv'  # (link, pmid, reason, by): a reviewer's rejections
SEEDS = 12  # seed papers per statement: two extraction calls of six papers
# CL relation of a marker -> how the statement reads it
MARKER_RELS = {'RO:0002104': '{}', 'RO:0002292': '{}', 'RO:0015015': 'high amounts of {} on the cell surface',
               'RO:0015016': 'low amounts of {} on the cell surface'}
FUNCTION_RELS = ('RO:0002215', 'RO:0000056')
QUOTE_COLUMNS = ['cell', 'label', 'statement', 'rel', 'object', 'object_label', 'pmid', 'year', 'species', 'quote',
                 'haiku_reason', 'opus_reason']


def synonyms(stanza, scope='EXACT'):
    return [m[1] for tag, val in stanza.get('lines', []) if tag == 'synonym'
            and (m := re.fullmatch(r'"((?:[^"\\]|\\.)*)" (\w+).*', val)) and m[2] == scope]


def label(curie, terms):
    """The object's label, with its CD name when it has one and the label lacks it ("integrin alpha-M (CD11b)")."""
    name = terms[curie]['name']
    cd = next((s for s in synonyms(terms[curie]) if re.fullmatch(r'CD\d+[a-z]?', s)), None)
    return f'{name} ({cd})' if cd and cd not in name else name


def definition(stanza):
    for tag, val in stanza.get('lines', []):
        if tag == 'def':
            return re.match(r'"((?:[^"\\]|\\.)*)"', val)[1].replace('\\"', '"')
    return ''


def comment_pmids(stanza):
    return [int(p) for tag, val in stanza.get('lines', []) if tag == 'comment' for p in re.findall(r'PMID:(\d+)', val)]


def todo(built):
    """The cells with lineage, a marker and a function but no paper on their lineage, and what each lacks:
    {cell: {'is_a', 'marker'?, 'function'?}}, in the G2 list's order. As `import_cl.main` counts them."""
    (terms, cells, facts, entities, left_out, papers, gofn, go_left, camfn, by_ref, pmid_of, mousefn, mouse_left,
     deffn, srchfn, ldfn, ld_left, hub) = built
    import import_gocam
    cam_paper = {c for c, d in camfn.items() if any(import_gocam.pmid(r) in import_gocam.KNOWN for ev in d.values()
                                                    for _, r, _ in ev)}
    fn_paper = gofn.keys() | mousefn.keys() | deffn.keys() | srchfn.keys() | ldfn.keys() | cam_paper
    out = {}
    for c in cells:
        f = facts[c]
        has_fn = f['functions'] or c in gofn or c in camfn or c in mousefn or c in deffn or c in srchfn or c in ldfn
        if papers[c] or not (f['lineage'] and (f['markers'] or c in hub) and has_fn): continue
        need = ['is_a'] + ['marker'] * (c not in hub) + ['function'] * (c not in fn_paper)
        out[c] = need
    return out


def seeds(c, what, built, children):
    """Papers already in the repository that may state the cell's `what`, best first, at most SEEDS."""
    (terms, cells, facts, entities, left_out, papers, gofn, go_left, camfn, by_ref, pmid_of, mousefn, mouse_left,
     deffn, srchfn, ldfn, ld_left, hub) = built
    parents = [o for r, o, *_ in facts[c]['lineage'] if r == 'is_a']
    kin = [p for k in (parents if what == 'is_a' else []) + children.get(c, [])
           for p in ic.def_refs(terms[k]) if isinstance(p, int)]
    hubp = [p for _, (_, ev) in sorted(hub.get(c, {}).items()) for p, *_ in ev]  # hub: {gene: (symbol, evidence)}
    fn = collections.Counter(p for d in (gofn, mousefn) for ev in d.get(c, {}).values() for p, *_ in ev)
    fn.update(p for ev in ldfn.get(c, {}).values() for p, *_ in ev)
    gop = [p for p, _ in sorted(fn.items(), key=lambda x: (-x[1], x[0]))]  # papers annotating most functions first
    order = kin + comment_pmids(terms[c]) + hubp + gop if what != 'marker' else hubp + kin + comment_pmids(terms[c]) + gop
    return [str(p) for p in list(dict.fromkeys(order))[:SEEDS]]


def statements(built):
    """The links file's statements: one per cell and missing piece, with its objects and seed papers."""
    terms, cells, facts = built[0], built[1], built[2]
    children = collections.defaultdict(list)
    for k, st in terms.items():
        for tag, val in st.get('lines', []):
            if tag == 'is_a' and k.startswith('CL:'): children[val.split()[0]].append(k)
    links = []
    for c, need in todo(built).items():
        syn = synonyms(terms[c])
        meaning = definition(terms[c]) + (f' Also called: {"; ".join(syn)}.' if syn else '')
        for what in need:
            if what == 'is_a':
                objs = {label(o, terms): (r, o) for r, o, *_ in facts[c]['lineage'] if r == 'is_a'}
            elif what == 'marker':
                objs = {MARKER_RELS[r].format(label(o, terms)): (r, o) for r, o, how, h, neg in facts[c]['markers']
                        if r in MARKER_RELS and not neg}
            else:
                objs = {label(o, terms): (r, o) for r, o, *_ in facts[c]['functions'] if r in FUNCTION_RELS}
            if not objs: sys.exit(f'{c}: no CL object for its {what} statement')
            links.append({'id': f'{c.replace(":", "_")}-{what.replace("_", "")}', 'kind': 'cell', 'agent': terms[c]['name'],
                          'effect': what, 'targets': list(objs), 'need': 1, 'meaning': meaning,
                          'seed_pmids': seeds(c, what, built, children), 'cell': c,
                          'objects': {t: {'rel': r, 'curie': o} for t, (r, o) in objs.items()}})
    return links


def cmd_links(check):
    built = ic.build(ic.fetch(check=check), check)
    links = statements(built)
    text = json.dumps({'context': 'immune cell types (Cell Ontology)', 'links': links}, indent=1, ensure_ascii=False) + '\n'
    if check:
        if not LINKS.exists() or LINKS.read_text(encoding='utf-8') != text: sys.exit(f'stale: {LINKS}; rerun `links`')
    else:
        LINKS.write_text(text, encoding='utf-8')
    by = collections.Counter(k['effect'] for k in links)
    print(f'{len({k["cell"] for k in links})} cells, {len(links)} statements ({", ".join(f"{k} {v}" for k, v in sorted(by.items()))}), '
          f'{sum(len(k["seed_pmids"]) for k in links)} seed papers')


def read_tsv(path):
    with open(path, newline='', encoding='utf-8') as f:
        return list(csv.DictReader(f, delimiter='\t'))


def cmd_sound():
    """Haiku's sound quotes, as the `--quotes` file of the Opus recheck."""
    rows = [r for r in read_tsv(MARKS) if r['sound'] == 'yes']
    with open(SOUND, 'w', newline='', encoding='utf-8') as f:
        w = csv.DictWriter(f, fieldnames=['id', 'link', 'pmid', 'quote', 'stance'], delimiter='\t', lineterminator='\n')
        w.writeheader()
        w.writerows({'id': r['id'], 'link': r['link'], 'pmid': r['pmid'], 'quote': r['quote'],
                     'stance': r['proposed_stance']} for r in rows)
    print(f'{len(rows)} sound quotes of {len(read_tsv(MARKS))} written to {SOUND.relative_to(ROOT)}')


def confirmed(links, haiku, opus, rejected=()):
    """Rows of QUOTES: quotes both Haiku and Opus marked sound and supporting, for the object Opus names, less the
    (link, pmid) pairs in `rejected`."""
    by_id, rejected = {k['id']: k for k in links}, set(rejected)
    hk = {(r['link'], r['pmid'], r['quote']): r for r in haiku if r['sound'] == 'yes' and r['mark'] == 'supports'}
    out = []
    for r in opus:
        h = hk.get((r['link'], r['pmid'], r['quote']))
        if not (h and r['sound'] == 'yes' and r['mark'] == 'supports' and r['object'] != 'none'): continue
        if (r['link'], r['pmid']) in rejected: continue
        k = by_id[r['link']]
        o = k['objects'][r['object']]
        out.append({'cell': k['cell'], 'label': k['agent'], 'statement': k['effect'], 'rel': o['rel'], 'object': o['curie'],
                    'object_label': r['object'], 'pmid': r['pmid'], 'year': r['year'], 'species': r['species'],
                    'quote': r['quote'], 'haiku_reason': h['reason'], 'opus_reason': r['reason']})
    order = {k['id']: i for i, k in enumerate(links)}
    out.sort(key=lambda x: (order[f'{x["cell"].replace(":", "_")}-{x["statement"].replace("_", "")}'], x['object'], int(x['pmid'])))
    return out


def cmd_pin():
    links = json.loads(LINKS.read_text(encoding='utf-8'))['links']
    rejected = {(r['link'], r['pmid']) for r in read_tsv(REJECTED)} if REJECTED.exists() else set()
    rows = confirmed(links, read_tsv(MARKS), read_tsv(OPUS), rejected)
    with open(QUOTES, 'w', newline='', encoding='utf-8') as f:
        f.write('# G2.16b quotes Haiku and Opus both marked sound (scripts/immunology/cell_quotes.py pin); '
                'species is that of the cells the quote is about\n')
        w = csv.DictWriter(f, fieldnames=QUOTE_COLUMNS, delimiter='\t', lineterminator='\n')
        w.writeheader()
        w.writerows(rows)
    got = collections.Counter((r['cell'], r['statement']) for r in rows)
    print(f'{len(rejected)} rejected in review; {len(rows)} confirmed quotes on {len(got)} of {len(links)} statements, {len({c for c, _ in got})} cells; '
          'by species: ' + ', '.join(f'{k} {v}' for k, v in collections.Counter(r['species'] for r in rows).most_common()))


def main():
    ap = argparse.ArgumentParser(description=__doc__.split('\n')[0])
    ap.add_argument('cmd', choices=['links', 'sound', 'pin'])
    ap.add_argument('--check', action='store_true', help='links: fail if the committed links file is stale (offline)')
    a = ap.parse_args()
    {'links': lambda: cmd_links(a.check), 'sound': cmd_sound, 'pin': cmd_pin}[a.cmd]()


if __name__ == '__main__':
    main()
