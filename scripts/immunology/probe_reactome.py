"""G2.6: probe 100 random Reactome immune reactions. Can the Lean core state each one?

    uv run python scripts/immunology/probe_reactome.py            # fetch (cached), write the sample TSV, print counts
    uv run python scripts/immunology/probe_reactome.py --check    # offline: recompute from the cache, fail on any diff

Draws SAMPLE_N reactions from data/immunology/reactions.tsv with random.Random(SEED), reads each from Reactome's
content service (release pinned; every physical entity is followed down to its leaves), and marks it

  full   every input and output resolves to UniProt, ChEBI or Ensembl ids, through complexes (has_part, count) and
         defined sets (is_a), and nothing Reactome says about the reaction is dropped
  loss   it can be stated, but something Reactome says is dropped; the `lost` column names what
  none   no input or output resolves to an id outside Reactome, so there is nothing grounded to state

What the core can say, and so what counts as lost, is fixed by the built examples in
BioLean/Examples/ReactomeProbe.lean; docs/g2-reactome-probe.md has the reasoning. The script also reads Reactome's
GO-CAM export (gocam.zip of the same release) and reports, per sampled reaction, what that export keeps.
"""
import argparse, collections, concurrent.futures, csv, hashlib, io, json, os, pathlib, random, re, sys, time
import urllib.error, urllib.request, zipfile

ROOT = pathlib.Path(__file__).resolve().parents[2]
REACTIONS = ROOT / 'data/immunology/reactions.tsv'
OUT = ROOT / 'data/immunology/reactome_probe_sample.tsv'
SUMMARY = ROOT / 'data/immunology/reactome_probe_summary.json'
SEED, SAMPLE_N = 20261212, 100
RELEASE = '98'
SERVICE = 'https://reactome.org/ContentService/data'
GOCAM_URL = 'https://reactome.org/download/current/gocam.zip'   # download.reactome.org/98/gocam.zip refuses access
GOCAM_SHA256 = 'adeae2fbbfb05b76a6b75ce001915a3efdd84c8b78a12c9cbf3998f75bbce14e'
CACHE = pathlib.Path(os.environ.get('XDG_CACHE_HOME', pathlib.Path.home() / '.cache')) / 'biolean' / f'reactome-r{RELEASE}'
GROUNDED = {'UniProt': 'UniProtKB', 'ChEBI': 'CHEBI', 'ENSEMBL': 'ENSEMBL', 'miRBase': 'miRBase'}
COLUMNS = ['id', 'type', 'category', 'name', 'verdict', 'lost', 'plain', 'n_inputs', 'n_outputs', 'stoichiometry',
           'compartments', 'complexes', 'defined_sets', 'candidate_sets', 'modified_residues', 'catalyst',
           'regulation', 'ungrounded', 'n_pmids', 'pmids', 'inferred_from', 'gocam', 'gocam_inputs', 'gocam_outputs',
           'gocam_enabled_by', 'gocam_function', 'gocam_regulators']


def get(url):
    req = urllib.request.Request(url, headers={'User-Agent': 'biolean-reactome-probe'})
    for wait in (2, 5, 15, 40, 90, None):   # the content service answers 429 when asked too fast
        try:
            with urllib.request.urlopen(req, timeout=120) as r: return r.read()
        except urllib.error.HTTPError as e:
            if e.code != 429 or wait is None: raise
            time.sleep(wait)


def record(db_id, offline):
    """The content service's full record of one database object, cached by id."""
    path = CACHE / 'cs' / f'{db_id}.json'
    if not path.exists():
        if offline: sys.exit(f'--check needs the cache: {path} is missing; run without --check first')
        path.parent.mkdir(parents=True, exist_ok=True)
        tmp = path.with_suffix('.part'); tmp.write_bytes(get(f'{SERVICE}/query/enhanced/{db_id}')); tmp.rename(path)
    return json.loads(path.read_text(encoding="utf-8"))


def ids(items):
    """Database ids of a list attribute. The service writes an object once and its bare id on each repeat, so a
    repeated id is how stoichiometry shows."""
    return [x if isinstance(x, int) else x['dbId'] for x in items or []]


def objects(doc, found=None):
    """Every object in one record by database id, so that a bare id can be read back as its object."""
    found = {} if found is None else found
    if isinstance(doc, dict):
        if 'dbId' in doc and len(doc) > len(found.get(doc['dbId'], ())): found[doc['dbId']] = doc
        for v in doc.values(): objects(v, found)
    elif isinstance(doc, list):
        for v in doc: objects(v, found)
    return found


def children(rec):
    return {k: ids(rec.get(k)) for k in ('hasComponent', 'hasMember', 'hasCandidate', 'repeatedUnit') if rec.get(k)}


def closure(start, offline):
    """Every physical entity reachable from `start`, fetched three at a time."""
    seen, todo = {}, set(start)
    with concurrent.futures.ThreadPoolExecutor(3) as pool:
        while todo:
            batch = sorted(todo); todo = set()
            for db_id, rec in zip(batch, pool.map(lambda i: record(i, offline), batch)):
                seen[db_id] = rec
                todo |= {c for cs in children(rec).values() for c in cs}
            todo -= set(seen)
    return seen


class Facts:
    """What one reaction's participants are made of, gathered by walking each down to its leaves."""
    def __init__(self):
        self.complexes, self.defined, self.candidate, self.residues = set(), set(), set(), set()
        self.positions, self.ungrounded, self.grounded = set(), set(), set()
        self.forms = collections.defaultdict(set)   # UniProt accession -> the (start, end) ranges it appears with
        self.inner_stoichiometry = False

    def walk(self, db_id, ent, uncertain=False):
        rec = ent[db_id]; cls = rec['schemaClass']; kids = children(rec)
        if cls == 'Complex':
            self.complexes.add(db_id)
            if len(kids.get('hasComponent', [])) != len(set(kids.get('hasComponent', []))): self.inner_stoichiometry = True
        elif cls == 'DefinedSet': self.defined.add(db_id)
        elif cls == 'CandidateSet': self.candidate.add(db_id)
        if kids:
            for key, cs in kids.items():
                for c in set(cs): self.walk(c, ent, uncertain or key == 'hasCandidate')
            return
        ref = rec.get('referenceEntity') or {}
        db = GROUNDED.get(ref.get('databaseName'))
        if not db:
            self.ungrounded.add(f"{cls}:{rec['displayName']}"); return
        self.grounded.add(f"{db}:{ref['identifier']}")
        if db == 'UniProtKB': self.forms[ref['identifier']].add((rec.get('startCoordinate'), rec.get('endCoordinate')))
        for m in rec.get('hasModifiedResidue') or []:
            if isinstance(m, int): continue
            mod = (m.get('psiMod') or {})
            mod = mod.get('identifier') if isinstance(mod, dict) else None
            self.residues.add((db_id, m['schemaClass'], mod, m.get('coordinate')))
            if m.get('coordinate') is not None: self.positions.add((db_id, m.get('coordinate')))


def gocam_index(offline):
    """Per reaction id: the fullest node for it in Reactome's GO-CAM export, as counts of its edges."""
    path = CACHE / 'gocam.zip'
    if not path.exists():
        if offline: sys.exit(f'--check needs the cache: {path} is missing')
        path.parent.mkdir(parents=True, exist_ok=True); path.write_bytes(get(GOCAM_URL))
    if hashlib.sha256(path.read_bytes()).hexdigest() != GOCAM_SHA256: sys.exit('gocam.zip: sha256 differs from the pinned one')
    index_path = CACHE / 'gocam-index.json'
    if index_path.exists(): return json.loads(index_path.read_text(encoding="utf-8"))
    node = re.compile(r'^<http://model\.geneontology\.org/(R-HSA-\d+)>\n\s+a\s+(.*?)\n\n', re.M | re.S)
    edge = {'inputs': 'RO_0002233', 'outputs': 'RO_0002234', 'enabled_by': 'RO_0002333', 'occurs_in': 'BFO_0000066'}
    reg = re.compile(r'obo/(RO_0002629|RO_0002630|RO_0012001|RO_0012002)>\s+<http://model\.geneontology\.org/(R-HSA-\d+)>')
    index, n_pmid, releases = {}, 0, collections.Counter()
    with zipfile.ZipFile(path) as z:
        models = [n for n in z.namelist() if n.endswith('.ttl')]
        for name in models:
            text = z.read(name).decode()
            n_pmid += len(re.findall(r'PMID:\d+', text))
            releases.update(re.findall(r'reactome\.org/biopax/(\d+)/', text)[:1])
            regulated = collections.Counter(m.group(2) for m in reg.finditer(text))   # edges pointing at a reaction
            for m in node.finditer(text):
                rid, body = m.group(1), m.group(2)
                if 'molecular_event' not in body and 'obo/GO_' not in body.split(';')[0]: continue
                got = {'model': name.rsplit('/', 1)[-1][:-4]}
                for key, rel in edge.items():
                    block = re.search(rf'obo/{rel}>\n\s+(.*?) ;\n', body, re.S)
                    got[key] = block.group(1).count('<http') if block else 0
                fn = re.findall(r'obo/(GO_\d+)>', body.split(';')[0])
                got['function'] = fn[0].replace('_', ':') if fn else ''
                got['regulators'] = regulated[rid]
                old = index.get(rid)
                if not old or sum(got[k] for k in edge) > sum(old[k] for k in edge): index[rid] = got
    index['_meta'] = {'models': len(models), 'pmids': n_pmid, 'biopax_releases': dict(releases)}
    index_path.write_text(json.dumps(index), encoding="utf-8")
    return index


def probe(row, offline, gocam):
    rxn = record(row['id'].split('-')[-1], offline)
    assert rxn['stId'] == row['id'], row['id']
    inputs, outputs = ids(rxn.get('input')), ids(rxn.get('output'))
    known = objects(rxn)
    cats = [record(i, offline) for i in ids(rxn.get('catalystActivity'))]   # the nested copy leaves out the GO function
    regs = [known[i] for i in ids(rxn.get('regulatedBy'))]
    cat_pe = [i for c in cats for i in ids([c['physicalEntity']] if c.get('physicalEntity') else [])]
    reg_pe = [i for r in regs for i in ids([r['regulator']] if r.get('regulator') else [])]
    ent = closure(inputs + outputs + cat_pe + reg_pe, offline)
    reg_pe = [i for i in reg_pe if 'Event' not in ent[i].get('className', '') and ent[i]['schemaClass'] not in
              ('Reaction', 'BlackBoxEvent', 'Pathway')]
    io_facts, all_facts = Facts(), Facts()
    for i in set(inputs + outputs): io_facts.walk(i, ent)
    for i in set(inputs + outputs + cat_pe + reg_pe): all_facts.walk(i, ent)
    f = all_facts

    stoich = len(inputs) != len(set(inputs)) or len(outputs) != len(set(outputs))
    comps = sorted({c['displayName'] for i in set(inputs + outputs) for c in ent[i].get('compartment') or []
                    if isinstance(c, dict)} | {c['displayName'] for c in rxn.get('compartment') or [] if isinstance(c, dict)})
    fragments = sorted(acc for acc, forms in f.forms.items() if len(forms) > 1)
    requirement = [r for r in regs if r['schemaClass'] == 'Requirement']
    pmids = sorted({known[i]['pubMedIdentifier'] for i in ids(rxn.get('literatureReference'))
                    if known[i].get('pubMedIdentifier')})
    assert len(pmids) == int(row['n_pmids']), (row['id'], pmids, row['n_pmids'])   # agrees with ReactionPMIDS.txt
    inferred = sorted({e.get('speciesName', '?') for e in rxn.get('inferredFrom') or [] if isinstance(e, dict)})

    lost = []
    if f.positions: lost.append('residue position')
    if fragments: lost.append('fragment')
    if f.candidate: lost.append('candidate set')
    if f.ungrounded: lost.append('entity without id')
    if requirement: lost.append('requirement')
    if not io_facts.grounded: verdict = 'none'
    elif lost: verdict = 'loss'
    else: verdict = 'full'
    # plain: stated with UniProt and ChEBI ids alone, no entity that only Reactome names
    plain = verdict == 'full' and not (f.complexes or f.defined or f.residues)

    g = gocam.get(row['id'])
    return {
        'id': row['id'], 'type': rxn['schemaClass'], 'category': rxn.get('category', ''), 'name': rxn['displayName'],
        'verdict': verdict, 'lost': '; '.join(lost), 'plain': 'yes' if plain else 'no',
        'n_inputs': len(set(inputs)), 'n_outputs': len(set(outputs)),
        'stoichiometry': 'yes' if stoich or f.inner_stoichiometry else 'no',
        'compartments': len(comps), 'complexes': len(f.complexes), 'defined_sets': len(f.defined),
        'candidate_sets': len(f.candidate), 'modified_residues': len(f.residues),
        'catalyst': '; '.join(sorted({f"GO:{c['activity']['accession']} {c['activity']['displayName']}" if c.get('activity')
                                       else 'no GO function' for c in cats})),
        'regulation': '; '.join(sorted(collections.Counter(r['schemaClass'] for r in regs).elements())),
        'ungrounded': '; '.join(sorted(f.ungrounded))[:300],
        'n_pmids': len(pmids), 'pmids': ' '.join(map(str, pmids)), 'inferred_from': '; '.join(inferred),
        'gocam': g['model'] if g else '', 'gocam_inputs': g['inputs'] if g else '', 'gocam_outputs': g['outputs'] if g else '',
        'gocam_enabled_by': g['enabled_by'] if g else '', 'gocam_function': g['function'] if g else '',
        'gocam_regulators': g['regulators'] if g else '',
    }


def render(rows):
    buf = io.StringIO()
    w = csv.DictWriter(buf, COLUMNS, delimiter='\t', lineterminator='\n'); w.writeheader(); w.writerows(rows)
    return buf.getvalue()


def summarise(rows, population, gocam):
    n = len(rows); c = collections.Counter
    lost = c(x for r in rows for x in r['lost'].split('; ') if x)
    in_gocam = [r for r in rows if r['gocam']]
    return {
        'seed': SEED, 'sample': n, 'population': len(population), 'reactome_release': RELEASE,
        'verdict': dict(sorted(c(r['verdict'] for r in rows).items())),
        'plain': sum(r['plain'] == 'yes' for r in rows),
        'with_paper': sum(r['n_pmids'] > 0 for r in rows),
        'verdict_with_paper': dict(sorted(c(r['verdict'] for r in rows if r['n_pmids'] > 0).items())),
        'lost': dict(lost.most_common()),
        'lost_only': dict(c(r['lost'] for r in rows if r['verdict'] == 'loss' and '; ' not in r['lost']).most_common()),
        'type': dict(c(r['type'] for r in rows).most_common()),
        'has': {k: sum(bool(r[k]) and r[k] not in (0, 'no') for r in rows) for k in
                ('stoichiometry', 'complexes', 'defined_sets', 'candidate_sets', 'modified_residues', 'catalyst',
                 'regulation', 'inferred_from')},
        'more_than_one_compartment': sum(r['compartments'] > 1 for r in rows),
        'gocam': {
            'models': gocam['_meta']['models'], 'pmids_in_export': gocam['_meta']['pmids'],
            'biopax_releases': gocam['_meta']['biopax_releases'],
            'population_in_export': sum(i in gocam for i in population),
            'sample_in_export': len(in_gocam),
            'sample_inputs_kept': sum(r['gocam_inputs'] == r['n_inputs'] for r in in_gocam),
            'sample_outputs_kept': sum(r['gocam_outputs'] == r['n_outputs'] for r in in_gocam),
            'sample_catalysed': sum(bool(r['catalyst']) for r in in_gocam),
            'sample_catalysed_enabled_by': sum(bool(r['catalyst']) and r['gocam_enabled_by'] > 0 for r in in_gocam),
            'sample_regulated': sum(bool(r['regulation']) for r in in_gocam),
            'sample_regulated_kept': sum(bool(r['regulation']) and r['gocam_regulators'] > 0 for r in in_gocam),
        },
    }


def main():
    ap = argparse.ArgumentParser(description=__doc__.split('\n')[0])
    ap.add_argument('--check', action='store_true', help='offline: recompute from the cache and fail on any difference')
    args = ap.parse_args()
    if not args.check:
        live = get(f'{SERVICE}/database/version').decode().strip()
        if live != RELEASE: sys.exit(f'Reactome serves release {live}, pinned {RELEASE}')
    population = list(csv.DictReader(REACTIONS.open(encoding="utf-8"), delimiter='\t'))
    sample = random.Random(SEED).sample(sorted(population, key=lambda r: r['id']), SAMPLE_N)
    gocam = gocam_index(args.check)
    rows = [probe(r, args.check, gocam) for r in sorted(sample, key=lambda r: r['id'])]
    text = render(rows)
    summary = json.dumps(summarise(rows, [r['id'] for r in population], gocam), indent=1) + '\n'
    if args.check:
        bad = [p.name for p, t in ((OUT, text), (SUMMARY, summary)) if p.read_text(encoding="utf-8") != t]
        if bad: sys.exit(f'differs from a fresh run: {", ".join(bad)}')
    else:
        OUT.write_text(text, encoding="utf-8"); SUMMARY.write_text(summary, encoding="utf-8")
    print(summary)


if __name__ == '__main__':
    main()
