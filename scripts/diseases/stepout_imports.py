"""Step out before searching (TODO rule 4, task G3.16): what do GO-CAM and Reactome hold for a disease's DisMech links?

A checklist step counts for G3 only when it lies on a derivation from a cause to a symptom whose every link has sound
quotes (`scripts/coverage/g3.py`). The links are DisMech's step-to-step edges (`data/evidence/<slug>/dismech/
links.json`). This script asks, per link, whether either import already states it, so a paper search is not needed:

  GO-CAM   (all production human models of GO release 2026-08-05, not only the G2 immune ones the importer keeps):
           a causal edge, signed or not, citing a PMID, from an activity or process under the agent step's GO terms
           and not the target's, to one under the target step's and not the agent's (`is_a` and `part_of`
           descendants, go-basic; an activity takes the processes it is part_of). Without the "and not", two steps
           that share a term (LRRK2 and autophagy-lysosome both carry autophagy) match on any autophagy edge.
           Weaker, also counted: models that hold both steps' processes ("co-occur"). Models naming the disease's
           checklist genes are listed too; they bear on gene joins, not on steps.
  Reactome (release 98 events mapped to GO, `reactome2go`): events under each step's GO terms. Reactome orders
           reactions inside a pathway (preceding event); it states no cause between processes, so it fills no link.

Then the remainder: for each step not yet covered (`g3.py`), the fewest DisMech links that take it to a covered step or
to a checklist symptom; their union is the paper search left to do.

Writes `data/evidence/<slug>/stepout_imports.tsv` (one row per DisMech link) and prints a summary. go-basic, the HUMAN GAF
and reactome2go are read from the pinned release's cache entry (`build_lists.fetch`, keyed by URL) and fetched on
first use; the GO-CAM archive comes from `import_gocam.human_models`. Offline after the first run.

    uv run python scripts/diseases/stepout_imports.py parkinsons
"""
import argparse, collections, csv, gzip, json, pathlib, re, subprocess, sys

ROOT = pathlib.Path(__file__).resolve().parents[2]
sys.path.insert(0, str(ROOT / 'scripts' / 'immunology'))
import build_lists as bl  # noqa: E402
sys.path.insert(0, str(ROOT / 'scripts' / 'coverage'))
import g3  # noqa: E402
import import_gocam as ig  # noqa: E402

# Signed causal relations (the importer's) and the unsigned ones: causally upstream of, directly provides input for,
# and the plain regulates family.
CAUSAL = set(ig.SIGNED) | {'RO:0002411', 'RO:0002413', 'RO:0002418', 'RO:0002412', 'RO:0002578', 'RO:0002211'}


bl.URL.setdefault('reactome2go', f'https://release.geneontology.org/{bl.GO_RELEASE}/ontology/external2go/reactome2go')


def cached(key):
    """The pinned release's file (`bl.URL[key]`, cached by URL hash); fetched once if missing, never another release's."""
    return bl.fetch(key)


def read_tsv(path):
    with open(path, newline='', encoding='utf-8') as f: return list(csv.DictReader(f, delimiter='\t'))


def step_terms(slug):
    """{step name: set of GO process ids} from the checklist, in checklist order."""
    return {r['name']: {x.split('|')[0].strip() for x in r['biological_processes'].split(';') if x.strip()}
            for r in read_tsv(ROOT / 'data' / 'diseases' / 'checklists' / slug / 'steps.tsv')}


def gene_accessions(slug):
    """{UniProt accession: symbol} of the checklist genes (symbols to accessions through the HUMAN GAF)."""
    symbols = {r['gene_symbol'] for r in read_tsv(ROOT / 'data' / 'diseases' / 'checklists' / slug / 'genes.tsv')}
    out = {}
    with gzip.open(cached('gaf'), 'rt') as f:
        for line in f:
            if line.startswith('!'): continue
            c = line.split('\t', 3)
            if c[2] in symbols: out[c[1]] = c[2]
    return out


def coverage(slug):
    """Covered step names, checklist symptom labels (lower case) and the step share, from g3.py."""
    j = json.loads(subprocess.run([sys.executable, str(ROOT / 'scripts' / 'coverage' / 'g3.py'), '--disease', slug,
                                   '--json', '--verbose'], capture_output=True, text=True, check=True).stdout)
    c = j['large_diseases'][0]['checklists'] if j['large_diseases'] else j['small_diseases'][0]['checklists']
    steps = {re.sub(r'^#\d+ ', '', x) for x in c['steps']['covered_items']}
    by_hpo = collections.defaultdict(list)  # g3.py's filter: frequent or more, or no frequency given
    for r in read_tsv(ROOT / 'data' / 'diseases' / 'checklists' / slug / 'symptoms.tsv'): by_hpo[r['hpo_id']].append(r)
    sym = {rs[0]['hpo_label'].lower() for rs in by_hpo.values()
           if not (fs := [r['frequency'].strip() for r in rs if r['frequency'].strip()])
           or any(g3.is_frequent_hpo_value(f) for f in fs)}
    return steps, sym, c['steps']


def remainder(links, steps, covered, symptoms):
    """{uncovered step: fewest links (ids) to a covered step or checklist symptom}, by breadth-first search."""
    out_edges = collections.defaultdict(list)
    for L in links: out_edges[L['agent']].append(L)
    plan = {}
    for s in steps:
        if s in covered: continue
        seen, queue = {s}, collections.deque([(s, [])])
        while queue:
            node, path = queue.popleft()
            if path and (node in covered or node.lower() in symptoms):
                plan[s] = path; break
            for L in out_edges[node]:
                if L['target'] not in seen:
                    seen.add(L['target']); queue.append((L['target'], path + [L['id']]))
        else:
            plan[s] = None
    return plan


def main():
    ap = argparse.ArgumentParser(description=__doc__.split('\n')[0])
    ap.add_argument('slug')
    a = ap.parse_args()

    _, alt, down, _ = bl.ontology(cached('go'))
    steps = step_terms(a.slug)
    owner = collections.defaultdict(set)  # GO id -> the steps it falls under
    for s, gs in steps.items():
        for g in gs:
            for d in bl.closure(alt.get(g, g), down): owner[d].add(s)
    genes = gene_accessions(a.slug)

    models, _ = ig.human_models(check=True)
    edges = collections.defaultdict(list)  # (agent step, target step) -> [(model, relation, PMIDs)]
    cooc, per_step, gene_models = collections.defaultdict(set), collections.Counter(), collections.defaultdict(set)
    for mid, (title, d) in models.items():
        m = ig.Model(mid, d)
        tag = collections.defaultdict(set)
        for i, c in m.cls.items():
            tag[i] |= owner.get(c, set())
            if c.split(':')[-1] in genes: gene_models[genes[c.split(':')[-1]]].add(f'{mid.split(":", 1)[1]} {title}')
        for f in m.facts:  # an activity part_of a process takes the process's steps
            if f['property'] == ig.PART_OF and m.kind(f['subject']) == 'function': tag[f['subject']] |= tag[f['object']]
        present = set().union(*tag.values()) if tag else set()
        for s in present:
            per_step[s] += 1
            for t in present - {s}: cooc[(s, t)].add(mid)
        for f in m.facts:
            if f['property'] not in CAUSAL: continue
            refs = sorted({r.replace(' ', '') for _, r in m.evidence(f) if r.startswith('PMID:')})
            if not refs: continue
            S, O = tag[f['subject']], tag[f['object']]
            for s in S - O:
                for t in O - S: edges[(s, t)].append((mid.split(':', 1)[1], f['property'], refs))

    react = collections.defaultdict(set)
    for line in open(cached('reactome2go')):
        if line.startswith('!'): continue
        ev, go = line.split(' > ')[0].split(':', 1)[1], line.rsplit('; ', 1)[1].strip()
        for s in owner.get(go, ()): react[s].add(ev)

    links = json.load(open(ROOT / 'data' / 'evidence' / a.slug / 'dismech' / 'links.json'))['links']
    covered, symptoms, step_cov = coverage(a.slug)
    plan = remainder(links, steps, covered, symptoms)
    needed = collections.defaultdict(list)
    for s, path in plan.items():
        for lid in path or (): needed[lid].append(s)

    rows = []
    for L in links:
        s, t = L['agent'], L['target']
        e = edges.get((s, t), [])
        rows.append({
            'link': L['id'], 'agent': s, 'target': t,
            'gocam_models_agent': per_step[s], 'gocam_models_target': per_step[t],
            'gocam_cooccur': len(cooc.get((s, t), ())), 'gocam_causal_edges': len(e),
            'gocam_causal_models': ' '.join(sorted({x[0] for x in e})),
            'gocam_causal_pmids': ' '.join(sorted({p for x in e for p in x[2]})),
            'reactome_events_agent': len(react[s]), 'reactome_events_target': len(react[t]),
            'fills_steps': '; '.join(needed.get(L['id'], [])),
        })
    out = ROOT / 'data' / 'evidence' / a.slug / 'stepout_imports.tsv'
    with open(out, 'w', newline='') as f:
        w = csv.DictWriter(f, rows[0].keys(), delimiter='\t', lineterminator='\n')
        w.writeheader(); w.writerows(rows)

    print(f'{len(models)} human production GO-CAM models; {len(links)} DisMech links; wrote {out.relative_to(ROOT)}')
    print(f'steps covered now: {step_cov["covered"]} of {step_cov["total"]}')
    hit = [r for r in rows if r['gocam_causal_edges']]
    print(f'DisMech links with a PMID-cited GO-CAM causal edge between the two steps: {len(hit)}')
    for r in hit:
        print(f"  {r['agent']} -> {r['target']}: {r['gocam_causal_edges']} edges, models {r['gocam_causal_models']}, "
              f"{r['gocam_causal_pmids']}")
    print('steps not covered, GO-CAM models and Reactome events under their GO terms, fewest links to cover:')
    for s in steps:
        if s in covered: continue
        print(f'  {s[:55]:<55} GO-CAM {per_step[s]:>4}  Reactome {len(react[s]):>4}  links '
              f'{len(plan[s]) if plan[s] else "none (no DisMech path to a covered step or checklist symptom)"}')
    print(f'remainder for paper search: {len(needed)} DisMech links fill '
          f'{sum(1 for p in plan.values() if p)} steps; {sum(1 for p in plan.values() if p is None)} steps have no path')
    print('GO-CAM models naming checklist genes (for gene joins):')
    for g in sorted(gene_models):
        print(f'  {g}: ' + '; '.join(sorted(gene_models[g])))


if __name__ == '__main__':
    main()
