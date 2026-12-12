"""Fallback for task G2.9c: a cheap model picks the disease of each IUIS row that neither OMIM nor Orphanet matches
(`match` ambiguous or conflict in data/immunology/iei_stated.tsv), from the gene's own OMIM diseases and Orphanet
disorders, or picks none. Rows with reviewed UniProt matches are already resolved by import_iei.py.
Rule 4 came first (import_iei.py matches through HPO's OMIM links, then Orphanet); rule 5:
run a sample, check it against a reference, and only then the rest.

The picks go to data/immunology/iei_model_picks.tsv, which import_iei.py reads: a pick must still be among the row's
candidates, else import_iei.py stops. The model runs through the `claude` CLI (`claude -p`), as scripts/coverage/judge.py.

Usage:
  uv run python scripts/immunology/pick_iei.py run --model haiku [--sample 20 --seed 1]
  uv run python scripts/immunology/pick_iei.py agree data/immunology/iei_pick_reference.tsv
"""
import argparse, collections, csv, json, pathlib, random, subprocess, sys
from concurrent.futures import ThreadPoolExecutor

sys.path.insert(0, str(pathlib.Path(__file__).parent))
import import_iei as ie  # noqa: E402

SYSTEM = '''You match one row of the IUIS 2024 classification of inborn errors of immunity to the disease records of
its gene. You get the IUIS row (gene, disease name, inheritance, IUIS table), the other IUIS rows of the same gene,
and candidates: the gene's OMIM diseases and Orphanet disorders, each with id, name and inheritance.
Pick the candidate ids that name the same disease as the IUIS row. An OMIM id and an Orphanet id may name the same
disease: give both. A broader Orphanet disorder that contains the row's disease counts. Pick none when no candidate is
that disease, when the candidate's mechanism or inheritance is a different disease of the same gene (a gain of
function against a loss of function, say), or when the row could be several candidates equally. Do not guess.'''
SCHEMA = {'type': 'object', 'additionalProperties': False, 'required': ['pick', 'reason'],
          'properties': {'pick': {'type': 'array', 'items': {'type': 'string'}}, 'reason': {'type': 'string'}}}
FIELDS = ['id', 'pick', 'model', 'reason', 'cost_usd']


def todo():
    """The rows to pick for, each with its prompt and candidate ids, in list order."""
    rows, _, src = ie.disease_rows(ie.sources(check=True), picks={}, check=True)
    by_gene = collections.defaultdict(list)
    for _, r in rows: by_gene[r['symbol']].append(r)
    out = []
    for _, r in rows:
        if r['match'] not in ('ambiguous', 'conflict'): continue
        cands = ie.candidates(r, src)
        siblings = [f'- {x["disease"]} ({x["inheritance"]}; {x["category"]}, {x["subcategory"]})'
                    for x in by_gene[r['symbol']] if x is not r]
        prompt = (f'IUIS row: gene {r["symbol"]}; disease "{r["disease"]}"; defect "{r["defect"]}"; inheritance '
                  f'{r["inheritance"]}; {r["category"]}, {r["subcategory"]}.\n'
                  'Other IUIS rows of this gene:\n' + ('\n'.join(siblings) or '- none') + '\n'
                  'Candidates:\n' + '\n'.join(f'- {c}: {n} (inheritance: {i or "not given"})' for c, n, i in cands))
        out.append((r['id'], prompt, {c for c, _, _ in cands}))
    return out


def call(model, prompt, allowed):
    cmd = ['claude', '-p', prompt, '--model', model, '--system-prompt', SYSTEM, '--tools', '', '--setting-sources', '',
           '--no-session-persistence', '--output-format', 'json', '--json-schema', json.dumps(SCHEMA)]
    proc = subprocess.run(cmd, capture_output=True, text=True, timeout=600, cwd=ie.DATA)
    if proc.returncode: raise RuntimeError(f'claude exited {proc.returncode}: {proc.stderr[-500:]}')
    out = json.loads(proc.stdout)
    so = out.get('structured_output') or json.loads(out['result'])
    if not set(so['pick']) <= allowed: raise RuntimeError(f'pick outside the candidates: {so}')
    resolved = ','.join(sorted(out.get('modelUsage', {}))) or model
    return sorted(so['pick']), ' '.join(so['reason'].split()), resolved, float(out.get('total_cost_usd', 0))


def run(a):
    rows = todo()
    if a.sample: rows = sorted(random.Random(a.seed).sample(rows, a.sample))
    have = {r['id']: r for r in ie.tsv(ie.PICKS)} if ie.PICKS.exists() else {}
    rows = [r for r in rows if r[0] not in have]
    with ThreadPoolExecutor(4) as ex:
        for (rid, _, _), (pick, reason, model, cost) in zip(rows, ex.map(lambda r: call(a.model, r[1], r[2]), rows)):
            have[rid] = {'id': rid, 'pick': '|'.join(pick), 'model': model, 'reason': reason, 'cost_usd': f'{cost:.4f}'}
            print(f'{rid[:50]:50} {"|".join(pick) or "none"}')
    order = [r['id'] for r in ie.tsv(ie.DATA / 'iei.tsv')]
    with open(ie.PICKS, 'w', newline='', encoding='utf-8') as f:
        f.write('# G2.9c model picks (scripts/immunology/pick_iei.py), read by import_iei.py\n')
        w = csv.DictWriter(f, FIELDS, delimiter='\t', lineterminator='\n')
        w.writeheader()
        w.writerows(sorted(have.values(), key=lambda r: order.index(r['id'])))
    print(f'{len(rows)} rows picked, cost {sum(float(have[r[0]]["cost_usd"]) for r in rows):.4f} USD')


def agree(a):
    """Agreement of the model's picks with a reference file of the same shape (id, pick)."""
    ref = {r['id']: set(filter(None, r['pick'].split('|'))) for r in ie.tsv(a.reference)}
    got = {r['id']: set(filter(None, r['pick'].split('|'))) for r in ie.tsv(ie.PICKS)}
    both = [i for i in ref if i in got]
    same = [i for i in both if ref[i] == got[i]]
    for i in both:
        if ref[i] != got[i]: print(f'differs: {i}: reference {sorted(ref[i]) or "none"}, model {sorted(got[i]) or "none"}')
    print(f'agreement: {len(same)} of {len(both)}')


def main():
    ap = argparse.ArgumentParser(description=__doc__.split('\n')[0])
    sub = ap.add_subparsers(dest='cmd', required=True)
    r = sub.add_parser('run'); r.add_argument('--model', default='haiku')
    r.add_argument('--sample', type=int); r.add_argument('--seed', type=int, default=1)
    g = sub.add_parser('agree'); g.add_argument('reference', type=pathlib.Path)
    a = ap.parse_args()
    run(a) if a.cmd == 'run' else agree(a)


if __name__ == '__main__':
    main()
