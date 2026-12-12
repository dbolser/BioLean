"""Task G2.17b: functions of immune cells from the text of their own Cell Ontology definitions.

177 of the 576 G2 cells have a definition paper and a marker but no function, and no database states one (G2.17 ran
rule 4). Their CL text definitions sometimes say what the cell does ("secretes antibody", "kills infected cells").
For each such cell:

  1. extract  A model reads the definition alone and gives the one biological process the definition says the cell
              performs, as the definition's own words and a GO biological process name, or none. Development,
              location, markers, origin and differentiation are not functions.
  2. ground   The GO name must be the exact name or an exact synonym of a live GO biological process (go-basic of the
              pinned release). Otherwise the model picks from the 15 GO processes sharing most words with its answer,
              or none.
  3. check    For each paper the definition cites, the model reads its title and abstract (Europe PMC) and says
              whether the paper reports that this cell type does the process, with a quote. The quote must be in
              the abstract word for word (`link_evidence.find_quote`).
  4. recheck  A stronger model (`--recheck`, Opus) rechecks every found quote, strictly: this very cell type, this
              process. G3.6's design: a cheap first checker, a strong second one on what it marks sound. The full run
              showed why: Haiku passed 3 quotes about a broader population or a nearby process. It also names the
              species the evidence is in (human, mouse or other).

A cell is `accepted` when the phrase is in its definition, a GO process is grounded, and at least one cited abstract
supports it with a found quote that the rechecker passes, in human or mouse cells (`taxon`).
import_cl.py turns accepted rows into `cell capable_of process` with that paper as evidence. The answers are pinned
in data/immunology/cell_def_functions.tsv (one row per cell and process; the paper, quote and costs); import_cl.py reads
only that file, so its `--check` stays offline.

Rule 5: run a sample first (`run --sample 20`), mark it by hand in data/immunology/cell_def_functions_reference.tsv,
then `agree`; only then run all.

Usage:
  uv run python scripts/immunology/def_functions.py run --model haiku [--sample 20 --seed 1]
  uv run python scripts/immunology/def_functions.py agree
"""
import argparse, collections, csv, hashlib, json, pathlib, random, re, subprocess, sys, time, urllib.parse
from concurrent.futures import ThreadPoolExecutor

ROOT = pathlib.Path(__file__).parents[2]
sys.path.insert(0, str(pathlib.Path(__file__).parent))
sys.path.insert(0, str(ROOT / 'scripts' / 'evidence'))
import build_lists as bl  # noqa: E402
import import_cl as ic  # noqa: E402
from link_evidence import find_quote, norm, plain  # noqa: E402

OUT = ROOT / 'data' / 'immunology' / 'cell_def_functions.tsv'
REF = ROOT / 'data' / 'immunology' / 'cell_def_functions_reference.tsv'
CACHE = bl.CACHE / 'def_functions'
PROMPT_VERSION = 'g2.17b-v1'
FIELDS = ['id', 'label', 'verdict', 'phrase', 'go_id', 'go_label', 'grounded_by', 'pmid', 'taxon', 'quote', 'reason',
          'model', 'cost_usd']
VERDICTS = ('accepted', 'no_function', 'phrase_not_in_definition', 'not_grounded', 'not_supported', 'no_abstract',
            'rejected_on_recheck')
TAXA = ('human', 'mouse')  # the species a statement can be made in (import_cl.py states mouse ones in a mouse context)

EXTRACT = '''You read the text definition of one cell type from the Cell Ontology. Say whether the definition itself
states a biological process that cells of this type carry out: an activity of the cell such as secreting a substance,
killing target cells, presenting antigen, phagocytosis, suppressing other cells, producing a cytokine, migrating.
These are NOT functions: the cell's markers or phenotype, where it lives or circulates, what it develops from or into,
its differentiation or maturation, its morphology, having been activated or exposed to antigen, or what it "lacks" or
"has not undergone". A function implied only by the cell's name, or known to you but not written in the definition,
does not count. If there is one, give the definition's own words for it (verbatim, a short span) and the name of the
Gene Ontology biological process that best states it, as GO names it (e.g. "antigen processing and presentation",
"immunoglobulin production", "cell killing", "phagocytosis"). If the definition states several, give the most
specific one that is central to the cell type. If none, set has_function false and leave the other fields empty.'''
EXTRACT_SCHEMA = {'type': 'object', 'additionalProperties': False, 'required': ['has_function', 'phrase', 'go_name'],
                  'properties': {'has_function': {'type': 'boolean'}, 'phrase': {'type': 'string'},
                                 'go_name': {'type': 'string'}}}

PICK = '''You map a phrase from a cell type's definition to one Gene Ontology biological process. You get the phrase
and numbered candidate GO processes (id, name, definition). Pick the candidate that states what the phrase says the
cell does: the same process, or a broader one that still holds (never a narrower one that adds something the phrase
does not say). Give its id, or "none" if no candidate fits.'''
PICK_SCHEMA = {'type': 'object', 'additionalProperties': False, 'required': ['go_id'],
               'properties': {'go_id': {'type': 'string'}}}

CHECK = '''You check one claim against one paper's title and abstract. The claim is "cells of type <cell> are capable
of <process>": some cell of that type carries out the process. Say supports true only if the abstract itself reports
or states that this cell type (or the same cells under another name the abstract makes clear) does this process.
Mentioning the cell, or the process in another cell type, is not enough. If it supports, copy one sentence or clause
from the abstract, word for word, that shows it; otherwise leave quote empty. Give a one-line reason.'''
RECHECK = '''You are the second, strict checker of a quote offered as evidence for the claim "cells of type <cell> are capable
of <process>". You get the claim, the paper's title and abstract, and the quote, which is in the abstract word for word.
Say sound true only if the quote, read in its abstract, reports that this very cell type does the process: not a broader
population (dendritic cells in general for a mature conventional dendritic cell; uterine NK cells in general for one
numbered subset), not a related subset, not a precursor or descendant, and not a process merely near the claimed one
(reaching a tissue is not migration unless the abstract says the cells move there; capturing antigen is not presenting
it). A hedged statement ("may", "suggests") about the cell is sound only if the abstract reports evidence for it. Give
the species of the cells the abstract reports this evidence in: human, mouse, or other (another species, several, or
not clear). Give a one-line reason.'''
RECHECK_SCHEMA = {'type': 'object', 'additionalProperties': False, 'required': ['sound', 'species', 'reason'],
                  'properties': {'sound': {'type': 'boolean'}, 'species': {'enum': ['human', 'mouse', 'other']},
                                 'reason': {'type': 'string'}}}
CHECK_SCHEMA = {'type': 'object', 'additionalProperties': False, 'required': ['supports', 'quote', 'reason'],
                'properties': {'supports': {'type': 'boolean'}, 'quote': {'type': 'string'},
                               'reason': {'type': 'string'}}}


def todo():
    """The cells with a definition paper and a marker but no function, each as dict(id, label, def, pmids)."""
    path = ic.fetch(check=True)
    terms, cells, facts, _, _, papers, gofn, _, camfn, _, _, mousefn, _, _ = ic.build(path, check=True, deftext=False)
    out = []
    for c in cells:
        if papers[c] and facts[c]['markers'] and not facts[c]['functions'] and not {c} & (gofn.keys() | camfn.keys() | mousefn.keys()):
            d = next(v for t, v in terms[c]['lines'] if t == 'def')
            text = re.match(r'"((?:[^"\\]|\\.)*)"', d)[1].replace('\\"', '"')
            out.append({'id': c, 'label': terms[c]['name'], 'def': text, 'pmids': papers[c]})
    return out


def go_processes():
    """Live GO biological processes: id -> (name, definition); and lower-cased name or exact synonym -> ids."""
    terms, _, _, _ = bl.ontology(bl.fetch('go'))
    bp = {i: t for i, t in terms.items() if t['namespace'] == 'biological_process'}
    names = collections.defaultdict(set)
    for i, t in bp.items():
        names[t['name'].lower()].add(i)
        for s, scope in t['synonyms']:
            if scope == 'EXACT': names[s.lower()].add(i)
    return {i: (t['name'], t['definition']) for i, t in bp.items()}, names


def cache_path(kind, key):
    h = hashlib.sha256(json.dumps([PROMPT_VERSION, kind, key], sort_keys=True).encode()).hexdigest()[:20]
    return CACHE / kind / f'{h}.json'


def cached(kind, key, fn):
    """fn() once per (kind, key): the answer is kept under CACHE, so a rerun costs nothing."""
    p = cache_path(kind, key)
    if p.exists(): return json.loads(p.read_text())
    val = fn()
    p.parent.mkdir(parents=True, exist_ok=True)
    p.write_text(json.dumps(val))
    return val


def abstract(pmid):
    """(title, abstract) of a PubMed record from Europe PMC, cached."""
    def get():
        q = urllib.parse.urlencode({'query': f'EXT_ID:{pmid} AND SRC:MED', 'format': 'json', 'resultType': 'core'})
        hits = ic.get_json(f'{ic.EPMC}?{q}')['resultList']['result']
        time.sleep(0.2)
        r = next((h for h in hits if str(h.get('pmid')) == str(pmid)), {})
        return {'title': plain(r.get('title', '')), 'abstract': plain(r.get('abstractText', ''))}
    return cached('epmc', pmid, get)


class Pending(Exception):
    """A model call with no cached answer, in `--pending` mode."""


PENDING = None  # in `--pending` mode, the list uncached model calls are written to instead of run


def call(model, system, prompt, schema):
    """One `claude -p` call with a JSON schema: (answer, model used, cost in USD), cached. In `--pending` mode an
    uncached call is recorded (cache key, system, prompt, schema) and raises Pending; `fill` caches answers to them."""
    def go():
        if PENDING is not None:
            PENDING.append({'key': cache_path('model', [model, system, prompt]).stem, 'model': model, 'system': system,
                            'prompt': prompt, 'schema': schema})
            raise Pending
        cmd = ['claude', '-p', prompt, '--model', model, '--system-prompt', system, '--tools', '', '--setting-sources',
               '', '--no-session-persistence', '--output-format', 'json', '--json-schema', json.dumps(schema)]
        for attempt in range(3):
            proc = subprocess.run(cmd, capture_output=True, text=True, timeout=600, cwd=CACHE)
            if not proc.returncode: break
            if attempt == 2: raise RuntimeError(f'claude exited {proc.returncode}: {proc.stderr[-500:]}')
            time.sleep(10)
        out = json.loads(proc.stdout)
        so = out.get('structured_output') or json.loads(out['result'])
        return {'answer': so, 'model': ','.join(sorted(out.get('modelUsage', {}))) or model,
                'cost': float(out.get('total_cost_usd', 0))}
    r = cached('model', [model, system, prompt], go)
    return r['answer'], r['model'], r['cost']


WORD = re.compile(r'[a-z0-9]+')
STOP = frozenset('a an and the of in to by or for with on cell cells its their that this is are'.split())


def candidates(text, bp, k=15):
    """The k GO processes whose name shares most words with `text` (ties: shorter name first)."""
    w = set(WORD.findall(text.lower())) - STOP
    score = {i: len(w & set(WORD.findall(n.lower()))) for i, (n, _) in bp.items()}
    return sorted((i for i in score if score[i]), key=lambda i: (-score[i], len(bp[i][0]), i))[:k]


def one(cell, model, bp, names, recheck):
    """The row for one cell (see the module docstring)."""
    row = {'id': cell['id'], 'label': cell['label'], 'phrase': '', 'go_id': '', 'go_label': '', 'grounded_by': '',
           'pmid': '', 'taxon': '', 'quote': '', 'reason': '', 'model': '', 'cost_usd': 0.0}
    used = set()

    def ask(system, prompt, schema, by=model):
        a, m, c = call(by, system, prompt, schema)
        used.add(m); row['cost_usd'] += c
        return a

    def done(verdict):
        row.update(verdict=verdict, model=','.join(sorted(used)), cost_usd=f'{row["cost_usd"]:.4f}')
        return row

    ex = ask(EXTRACT, f'Cell type: {cell["label"]} ({cell["id"]})\nDefinition: {cell["def"]}', EXTRACT_SCHEMA)
    if not ex['has_function'] or not ex['go_name'].strip(): return done('no_function')
    row['phrase'] = ' '.join(ex['phrase'].split())
    if not norm(row['phrase']).strip() or norm(row['phrase']).lower() not in norm(cell['def']).lower():
        return done('phrase_not_in_definition')
    hit = names.get(ex['go_name'].strip().lower(), set())
    if len(hit) == 1:
        row['go_id'], row['grounded_by'] = next(iter(hit)), 'name'
    else:
        cands = candidates(f'{ex["go_name"]} {row["phrase"]}', bp)
        listing = '\n'.join(f'{n}. {i} {bp[i][0]}: {bp[i][1]}' for n, i in enumerate(cands, 1))
        pick = ask(PICK, f'Cell type: {cell["label"]}\nPhrase: {row["phrase"]}\nSuggested name: {ex["go_name"]}\n'
                         f'Candidates:\n{listing}', PICK_SCHEMA)['go_id'].strip()
        if pick not in cands: return done('not_grounded')
        row['go_id'], row['grounded_by'] = pick, 'pick'
    row['go_label'] = bp[row['go_id']][0]
    checks, pending = [], False  # every cited paper is checked; the first, in CL's order, that supports is kept
    for p in cell['pmids']:
        a = abstract(p)
        if not a['abstract']: checks.append((p, None, a)); continue
        try:
            checks.append((p, ask(CHECK, f'Cell type: {cell["label"]} ({cell["id"]})\nProcess: {row["go_label"]} '
                                         f'({row["go_id"]})\nPaper PMID {p}\nTitle: {a["title"]}\nAbstract: {a["abstract"]}',
                                  CHECK_SCHEMA), a))
        except Pending: pending = True
    if pending: raise Pending
    claim = f'Cell type: {cell["label"]} ({cell["id"]})\nProcess: {row["go_label"]} ({row["go_id"]})'
    found = [(p, ck, a) for p, ck, a in checks
             if ck and ck['supports'] and find_quote(ck['quote'], {'abstract': [a['abstract']]})]
    rechecks = {}  # every quote the first checker found is rechecked (one round), the first sound one is kept
    for p, ck, a in found:
        try:
            rechecks[p] = ask(RECHECK, f'{claim}\nPaper PMID {p}\nTitle: {a["title"]}\nAbstract: {a["abstract"]}\n'
                                       f'Quote: {" ".join(ck["quote"].split())}', RECHECK_SCHEMA, by=recheck)
        except Pending: pending = True
    if pending: raise Pending
    reasons = []
    for p, ck, a in checks:
        if ck is None: reasons.append(f'{p}: no abstract'); continue
        r = f'{p}: {" ".join(ck["reason"].split())}'
        if p in rechecks:
            r += f' Recheck: {" ".join(rechecks[p]["reason"].split())}'
            if rechecks[p]['sound'] and rechecks[p]['species'] in TAXA:
                row.update(pmid=p, taxon=rechecks[p]['species'], quote=' '.join(ck['quote'].split()), reason=r)
                return done('accepted')
            if rechecks[p]['sound']: r += f' (evidence in {rechecks[p]["species"]} species)'
        elif ck['supports']: r += ' (quote not found)'
        reasons.append(r)
    row['reason'] = ' | '.join(reasons)
    if rechecks: return done('rejected_on_recheck')
    return done('no_abstract' if all(r.endswith('no abstract') for r in reasons) else 'not_supported')


def read(path):
    if not path.exists(): return {}
    with open(path, newline='', encoding='utf-8') as f:
        return {r['id']: r for r in csv.DictReader((l for l in f if not l.startswith('#')), delimiter='\t')}


def run(a):
    cells = todo()
    order = [c['id'] for c in cells]
    if a.ids: cells = [c for c in cells if c['id'] in set(a.ids.read_text().split())]
    if a.sample: cells = random.Random(a.seed).sample(cells, a.sample)
    have = read(OUT)
    bp, names = go_processes()
    global PENDING
    if a.pending: PENDING = []

    def row(c):
        try: return one(c, a.model, bp, names, a.recheck)
        except Pending: return None
    with ThreadPoolExecutor(a.workers) as ex:
        for r in ex.map(row, cells):
            if r is None: continue
            have[r['id']] = r
            print(f'{r["id"]} {r["verdict"]:13} {r["go_id"]:10} {r["go_label"][:40]:40} {r["label"][:50]}')
    with open(OUT, 'w', newline='', encoding='utf-8') as f:
        f.write(f'# G2.17b functions from CL definition text (scripts/immunology/def_functions.py, {PROMPT_VERSION}); '
                'read by import_cl.py\n')
        w = csv.DictWriter(f, FIELDS, delimiter='\t', lineterminator='\n')
        w.writeheader()
        w.writerows(sorted(have.values(), key=lambda r: order.index(r['id'])))
    if a.pending:
        a.pending.write_text(json.dumps(PENDING, indent=1))
        print(f'{len(PENDING)} model calls pending, written to {a.pending}; answer them, then `fill`')
    cells = [c for c in cells if c['id'] in have]
    v = collections.Counter(have[c['id']]['verdict'] for c in cells)
    print(f'{len(cells)} cells: ' + ', '.join(f'{k} {v[k]}' for k in VERDICTS if v[k]) +
          f'; cost {sum(float(have[c["id"]]["cost_usd"]) for c in cells):.4f} USD')


def invalid(ans, schema):
    """Why `ans` does not fit `schema` (the flat object schemas above), or ''."""
    if not isinstance(ans, dict): return 'not an object'
    if missing := set(schema['required']) - ans.keys(): return f'lacks {sorted(missing)}'
    for k, v in ans.items():
        t = schema['properties'].get(k)
        if t is None: return f'unknown field {k}'
        if 'enum' in t and v not in t['enum']: return f'{k}={v!r} not in {t["enum"]}'
        if 'type' in t and not isinstance(v, {'boolean': bool, 'string': str}[t['type']]): return f'{k}={v!r} not a {t["type"]}'
    return ''


def fill(a):
    """Cache answers to pending calls made outside this script (subagents, when `claude -p` cannot log in): a JSON list of
    {key, answer}. Only calls that asked for `--model` may be filled, and each answer must fit its call's schema."""
    pend = {p['key']: p for p in json.loads(a.pending.read_text())}
    n = 0
    for x in json.loads(a.answers.read_text()):
        if x['key'] not in pend: sys.exit(f'{x["key"]}: not a pending call')
        call_ = pend[x['key']]
        if call_['model'] != a.model: sys.exit(f'{x["key"]}: asked for {call_["model"]}, not {a.model}')
        if why := invalid(x['answer'], call_['schema']): sys.exit(f'{x["key"]}: answer {why}')
        p = CACHE / 'model' / f'{x["key"]}.json'
        p.parent.mkdir(parents=True, exist_ok=True)
        p.write_text(json.dumps({'answer': x['answer'], 'model': a.model_used or f'{a.model} (agent)', 'cost': 0.0}))
        n += 1
    print(f'cached {n} of {sum(c["model"] == a.model for c in pend.values())} pending {a.model} answers')


def agree(a):
    """Agreement of the model's rows with the reference marks: a row agrees when the reference's `accept` (yes or no)
    matches the model's verdict being `accepted`, and, when both accept, the reference marks the GO term right."""
    got, ref = read(OUT), read(REF)
    rows = [(got[i], r) for i, r in ref.items() if i in got]
    ok = 0
    for g, r in rows:
        same = (g['verdict'] == 'accepted') == (r['accept'] == 'yes') and (r['accept'] != 'yes' or r['term_ok'] == 'yes')
        ok += same
        if not same: print(f'differs: {g["id"]} {g["label"]}: model {g["verdict"]} {g["go_label"]}; reference {r["accept"]} '
                           f'({r["note"]})')
    print(f'agree on {ok} of {len(rows)}')


def main():
    ap = argparse.ArgumentParser(description=__doc__.split('\n')[0])
    sub = ap.add_subparsers(dest='cmd', required=True)
    r = sub.add_parser('run')
    r.add_argument('--model', default='haiku')
    r.add_argument('--recheck', default='opus', help='the second checker of every quote the first marks as supporting')
    r.add_argument('--sample', type=int)
    r.add_argument('--seed', type=int, default=1)
    r.add_argument('--ids', type=pathlib.Path, help='only these cells (a file of CL ids); --sample then draws from them')
    r.add_argument('--workers', type=int, default=4)
    r.add_argument('--pending', type=pathlib.Path, help='write uncached model calls here instead of running them')
    f = sub.add_parser('fill')
    f.add_argument('pending', type=pathlib.Path)
    f.add_argument('answers', type=pathlib.Path)
    f.add_argument('--model', required=True, help='the model the filled calls asked for (haiku, opus)')
    f.add_argument('--model-used', help='the model that answered, as recorded (default: --model plus "(agent)")')
    sub.add_parser('agree')
    a = ap.parse_args()
    CACHE.mkdir(parents=True, exist_ok=True)
    {'run': run, 'fill': fill, 'agree': agree}[a.cmd](a)


if __name__ == '__main__':
    main()
