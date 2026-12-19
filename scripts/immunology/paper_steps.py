"""G2.13d: pin the steps from papers for the inborn errors no database gives a step.

Joins the links (`data/evidence/iei_step_links.json`: gene product, GO process) to the G3.5 checker's marks: Haiku's
(`data/evidence/iei-steps/marks.tsv`, from `link_evidence.py run`) and Opus's recheck of the quotes Haiku marked
sound (`data/evidence/iei-steps-opus/marks.tsv`, from `link_evidence.py check --checker-model opus`). A quote counts
when both marked it sound and supporting. Writes `data/immunology/iei_paper_steps.tsv`, which `import_iei.py` reads.

    uv run python scripts/immunology/paper_steps.py
"""
import csv, json, pathlib, sys

ROOT = pathlib.Path(__file__).resolve().parents[2]
sys.path.insert(0, str(pathlib.Path(__file__).parent))
import two_vote  # noqa: E402
LINKS = ROOT / 'data' / 'evidence' / 'iei_step_links.json'
HAIKU = ROOT / 'data' / 'evidence' / 'iei-steps' / 'marks.tsv'
OPUS = ROOT / 'data' / 'evidence' / 'iei-steps-opus' / 'marks.tsv'
OUT = ROOT / 'data' / 'immunology' / 'iei_paper_steps.tsv'
COLUMNS = ['link', 'symbol', 'product', 'go', 'target', 'pmid', 'year', 'study_type', 'quote', 'haiku_sound',
           'opus_sound', 'opus_reason']


def marks(path):
    with open(path, newline='', encoding='utf-8') as f:
        return list(csv.DictReader(f, delimiter='\t'))


def sound(m): return m['sound'] == 'yes' and m['mark'] == 'supports'


def main():
    links = {d['id']: d for d in json.loads(LINKS.read_text(encoding='utf-8'))['links']}
    parsed = {k.id: k for k in two_vote.le.parse_links(json.loads(LINKS.read_text(encoding='utf-8')))}
    for p in (HAIKU, OPUS):  # a verdict under an older wording of its link is named, as `review` names it (C21-e-fa-d)
        two_vote.name(p.parent.relative_to(ROOT), two_vote.stale(marks(p), parsed))
    haiku = {(m['link'], m['pmid'], m['quote']): m for m in marks(HAIKU) if sound(m)}
    opus = {(m['link'], m['pmid'], m['quote']): m for m in marks(OPUS)}
    missing = set(haiku) - set(opus)
    if missing: sys.exit(f'{len(missing)} quotes Haiku marked sound have no Opus recheck, e.g. {sorted(missing)[0]}')
    rows = []
    for key in sorted(haiku):
        h, o = haiku[key], opus[key]
        if not sound(o): continue
        d = links[key[0]]
        rows.append([d['id'], d['symbol'], d['product'], d['go'], d['target'], h['pmid'], h['year'],
                     o['study_type'], h['quote'], 'yes', 'yes', ' '.join(o['reason'].split())])
    with open(OUT, 'w', newline='', encoding='utf-8') as f:
        w = csv.writer(f, delimiter='\t', lineterminator='\n')
        w.writerow(COLUMNS)
        w.writerows(rows)
    print(f'{len(haiku)} quotes Haiku marked sound, {len(rows)} Opus confirmed; '
          f'{len({r[0] for r in rows})} of {len(links)} links have one')


if __name__ == '__main__':
    main()
