"""Task G2.17d: a paper beyond the cited ones for each function a cell's CL definition states but its cited abstracts do not.

G2.17b (def_functions.py) read each CL definition, pinned the function it states (phrase and GO process, in
cell_def_functions.tsv) and checked it against the abstracts the definition cites. For 11 cells no cited abstract
passed (`not_supported` or `rejected_on_recheck`). Here each is one link, `cell capable_of process`, searched in Europe
PMC with the G3.5 search and checker (scripts/evidence/link_evidence.py), with no seed papers: the cited ones were read.

  links   one link per cell from the pinned phrase and GO process, for link_evidence.py: "the cell raises the
          process", with the meaning that cells of this type carry it out. The cell's exact CL synonyms are named, less those that
          name a broader cell (C22).
  sound   the quotes the first checker (Haiku) marked sound and supporting, the input of the Opus recheck.
  pin     the rechecked quotes (Opus, `link_evidence.py check --checker-model opus`) into cell_function_papers.tsv.
          A quote counts (`accepted`) only when both mark it sound and supporting and its species is human or mouse
          (human only for CL's ", human" cells).
          The species of the cells each rechecked quote reports on is pinned by hand in cell_function_species.tsv
          (read from the quote and the paper's abstract; the checker does not name it). import_cl.py reads only
          cell_function_papers.tsv, so its `--check` stays offline.

Usage (the pending route of C13b; see TODO.md, top of Ready):
  uv run python scripts/immunology/function_papers.py links
  uv run python scripts/evidence/link_evidence.py run --links data/immunology/cell_function_links.json \\
      --out data/immunology/function_papers/haiku --searcher-model haiku --checker-model haiku --link-workers 5 \\
      --pending PENDING.json        # split, answer, fill, rerun until 0 wait
  uv run python scripts/immunology/function_papers.py sound
  uv run python scripts/evidence/link_evidence.py check --links data/immunology/cell_function_links.json \\
      --quotes data/immunology/function_papers/haiku-sound.tsv --out data/immunology/function_papers/opus \\
      --checker-model opus --pending PENDING.json
  uv run python scripts/immunology/function_papers.py pin

`pin` names rows judged under an older wording of their link (C21-e-fa-d); `recheck --ids LINK` checks those of the
accepted quotes again, each vote with its own checker, in place (scripts/immunology/two_vote.py); then run `pin` again.
"""
import argparse, csv, json, pathlib, re, sys

ROOT = pathlib.Path(__file__).parents[2]
sys.path.insert(0, str(pathlib.Path(__file__).parent))
sys.path.insert(0, str(ROOT / 'scripts' / 'evidence'))
sys.path.insert(0, str(ROOT))
import import_cl as ic  # noqa: E402
import link_evidence as le  # noqa: E402
import two_vote  # noqa: E402

DATA = ROOT / 'data' / 'immunology'
DEF_FNS = DATA / 'cell_def_functions.tsv'
LINKS = DATA / 'cell_function_links.json'
RUN = DATA / 'function_papers'
HAIKU, OPUS = RUN / 'haiku' / 'marks.tsv', RUN / 'opus' / 'marks.tsv'
SOUND = RUN / 'haiku-sound.tsv'
SPECIES = DATA / 'cell_function_species.tsv'
OUT = DATA / 'cell_function_papers.tsv'
TODO = ('not_supported', 'rejected_on_recheck')  # G2.17b's verdicts for a stated function no cited abstract showed
TAXA = ('human', 'mouse')  # as def_functions.TAXA: the species a statement can be made in
FIELDS = ['id', 'label', 'phrase', 'go_id', 'go_label', 'link', 'pmid', 'year', 'title', 'study_type', 'taxon', 'quote',
          'found_in', 'verdict', 'first_check', 'recheck', 'species_note']
VERDICTS = ('accepted', 'rejected_on_recheck', 'other_species')
# G2.17i: names papers use that CL lacks. Vento-Tormo 2018 (PMID 30429548, cited by both definitions) calls the
# decidual cells dNK1 and dNK2; CL has "decidual natural killer cell 1" only as a NARROW synonym and no "dNK1", so a
# quote naming dNK1 failed on the name alone (G2.17d). Decidual cells are these cells in the pregnant uterus.
DECIDUAL = {'CL:4052051': ('dNK1', 'decidual NK 1'), 'CL:4052052': ('dNK2', 'decidual NK 2')}


def tsv(path):
    with open(path, newline='', encoding='utf-8') as f:
        return list(csv.DictReader((l for l in f if not l.startswith('#')), delimiter='\t'))


def todo():
    """G2.17b's rows whose stated function no cited abstract showed, in file order."""
    return [r for r in tsv(DEF_FNS) if r['verdict'] in TODO]


def link_id(cell):
    return cell.replace(':', '_')


def unquote(s):
    return re.match(r'"((?:[^"\\]|\\.)*)"', s)[1].replace('\\"', '"')


def taxa(label):
    """The species whose cells can carry a cell's function: CL's ", human" terms are human cells only."""
    return ('human',) if label.endswith(', human') else TAXA


def species(label):
    return 'in human cells only, as the cell type is defined for human' if taxa(label) == ('human',) else \
        'in any species (human or mouse cells both count)'


def links(a):
    terms = ic.stanzas(ic.fetch(check=True))
    out = []
    for r in todo():
        t = terms[r['id']]
        if t['name'] != r['label']: sys.exit(f'{r["id"]}: CL names it {t["name"]!r}, not {r["label"]!r}')
        defn = unquote(next(v for tag, v in t['lines'] if tag == 'def'))
        syn = ic.cell_synonyms(r['id'], terms)  # C22: not one that names a broader cell
        also = f' (exact synonyms: {"; ".join(syn)})' if syn else ''
        dec = DECIDUAL.get(r['id'])
        if dec: also += f' (in the decidua of pregnancy: {dec[0]}, {dec[1]}, as Vento-Tormo et al. 2018 names them)'
        named = (f'; a quote about {dec[0]} cells names this cell type, as {dec[0]} are these cells in the decidua,'
                 if dec else '')
        out.append({
            'id': link_id(r['id']), 'cell': r['id'], 'go_id': r['go_id'],
            'agent': f'{r["label"]}{also}', 'effect': 'raises', 'target': r['go_label'],
            'context': f'immune cell function; the Cell Ontology ({r["id"]}) defines {r["label"]} as: "{defn}"',
            'meaning': (f'Cells of this type carry out {r["go_label"]} ({r["go_id"]}); the definition says '
                        f'"{r["phrase"]}". The link is a function of a cell type: the quote must name this cell type '
                        f'(its name, an exact synonym, or a description that picks out the same cells as the definition '
                        f'does){named} and say that these cells do, perform, mediate or are capable of the process or a more '
                        f'specific form of it, as a finding of the paper or a statement it attributes to cited work; '
                        f'{species(r["label"])}. Not the link: a broader cell population that '
                        f'only includes these cells, a neighbouring cell type, a different process, the process only '
                        f'proposed or speculated, or only a marker, location or development of the cells.')})
    LINKS.write_text(json.dumps({
        '_about': 'G2.17d: one link per cell whose CL definition states a function that no abstract the definition '
                  'cites showed (G2.17b, cell_def_functions.tsv); scripts/immunology/function_papers.py.',
        'links': out}, indent=1, ensure_ascii=False) + '\n', encoding='utf-8')
    print(f'{len(out)} links written to {LINKS.relative_to(ROOT)}')


def sound(a):
    """Haiku's sound supporting quotes, the input of the Opus recheck."""
    got = [r for r in tsv(HAIKU) if r['sound'] == 'yes' and r['mark'] == 'supports']
    le.write_marks(SOUND, got)
    print(f'{len(got)} sound quotes on {len({r["link"] for r in got})} links, written to {SOUND.relative_to(ROOT)}')


def key(r):
    return r['link'], r['pmid'], le.norm(r['quote'])


def stale_votes():
    """(folder, its stale rows (row, why), the (link, pmid, quote) of the quotes the pinned file accepts), both votes."""
    parsed = {k.id: k for k in le.parse_links(json.loads(LINKS.read_text(encoding='utf-8')))}
    counted = {(r['link'], r['pmid'], r['quote']) for r in tsv(OUT) if r['verdict'] == 'accepted'} if OUT.exists() else set()
    return [(p.parent, two_vote.stale(tsv(p), parsed), counted) for p in (HAIKU, OPUS)]


def recheck(a):
    for f, found, counted in stale_votes():
        for link in [x for x in a.ids.split(',') if x]:
            keys = {(r['pmid'], r['quote']) for r, _ in found if (r['link'], r['pmid'], r['quote']) in counted and r['link'] == link}
            if not keys: print(f'{f.name} {link}: no stale accepted rows'); continue
            before, after = two_vote.recheck(f, LINKS, link, f.name, keys)
            for b, x in zip(before, after):
                print(f'{f.name}\t{link}\t{b["pmid"]}\t{b["mark"]}/{b["sound"]} -> {x["mark"]}/{x["sound"]}'
                      f'\t${float(x["checker_cost_usd"] or 0):.4f}')


def pin(a):
    n = 0
    for f, found, counted in stale_votes():  # named, as `link_evidence.py review` names them
        two_vote.name(f.relative_to(ROOT), found, counted)
        n += len(found)
    if n: print(f'{n} rows judged under an older wording of their link (`recheck --ids LINK`)', file=sys.stderr)
    ls = {k['id']: k for k in json.loads(LINKS.read_text(encoding='utf-8'))['links']}
    rows = {link_id(r['id']): r for r in todo()}
    first = {key(r): r for r in tsv(SOUND)}
    opus = tsv(OPUS)
    sp = {(r['link'], r['pmid']): r for r in tsv(SPECIES)} if SPECIES.exists() else {}
    out = []
    for r in opus:
        k = first.get(key(r))
        if k is None: sys.exit(f'{r["link"]} {r["pmid"]}: rechecked quote not in {SOUND.name}')
        if not r['mark']: sys.exit(f'{r["link"]} {r["pmid"]}: no recheck yet (rerun the Opus check until 0 wait)')
        ok = r['sound'] == 'yes' and r['mark'] == 'supports'
        s = sp.get((r['link'], r['pmid']))
        if ok and s is None: sys.exit(f'{r["link"]} {r["pmid"]}: accepted by Opus, but no species in {SPECIES.name}')
        taxon = s['taxon'] if s else ''
        c = rows[r['link']]
        verdict = 'rejected_on_recheck' if not ok else 'accepted' if taxon in taxa(c['label']) else 'other_species'
        out.append({'id': c['id'], 'label': c['label'], 'phrase': c['phrase'], 'go_id': c['go_id'],
                    'go_label': c['go_label'], 'link': r['link'], 'pmid': r['pmid'], 'year': r['year'],
                    'title': r['title'], 'study_type': r['study_type'], 'taxon': taxon, 'quote': r['quote'],
                    'found_in': r['found_in'], 'verdict': verdict,
                    'first_check': f'{k["checker_model"]}: {k["mark"]}, sound. {k["reason"]}',
                    'recheck': f'{r["checker_model"]}: {r["mark"]}, {"sound" if r["sound"] == "yes" else "not sound"}. {r["reason"]}',
                    'species_note': s['note'] if s else ''})
    missing = set(first) - {key(r) for r in opus}
    if missing: sys.exit(f'{len(missing)} sound quotes have no recheck row: {sorted(missing)[:3]}')
    extra = set(sp) - {(r['link'], r['pmid']) for r in opus}
    if extra: sys.exit(f'{SPECIES.name} names quotes that were not rechecked: {sorted(extra)}')
    out.sort(key=lambda r: (r['id'], int(r['pmid'])))
    with open(OUT, 'w', newline='', encoding='utf-8') as f:
        f.write('# G2.17d: quotes for the function a cell\'s CL definition states, found by a Europe PMC search, marked '
                'sound by Haiku, rechecked by Opus, species pinned in cell_function_species.tsv '
                '(scripts/immunology/function_papers.py); read by import_cl.py\n')
        w = csv.DictWriter(f, FIELDS, delimiter='\t', lineterminator='\n')
        w.writeheader(); w.writerows(out)
    acc = [r for r in out if r['verdict'] == 'accepted']
    print(f'{len(out)} quotes rechecked: {len(acc)} accepted; links with an accepted quote: '
          f'{len({r["link"] for r in acc})} of {len(ls)}')


def main():
    ap = argparse.ArgumentParser(description=__doc__.split('\n')[0])
    sub = ap.add_subparsers(dest='cmd', required=True)
    for name in ('links', 'sound', 'pin'): sub.add_parser(name)
    sub.add_parser('recheck').add_argument('--ids', required=True, help='comma-separated link ids, one at a time')
    a = ap.parse_args()
    {'links': links, 'sound': sound, 'pin': pin, 'recheck': recheck}[a.cmd](a)


if __name__ == '__main__':
    main()
