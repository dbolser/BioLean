"""G2.8: import Reactome's 1,917 immune reactions into Lean, record what is lost per reaction, and print the G2
reactions share (reactions stated with a paper). Plan: docs/g2-reactome-probe.md (G2.6), docs/c1-scale-test.md (C1).

Sources, all Reactome release 98:

  biopax.zip          BioPAX level 3 (Homo_sapiens.owl), pinned by sha256: participants, stoichiometry, compartments,
                      complexes, sets, modified residues (kind and position), fragments, catalysis with its GO
                      function, regulation, pathways and their GO process, and paper years.
  ReactionPMIDS.txt   each reaction's own papers (BioPAX mixes them with the papers of the curator's summary).
  content service     the things BioPAX drops: the reaction's compartment, which set members are only
                      candidates, which regulations are "required", and the reaction a human one was inferred from
                      (with that reaction's papers). Fetched once, 20 ids a request, and pinned in
                      data/immunology/reactome_service.json; the script stops if the live release is not 98. Each
                      polymer's repeated unit, pinned in data/immunology/reactome_polymers.json (G2.8b).
  UniProt             the sequence length of each accession (rest.uniprot.org, fields accession and length), pinned
                      in data/immunology/uniprot_lengths.tsv, so the range (1, length) BioPAX gives most full-length
                      proteins is dropped.

Each reaction becomes a list of claims shaped like BioLean/Examples/ReactomeProbe.lean (has_input, has_output,
consumes, produces, occurs_in, enables, is_a its GO function, signed effect of each regulator, part_of each pathway it
sits in, and every complex part, set member and fragment reachable from its participants). Every protein is a
protein form (decision D11, BioLean/ProteinForm.lean): its accession, its residue range unless that is the whole
chain, and its PSI-MOD residues with their positions; a form with a range `is_a` its accession (`fragmentOf`). Every claim carries the
reaction's own papers as author statements (GO TAS, ECO:0000304). A reaction with no paper of its own that Reactome
inferred from another species' reaction takes that reaction's papers, marked with the taxon. A candidate set member
is stated with its paper as a `hypothesis` (weight 0), as the probe proposed.
A drug with only a Guide to Pharmacology ligand id is that id, and a bare entity (Reactome's OtherEntity, "Antigen")
is stated `is_a` the ChEBI class Reactome links it to, labels pinned in data/immunology/chebi_labels.tsv (G2.8c).
Where that link is vetoed or wrong, the class is chosen by hand in data/immunology/reactome_bare_classes.tsv, with
the reason (G2.8h): a cell surface is GO's cell surface, so a component, and "MV dsRNA intermediate form" is dsRNA.
A polymer (K63 polyubiquitin, "BCL10 oligomer"), which BioPAX writes as a bare entity, `has_part` its repeated unit,
taken from the content service and pinned in data/immunology/reactome_polymers.json with any unit (and its parts) that
BioPAX lacks; those are grafted into the BioPAX graph, so the rest of the import treats them like any entity (G2.8b).

What is lost per reaction (column `lost` of reactome_stated.tsv): entity without an id outside Reactome, polymer
unit (a polymer the content service gives no unit for), "required" regulation, regulation by an event (BioPAX names a pathway or reaction as controller; the core's
`effect` target is a process, its agent an entity). The probe's residue position and fragment range are no longer
lost: protein forms state them (G2.8f).

    uv run python scripts/immunology/import_reactome.py            # regenerate the Lean, the TSVs and the summary
    uv run python scripts/immunology/import_reactome.py --check    # offline: regenerate in memory, fail on any diff
    uv run python scripts/immunology/import_reactome.py --limit N  # only the first N reactions (by id), for a trial
"""
import argparse, collections, csv, functools, hashlib, io, json, os, pathlib, pickle, re, sys, time, urllib.error, \
    urllib.request, zipfile
import xml.etree.ElementTree as ET

ROOT = pathlib.Path(__file__).resolve().parents[2]
sys.path.insert(0, str(pathlib.Path(__file__).parent))
import build_lists as bl  # noqa: E402
from biolean import protein_form as pf  # noqa: E402

DATA = ROOT / 'data' / 'immunology'
OUT_LEAN = ROOT / 'BioLean' / 'Lib' / 'Immune'
SERVICE_PIN = DATA / 'reactome_service.json'
STATED = DATA / 'reactome_stated.tsv'
PROCESSES = DATA / 'reactome_processes.tsv'  # G2.19a: read by import_go.py
SAMPLE = DATA / 'reactome_biopax_sample.tsv'
LENGTHS = DATA / 'uniprot_lengths.tsv'
UNIPROT = 'https://rest.uniprot.org/uniprotkb'
SUMMARY = DATA / 'reactome_import_summary.json'
PROBE = DATA / 'reactome_probe_sample.tsv'
RELEASE = bl.REACTOME_RELEASE
BIOPAX_URL = f'https://download.reactome.org/{RELEASE}/biopax.zip'
BIOPAX_SHA256 = '5ff50502d2a35e42887dae29a1636491faaeec7bea23d4b7371584f1eb7885f3'
SERVICE = 'https://reactome.org/ContentService/data'
CACHE = pathlib.Path(os.environ.get('XDG_CACHE_HOME', pathlib.Path.home() / '.cache')) / 'biolean' / f'reactome-r{RELEASE}'
STATEMENTS_PER_MODULE = 5000   # C1: about 5,000 statements a module
ENTITIES_PER_MODULE = 2500
RDF, BP = '{http://www.w3.org/1999/02/22-rdf-syntax-ns#}', '{http://www.biopax.org/release/biopax-level3.owl#}'
HEADER = (f'Generated by `scripts/immunology/import_reactome.py` from Reactome release {RELEASE} (`biopax.zip`, sha256 '
          f'{BIOPAX_SHA256[:12]}; `ReactionPMIDS.txt`; content service flags pinned in '
          '`data/immunology/reactome_service.json`, polymer units in `data/immunology/reactome_polymers.json`).\nDo not edit.')
# Lean kind and helper letter of each BioPAX class; a set takes the kind of its class, a mixed set (PhysicalEntity) is
# filed under `component` as the probe proposed.
KIND = {'Protein': 'protein', 'SmallMolecule': 'chemical', 'Complex': 'component', 'Dna': 'gene', 'Rna': 'chemical',
        'PhysicalEntity': 'chemical'}
SET_KIND = dict(KIND, PhysicalEntity='component')
LETTER = {'protein': 'P', 'chemical': 'C', 'component': 'X', 'gene': 'G'}
GROUNDED = {'UniProt': 'UniProtKB', 'UniProt Isoform': 'UniProtKB', 'ChEBI': 'CHEBI', 'ENSEMBL': 'ENSEMBL',
            'miRBase': 'miRBase'}   # the probe's ids outside Reactome
# G2.8c: a drug Reactome knows only by its Guide to Pharmacology ligand id (most antibodies and kinase inhibitors) is
# that id; taken only when none of the probe's ids is there, so no entity grounded before changes its id.
DRUG = {'Guide to Pharmacology - Ligands': 'IUPHAR.LIGAND'}
# G2.8c: a bare entity (Reactome's OtherEntity: "Antigen", "FLUAV dsRNA Stranded", "Unmethylated CpG DNA") has no id
# anywhere; Reactome links it to a ChEBI class, which the import states as `is_a`. Not taken: "molecular entity", which
# says nothing (and is wrong for "Cell surface"), and a class whose nucleic acid clashes with the entity's name.
CHEBI_VETO = {'CHEBI:23367'}
# G2.8h: the class of a bare entity chosen by hand where Reactome's link is vetoed or wrong, with the reason: a cell
# surface is GO's cell surface (a component, not a molecule), "MV dsRNA intermediate form" is double-stranded RNA (Reactome
# links it to DNA). An empty class keeps the entity lost. It replaces every ChEBI class Reactome links that entity to.
BARE_CLASSES = DATA / 'reactome_bare_classes.tsv'
CHEBI_LABELS = DATA / 'chebi_labels.tsv'
POLYMER_PIN = DATA / 'reactome_polymers.json'
# G2.8b: the BioPAX class of a content service entity grafted into the graph; a set takes its members' class.
SERVICE_CLASS = {'Complex': 'Complex', 'EntityWithAccessionedSequence': 'Protein', 'SimpleEntity': 'SmallMolecule'}
SETS = ('DefinedSet', 'CandidateSet', 'OpenSet')
OLS = 'https://www.ebi.ac.uk/ols4/api/ontologies/chebi/terms?iri=http://purl.obolibrary.org/obo/'


def lean_name(s): return re.sub(r'\W', '_', s)


def lean_doc(s):
    """Text safe inside a Lean doc comment, which nests: neither `/-` nor `-/` may appear."""
    return s.replace('/-', '/ -').replace('-/', '- /')


def lean_str(s): return '"' + s.replace('\\', '\\\\').replace('"', '\\"').replace('\n', ' ') + '"'


# --- BioPAX ------------------------------------------------------------------------------------------------------

def biopax_zip(offline):
    path = CACHE / 'biopax' / 'biopax.zip'
    if not path.exists():
        if offline: sys.exit(f'--check needs {path}; run without --check first')
        path.parent.mkdir(parents=True, exist_ok=True)
        print(f'downloading {BIOPAX_URL}', file=sys.stderr)
        tmp = path.with_suffix('.part'); tmp.write_bytes(bl.get(BIOPAX_URL)); tmp.rename(path)
    if bl.sha256(path) != BIOPAX_SHA256: sys.exit(f'{path}: sha256 differs from the pinned one')
    return path


def load_biopax(offline):
    """{rdf id: (class, {property: [values]})} of the human BioPAX file; a resource value is the bare rdf id."""
    pkl = CACHE / f'biopax-{BIOPAX_SHA256[:12]}.pkl'
    if pkl.exists(): return pickle.loads(pkl.read_bytes())
    g = {}
    with zipfile.ZipFile(biopax_zip(offline)) as z, z.open('Homo_sapiens.owl') as f:
        for _, el in ET.iterparse(f, events=('end',)):
            if el.tag.startswith(BP) and RDF + 'ID' in el.attrib:
                props = collections.defaultdict(list)
                for c in el:
                    r = c.get(RDF + 'resource')
                    props[c.tag[len(BP):]].append(r[1:] if r is not None else c.text)
                g[el.attrib[RDF + 'ID']] = (el.tag[len(BP):], dict(props))
                el.clear()
    pkl.write_bytes(pickle.dumps(g))
    return g


class Biopax:
    def __init__(self, g):
        self.g = g
        self.by_stid, self.controls, self.parents = {}, collections.defaultdict(list), collections.defaultdict(list)
        for k, (t, p) in g.items():
            for x in p.get('xref', []):
                xt, xp = g[x]
                if xt == 'UnificationXref' and xp.get('db') == ['Reactome']: self.by_stid.setdefault(xp['id'][0], k)
            for c in p.get('controlled', []): self.controls[c].append(k)
            if t == 'Pathway':
                for c in p.get('pathwayComponent', []): self.parents[c].append(k)
        self.polymers = set()   # stable ids of Reactome polymers, which BioPAX writes without their repeated unit
        self.units = {}         # polymer rdf id -> rdf ids of its repeated units (G2.8b, from the content service)
        self.pubmed = {}
        for t, p in g.values():
            if t == 'PublicationXref' and p.get('db') == ['Pubmed'] and p.get('year'):
                self.pubmed[int(p['id'][0])] = int(p['year'][0])

    def cls(self, k): return self.g[k][0]
    def prop(self, k, name): return self.g[k][1].get(name, [])
    def one(self, k, name, default=''):
        v = (self.prop(k, name) or [None])[0]
        return default if v is None else v

    def label(self, k):
        """The display name; BioPAX leaves it empty on a few objects, which then take their first name."""
        return self.one(k, 'displayName') or self.one(k, 'name') or self.stid(k)

    def xrefs(self, k, kind=None):
        return [(self.one(x, 'db'), self.one(x, 'id')) for x in self.prop(k, 'xref')
                if kind is None or self.cls(x) == kind]

    def stid(self, k):
        return next((i for db, i in self.xrefs(k, 'UnificationXref') if db == 'Reactome'), k)

    def location(self, k):
        loc = self.one(k, 'cellularLocation')
        if not loc: return None
        go = next((i for db, i in self.xrefs(loc, 'UnificationXref') if db == 'GENE ONTOLOGY'), None)
        return (go, self.one(loc, 'term')) if go else None

    def reference(self, k, drugs=True):
        """(curie, label) of a leaf entity's id outside Reactome, or None. `drugs=False`: the probe's ids only."""
        ref = self.one(k, 'entityReference')
        if not ref: return None
        xs = self.xrefs(ref, 'UnificationXref')
        for db, i in [x for x in xs if x[0] in GROUNDED] + [x for x in xs if drugs and x[0] in DRUG]:
            prefix = GROUNDED.get(db) or DRUG[db]
            i = i.split(':', 1)[1] if i.upper().startswith(prefix.upper() + ':') else i
            name = self.one(ref, 'name')
            label = re.sub(r'\s*\[[^\]]*\]$', '', name.split(' ', 1)[1] if name.startswith(db.split()[0] + ':')
                           and ' ' in name else name) or i
            return f'{prefix}:{i}', label
        return None

    def members(self, k): return self.prop(k, 'memberPhysicalEntity')

    def bare(self, k):
        """Reactome's OtherEntity (or polymer): a PhysicalEntity with no id, parts or members."""
        return self.cls(k) == 'PhysicalEntity' and not self.members(k) and not self.reference(k)

    def chebi_classes(self, k):
        """The ChEBI curies Reactome links bare entity k to (G2.8c), all of them, before the veto."""
        if not self.bare(k) or self.stid(k) in self.polymers: return []
        return sorted({f'CHEBI:{i.removeprefix("CHEBI:")}' for db, i in self.xrefs(k, 'RelationshipXref') if db == 'ChEBI'})

    def components(self, k):
        """[(component, count)] of a complex, in file order."""
        n = {self.one(s, 'physicalEntity'): int(float(self.one(s, 'stoichiometricCoefficient', '1')))
             for s in self.prop(k, 'componentStoichiometry')}
        return [(c, n.get(c, 1)) for c in dict.fromkeys(self.prop(k, 'component'))]

    def residues(self, k):
        """[(MOD id, label, position or None)] of a protein's modified residues."""
        out = []
        for f in self.prop(k, 'feature'):
            if self.cls(f) != 'ModificationFeature': continue
            voc = self.one(f, 'modificationType')
            mod = next((i for db, i in self.xrefs(voc, 'UnificationXref') if db == 'MOD'), None) if voc else None
            site = self.one(f, 'featureLocation')
            pos = self.one(site, 'sequencePosition') if site and self.cls(site) == 'SequenceSite' else ''
            out.append((mod, self.one(voc, 'term') if voc else '', int(pos) if pos else None))
        return out

    def range(self, k):
        for f in self.prop(k, 'feature'):
            if self.cls(f) == 'FragmentFeature':
                iv = self.one(f, 'featureLocation')
                b, e = self.one(iv, 'sequenceIntervalBegin'), self.one(iv, 'sequenceIntervalEnd')
                return (int(self.one(b, 'sequencePosition', '0') or 0) if b else None,
                        int(self.one(e, 'sequencePosition', '0') or 0) if e else None)
        return (None, None)

    def stoich(self, rxn):
        return {self.one(s, 'physicalEntity'): int(float(self.one(s, 'stoichiometricCoefficient', '1')))
                for s in self.prop(rxn, 'participantStoichiometry')}

    def sides(self, rxn):
        if self.cls(rxn) == 'TemplateReaction':
            return self.prop(rxn, 'template'), self.prop(rxn, 'product')
        return list(dict.fromkeys(self.prop(rxn, 'left'))), list(dict.fromkeys(self.prop(rxn, 'right')))

    def leaves(self, k, seen=None, units=True):
        """Every entity reachable from k through complex components, set members and (unless `units` is false, for
        the probe's sample from BioPAX alone) polymer units, k included."""
        seen = set() if seen is None else seen
        if k in seen: return seen
        seen.add(k)
        for c in [c for c, _ in self.components(k)] + self.members(k) + (self.units.get(k, []) if units else []):
            self.leaves(c, seen, units)
        return seen

    # --- G2.8b: entities the content service has and BioPAX lacks, grafted in BioPAX's shape --------------------

    def node(self, cls, **props):
        k = f'service{len(self.g)}'
        self.g[k] = (cls, {a: v if isinstance(v, list) else [v] for a, v in props.items()})
        return k

    def graft_entity(self, stid, recs):
        """The rdf id of entity `stid`, grafted from its pinned content service record if BioPAX lacks it."""
        if stid in self.by_stid: return self.by_stid[stid]
        rec = recs[stid]
        parts = [(self.graft_entity(c, recs), n) for c, n in rec.get('components', [])]
        members = [self.graft_entity(m, recs) for m in rec.get('members', [])]
        if rec['class'] in SETS:
            classes = {self.cls(m) for m in members}
            cls = classes.pop() if len(classes) == 1 else 'PhysicalEntity'
        else: cls = SERVICE_CLASS.get(rec['class'], 'PhysicalEntity')
        props = {'displayName': rec['name'], 'xref': self.node('UnificationXref', db='Reactome', id=stid)}
        if rec.get('compartment'):
            go, term = rec['compartment']
            props['cellularLocation'] = self.node('CellularLocationVocabulary', term=term,
                                                  xref=self.node('UnificationXref', db='GENE ONTOLOGY', id=go))
        if rec.get('reference'):
            db, i, name = rec['reference']
            if db == 'UniProt': ref = ('ProteinReference', 'UniProt', i, f'UniProt:{i} {name}')
            elif db == 'ChEBI': ref = ('SmallMoleculeReference', 'ChEBI', f'CHEBI:{i}', f'{name} [ChEBI:{i}]')
            else: ref = ('EntityReference', db, i, name)
            props['entityReference'] = self.node(ref[0], name=ref[3], xref=self.node('UnificationXref', db=ref[1], id=ref[2]))
        site = lambda pos: self.node('SequenceSite', sequencePosition=str(pos))  # noqa: E731
        feats = [self.node('ModificationFeature', featureLocation=site(pos) if pos is not None else [],
                           modificationType=self.node('SequenceModificationVocabulary', term=term,
                                                      xref=self.node('UnificationXref', db='MOD', id=mod)))
                 for mod, term, pos in rec.get('residues', [])]
        if rec.get('range') and None not in rec['range']:
            b, e = rec['range']
            feats.append(self.node('FragmentFeature', featureLocation=self.node(
                'SequenceInterval', sequenceIntervalBegin=site(b), sequenceIntervalEnd=site(e))))
        if feats: props['feature'] = feats
        if parts:
            props['component'] = [c for c, _ in parts]
            props['componentStoichiometry'] = [self.node('Stoichiometry', physicalEntity=c, stoichiometricCoefficient=str(n))
                                               for c, n in parts]
        if members: props['memberPhysicalEntity'] = members
        k = f'service_{stid}'
        self.g[k] = (cls, {a: v if isinstance(v, list) else [v] for a, v in props.items()})
        self.by_stid[stid] = k
        return k

    def graft(self, pin):
        """Graft the pinned polymer units (and what BioPAX lacks of them) in; True if the units changed."""
        units = {self.graft_entity(p, pin['entities']): [self.graft_entity(u, pin['entities']) for u, _ in us]
                 for p, us in pin['units'].items() if us}
        self.polymers |= set(pin['units'])
        changed, self.units = units != self.units, units
        return changed


# --- content service ---------------------------------------------------------------------------------------------

def query_ids(ids):
    body = ','.join(ids).encode()
    req = urllib.request.Request(f'{SERVICE}/query/ids', data=body, method='POST',
                                 headers={'User-Agent': 'biolean-reactome-import', 'Content-Type': 'text/plain'})
    for wait in (2, 5, 15, 40, 90, None):   # the service answers 429 when asked too fast
        try:
            with urllib.request.urlopen(req, timeout=120) as r: return json.load(r)
        except urllib.error.HTTPError as e:
            if e.code == 404: return []
            if e.code != 429 or wait is None: raise
            time.sleep(wait)


@functools.cache
def check_release():
    """Exit unless the content service serves RELEASE; called once before any uncached request."""
    version = bl.get(f'{SERVICE}/database/version').decode().strip()
    if version != RELEASE: sys.exit(f'the content service serves release {version}, not {RELEASE}')


def fetch_records(ids):
    """The content service's record of each stable id, cached per id under the probe's cache."""
    out, todo = {}, []
    for i in ids:
        path = CACHE / 'ids' / f'{i}.json'
        if path.exists(): out[i] = json.loads(path.read_text(encoding='utf-8'))
        else: todo.append(i)
    if todo:
        check_release()
        (CACHE / 'ids').mkdir(parents=True, exist_ok=True)
    for n in range(0, len(todo), 20):
        batch = todo[n:n + 20]
        got = {r['stId']: r for r in query_ids(batch) if 'stId' in r}
        for i in batch:
            rec = got.get(i, {})
            (CACHE / 'ids' / f'{i}.json').write_text(json.dumps(rec), encoding='utf-8'); out[i] = rec
        print(f'content service: {n + len(batch)} of {len(todo)}', file=sys.stderr, end='\r')
        time.sleep(0.5)
    return out


def enhanced(i):
    """The content service's enhanced record of one stable id (it has `inferredFrom`, which query/ids leaves out)."""
    path = CACHE / 'enhanced' / f'{i}.json'
    if not path.exists():
        check_release()
        path.parent.mkdir(parents=True, exist_ok=True)
        path.write_bytes(bl.get(f'{SERVICE}/query/enhanced/{i}')); time.sleep(0.5)
    return json.loads(path.read_text(encoding='utf-8'))


def service_flags(reactions, sets, bare, paperless, offline):
    """The pinned flags BioPAX drops: {reactions: {id: {...}}, sets: {id: [candidate ids]}, classes: {id: class of
    an entity BioPAX writes with no id or parts}, inferred: {...}}."""
    if offline or SERVICE_PIN.exists():
        pin = json.loads(SERVICE_PIN.read_text(encoding='utf-8')) if SERVICE_PIN.exists() else None
        if pin and set(reactions) <= pin['reactions'].keys() and set(sets) <= pin['sets'].keys() \
                and set(bare) <= pin.get('classes', {}).keys(): return pin
        if offline: sys.exit(f'{SERVICE_PIN} lacks some ids; run without --check')
    recs = fetch_records(sorted(set(reactions) | set(sets) | set(bare)))
    out = {'release': RELEASE, 'reactions': {}, 'sets': {}, 'classes': {}, 'inferred': {}}
    for b in sorted(bare): out['classes'][b] = recs[b].get('schemaClass', '')
    stid = lambda x: x.get('stId') if isinstance(x, dict) else None   # noqa: E731
    for r in sorted(reactions):
        rec = recs[r]
        source = []
        if r in paperless and rec.get('isInferred'):   # the reaction a paperless human one was inferred from
            for x in enhanced(r).get('inferredFrom') or []:
                if not isinstance(x, dict): continue
                taxa = [sp['taxId'] for sp in x.get('species') or []
                        if isinstance(sp, dict) and sp.get('displayName') == x.get('speciesName')]
                source.append([x['stId'], x.get('speciesName', ''), taxa[0] if taxa else ''])
        out['reactions'][r] = {
            'type': rec.get('schemaClass', ''),
            'compartments': sorted({f"GO:{c['accession']}" for c in rec.get('compartment') or []
                                    if isinstance(c, dict) and c.get('databaseName') == 'GO'}),
            'requirement': sum(isinstance(x, dict) and x.get('schemaClass') == 'Requirement'
                               for x in rec.get('regulatedBy') or []),
            'inferred_from': sorted(source),
        }
    for s in sorted(sets):
        rec = recs[s]
        out['sets'][s] = sorted(filter(None, map(stid, rec.get('hasCandidate') or []))) \
            if rec.get('schemaClass') == 'CandidateSet' else []
    # papers of the reactions a paperless human reaction was inferred from
    src = sorted({x[0] for r in out['reactions'].values() for x in r['inferred_from']})
    for i, rec in fetch_records(src).items():
        out['inferred'][i] = sorted([x['pubMedIdentifier'], x.get('year', 0)] for x in rec.get('literatureReference') or []
                                    if isinstance(x, dict) and x.get('pubMedIdentifier'))
    for refs in out['inferred'].values():   # the service leaves out a few years; PubMed's issue year then
        for ref in refs:
            if not ref[1]: ref[1] = pubmed_year(ref[0])
    SERVICE_PIN.write_text(json.dumps(out, indent=0, sort_keys=True) + '\n', encoding='utf-8')
    return out


def polymer_pin(polymers, bp, offline):
    """G2.8b: {units: {polymer: [[unit, Reactome's least unit count or None]]}, entities: {stid: record}}, pinned in
    POLYMER_PIN. `entities` holds each unit BioPAX lacks, and its parts BioPAX lacks, as the content service gives them
    (class, name, compartment, reference, range, residues with PSI-MOD and position, components with counts, members);
    a polymer among them brings its own units."""
    pin = json.loads(POLYMER_PIN.read_text(encoding='utf-8')) if POLYMER_PIN.exists() else None
    if pin and set(polymers) <= pin['units'].keys(): return pin
    if offline: sys.exit(f'{POLYMER_PIN} lacks some polymers; run without --check')
    out = {'release': RELEASE, 'units': {}, 'entities': {}}
    todo = sorted(polymers)
    while todo:
        i = todo.pop(0)
        if i in out['units'] or i in out['entities']: continue
        rec = enhanced(i)
        if rec.get('schemaClass') == 'Polymer':
            units = list(dict.fromkeys(u['stId'] for u in rec.get('repeatedUnit') or [] if isinstance(u, dict)))
            out['units'][i] = [[u, rec.get('minUnitCount')] for u in units]
            todo += units
        if i in bp.by_stid: continue
        out['entities'][i] = e = service_entity(rec)
        todo += [c for c, _ in e.get('components', [])] + e.get('members', [])
    POLYMER_PIN.write_text(json.dumps(out, indent=0, sort_keys=True) + '\n', encoding='utf-8')
    return out


def service_entity(rec):
    """The parts of a content service record (query/enhanced) the BioPAX graft needs."""
    sc = rec['schemaClass']
    out = {'class': sc, 'name': (rec.get('name') or [rec['displayName']])[0]}
    comp = [c for c in rec.get('compartment') or [] if isinstance(c, dict) and c.get('databaseName') == 'GO']
    if comp: out['compartment'] = [f"GO:{comp[0]['accession']}", comp[0]['displayName']]
    ref = rec.get('referenceEntity')
    if isinstance(ref, dict): out['reference'] = [ref['databaseName'], ref['identifier'], (ref.get('name') or [''])[0]]
    if sc == 'EntityWithAccessionedSequence':
        out['range'] = [rec.get('startCoordinate'), rec.get('endCoordinate')]
        out['residues'] = []
        for m in rec.get('hasModifiedResidue') or []:
            mod = json.loads(bl.get(f"{SERVICE}/query/{m['dbId']}")).get('psiMod') if isinstance(m, dict) else None
            if mod: out['residues'].append([f"MOD:{mod['identifier']}", (mod.get('name') or [''])[0], m.get('coordinate')])
            time.sleep(0.3)
    stids = {x['dbId']: x['stId'] for k in ('hasComponent', 'hasMember', 'hasCandidate') for x in rec.get(k) or []
             if isinstance(x, dict)}
    ids = lambda k: [stids[x['dbId'] if isinstance(x, dict) else x] for x in rec.get(k) or []]  # noqa: E731
    if sc == 'Complex': out['components'] = [[c, n] for c, n in collections.Counter(ids('hasComponent')).items()]
    if sc in SETS: out['members'] = list(dict.fromkeys(ids('hasMember') + ids('hasCandidate')))
    return out


def pubmed_year(pmid):
    url = f'https://eutils.ncbi.nlm.nih.gov/entrez/eutils/esummary.fcgi?db=pubmed&id={pmid}&retmode=json&tool=biolean'
    doc = json.loads(bl.get(url))['result'][str(pmid)]
    m = re.match(r'(\d{4})', doc.get('sortpubdate') or doc.get('pubdate') or '')
    if not m: sys.exit(f'PubMed gives no year for PMID {pmid}')
    time.sleep(0.4)
    return int(m[1])


def uniprot_lengths(accs, offline):
    """{accession curie: UniProt sequence length}, pinned in LENGTHS; fetches the accessions it lacks. An isoform
    (`P01116-2`) is its own sequence, fetched by search with isoforms included; the isoform an entry displays
    (`P0DTD1-1`) search does not return, so it takes the entry's length. One UniProt has no length for is pinned with
    an empty length and keeps BioPAX's range."""
    pinned = {}
    if LENGTHS.exists():
        with open(LENGTHS, newline='', encoding='utf-8') as f:
            pinned = {r['accession']: int(r['length']) if r['length'] else None for r in csv.DictReader(f, delimiter='\t')}
    todo = sorted({a.removeprefix('UniProtKB:') for a in accs} - pinned.keys())
    if todo:
        if offline: sys.exit(f'{LENGTHS} lacks {len(todo)} accessions; run without --check')
        canon, iso = [a for a in todo if '-' not in a], [a for a in todo if '-' in a]
        urls = [f'{UNIPROT}/accessions?accessions={",".join(canon[n:n + 500])}&fields=accession,length&format=tsv'
                for n in range(0, len(canon), 500)]
        urls += [f'{UNIPROT}/search?query=' + '+OR+'.join(f'accession:{a}' for a in iso[n:n + 20]) +
                 '&includeIsoform=true&fields=accession,length&format=tsv&size=500' for n in range(0, len(iso), 20)]
        for url in urls:
            for line in bl.get(url).decode().splitlines()[1:]:
                acc, n = line.split('\t')
                if acc in todo: pinned[acc] = int(n)
            time.sleep(0.3)
        for a in [a for a in iso if a not in pinned]:
            head, *rows = bl.get(f'{UNIPROT}/{a.split("-")[0]}?fields=accession,length,cc_alternative_products'
                                 '&format=tsv').decode().splitlines()
            if rows and f'IsoId={a}; Sequence=Displayed' in rows[0]: pinned[a] = int(rows[0].split('\t')[1])
        pinned |= {a: None for a in todo if a not in pinned}
        with open(LENGTHS, 'w', newline='', encoding='utf-8') as f:
            f.write('accession\tlength\n' + ''.join(f'{a}\t{n or ""}\n' for a, n in sorted(pinned.items())))
    return {f'UniProtKB:{a}': n for a, n in pinned.items() if n}


def chebi_labels(ids, offline):
    """{ChEBI curie: label} of the classes bare entities are linked to, pinned in CHEBI_LABELS (OLS4); fetches those
    it lacks."""
    pinned = {}
    if CHEBI_LABELS.exists():
        with open(CHEBI_LABELS, newline='', encoding='utf-8') as f:
            pinned = {r['curie']: r['label'] for r in csv.DictReader(f, delimiter='\t')}
    todo = sorted(set(ids) - pinned.keys())
    if todo:
        if offline: sys.exit(f'{CHEBI_LABELS} lacks {len(todo)} ChEBI ids; run without --check')
        for c in todo:
            term = json.loads(bl.get(OLS + c.replace(':', '_')))['_embedded']['terms'][0]
            if term.get('is_obsolete'): sys.exit(f'{c} is obsolete in ChEBI')
            pinned[c] = term['label']; time.sleep(0.2)
        with open(CHEBI_LABELS, 'w', newline='', encoding='utf-8') as f:
            f.write('curie\tlabel\n' + ''.join(f'{c}\t{n}\n' for c, n in sorted(pinned.items())))
    return pinned


# --- the model of one entity -------------------------------------------------------------------------------------

class Model:
    """Lean names, kinds and expressions of the entities, and the claims each one brings."""

    def __init__(self, bp, terms, lengths, candidates, chebi):
        self.bp, self.terms, self.lengths, self.candidates, self.chebi = bp, terms, lengths, candidates, chebi
        self.entities = {}        # rdf id -> (lean name, kind, expression, docstring)
        self.compartments, self.mods, self.functions, self.processes, self.classes = {}, {}, {}, {}, {}

    def kind(self, k):
        """A polymer is a component, like a complex, unless all its units are chemicals (2'-5' oligoadenylate)."""
        bp = self.bp
        if k in bp.units: return 'chemical' if all(self.kind(u) == 'chemical' for u in bp.units[k]) else 'component'
        if any(c.startswith('GO:') for c in chebi_class(bp, k, self.chebi)): return 'component'   # G2.8h: a cell surface
        return SET_KIND[bp.cls(k)] if bp.members(k) else KIND[bp.cls(k)]

    def loc(self, k):
        loc = self.bp.location(k)
        if loc: self.compartments[loc[0]] = loc[1]
        return loc

    def entity(self, k):
        if k in self.entities: return self.entities[k][0]
        bp, kind = self.bp, self.kind(k)
        stid, label = bp.stid(k), bp.label(k)
        name = lean_name(stid)
        ref = None if bp.members(k) or bp.cls(k) == 'Complex' else bp.reference(k)
        form = protein_form(bp, k, self.lengths)
        if bp.cls(k) == 'Complex' and not bp.members(k):
            expr = f'(cplx {lean_str(stid)} {lean_str(label)})'
        elif form:
            expr = form[1]
        elif ref and (bp.cls(k) != 'Protein' or not uniprot(ref)):
            expr = f'(⟨{lean_str(ref[0])}, {lean_str(ref[1])}⟩ : E .{kind})'
        else:
            expr = f'(⟨{lean_str("Reactome:" + stid)}, {lean_str(label)}⟩ : E .{kind})'
            if bp.cls(k) == 'Protein' and not bp.members(k) and any(m for m, _, _ in bp.residues(k)):
                # no accession, or a range end Reactome does not know: the Reactome id names the chain; its residues
                # are still said
                expr = pf.lean_expr(expr, None, [(m, p) for m, _, p in bp.residues(k) if m], lean_name)
        if bp.cls(k) == 'Protein' and not bp.members(k):
            for mod, term, _ in bp.residues(k):
                if mod: self.mods.setdefault(mod, term)
        loc = self.loc(k)
        if loc: expr = f'at_ {expr} {lean_name(loc[0])}'
        self.entities[k] = (name, kind, expr, label)
        return name

    def structure(self, k, claims, candidates, seen):
        """The claims that say what k is made of, depth first: complex parts with counts, set members (candidates
        apart) and the accession a fragment form is a form of."""
        if k in seen: return
        seen.add(k)
        bp, me = self.bp, self.entity(k)
        mk = LETTER[self.kind(k)]
        if bp.members(k):
            cands = set(self.candidates.get(bp.stid(k), []))
            for m in bp.members(k):
                (candidates if bp.stid(m) in cands else claims).append(
                    f'member{LETTER[self.kind(m)]}{mk} {self.entity(m)} {me}')
                self.structure(m, claims, candidates, seen)
        elif bp.cls(k) == 'Complex':
            for c, n in bp.components(k):
                claims.append(f'part{LETTER[self.kind(c)]} {me} {self.entity(c)}')
                if n > 1: claims.append(f'.count {me} {self.entity(c)} {n}')
                self.structure(c, claims, candidates, seen)
        elif k in bp.units:   # G2.8b: a polymer has_part each repeated unit; Reactome's least count is not stated
            for u in bp.units[k]:
                claims.append(f'part{LETTER[self.kind(u)]}{"C" if mk == "C" else ""} {me} {self.entity(u)}')
                self.structure(u, claims, candidates, seen)
        elif bp.cls(k) == 'Protein' and (form_range(bp, k, self.lengths) or range_unknown(bp, k)):
            acc, sym = bp.reference(k)
            claims.append(f'fragmentOf {me} ⟨{lean_str(acc)}, {lean_str(sym)}⟩')
        else:
            for c in chebi_class(bp, k, self.chebi):
                if c.startswith('GO:'):   # G2.8h: a cell surface is a component
                    self.compartments[c] = self.chebi[c]
                    claims.append(f'isClassX {me} {lean_name(c)}')
                else:
                    self.classes[c] = self.chebi[c]
                    claims.append(f'isClass {me} {lean_name(c)}')


# --- one reaction ------------------------------------------------------------------------------------------------

@functools.cache
def bare_classes():
    """{Reactome stable id: (class curie or '', label)} chosen by hand (G2.8h)."""
    with open(BARE_CLASSES, newline='', encoding='utf-8') as f:
        return {r['stid']: (r['class'], r['label']) for r in csv.DictReader(f, delimiter='\t')}


def chebi_class(bp, k, labels):
    """The classes bare entity k is stated to be: the hand-chosen one if there is one (G2.8h), else Reactome's ChEBI
    classes (G2.8c) after the veto: not "molecular entity", and not a DNA class for an entity named as RNA or the
    reverse."""
    if bp.bare(k) and bp.stid(k) in bare_classes():
        c = bare_classes()[bp.stid(k)][0]
        return [c] if c else []
    name = bp.label(k)
    def clash(c):
        lab = labels.get(c, '')
        dna = 'deoxyribonucleic' in lab or 'DNA' in lab
        rna = not dna and ('ribonucleic' in lab or 'RNA' in lab)
        return (dna and 'RNA' in name and 'DNA' not in name) or (rna and 'DNA' in name and 'RNA' not in name)
    return [c for c in bp.chebi_classes(k) if c not in CHEBI_VETO and not clash(c)]


def facts(bp, roots, classes=None):
    """What the entities reachable from `roots` are made of, as the probe's `Facts` counts it. With `classes` (ChEBI
    labels), G2.8c's ids count too: a drug's Guide to Pharmacology id, and a bare entity with a ChEBI class is
    `classed`, not ungrounded, and a polymer is its units (G2.8b). Without, the probe's ids only and no polymer units,
    for the probe's sample from BioPAX alone."""
    f = {'complexes': set(), 'sets': set(), 'polymers': set(), 'residues': set(), 'positions': set(), 'ungrounded': set(),
         'classed': set(),
         'grounded': set(), 'forms': collections.defaultdict(set), 'inner_stoichiometry': False}
    for r in roots:
        for k in bp.leaves(r, units=classes is not None):
            if bp.members(k): f['sets'].add(k); continue
            if k in bp.units and classes is not None: continue   # G2.8b: its units are among the leaves
            if bp.cls(k) == 'Complex':
                f['complexes'].add(k)
                if any(n > 1 for _, n in bp.components(k)): f['inner_stoichiometry'] = True
                continue
            ref = bp.reference(k, drugs=classes is not None)
            if not ref:
                if bp.stid(k) in bp.polymers: f['polymers'].add(bp.label(k))
                elif classes is not None and chebi_class(bp, k, classes): f['classed'].add(bp.label(k))
                else: f['ungrounded'].add(f'{bp.cls(k)}:{bp.label(k)}')
                continue
            f['grounded'].add(ref[0])
            if bp.cls(k) == 'Protein':
                f['forms'][ref[0]].add(bp.range(k))
                for mod, _, pos in bp.residues(k):
                    f['residues'].add((k, mod, pos))
                    if pos is not None: f['positions'].add((k, pos))
    return f


def controllers(bp, rxn):
    """(catalysts, regulators) of a reaction: [(controller, GO function or None)], [(controller, sign)]."""
    cats, regs = [], []
    for c in bp.controls[rxn]:
        for ctl in bp.prop(c, 'controller'):
            if bp.cls(c) == 'Catalysis':
                go = next((i for db, i in bp.xrefs(c, 'RelationshipXref') if db == 'GENE ONTOLOGY'), None)
                cats.append((ctl, go))
            else:
                regs.append((ctl, '.neg' if bp.one(c, 'controlType').startswith('INHIBITION') else '.pos'))
    return cats, regs


def uniprot(ref): return bool(ref) and ref[0].startswith('UniProtKB:')


def range_unknown(bp, k):
    """Reactome writes -1 for a range end it does not know (`PKP1(?-?)`); a form cannot say that."""
    return bp.cls(k) == 'Protein' and any(x is not None and x < 1 for x in bp.range(k))


def form_range(bp, k, lengths):
    """The residue range of protein k's form: BioPAX's, or None when it has none or it is the whole UniProt chain."""
    ref = bp.reference(k)
    return pf.normalise_range(bp.range(k), lengths.get(ref[0])) if uniprot(ref) else None


def protein_form(bp, k, lengths):
    """BioPAX protein k as a protein form (decision D11), as (curie, Lean term), or None if k is not a protein with an
    accession. `lengths` maps an accession curie to its UniProt sequence length, so that the range (1, length) BioPAX
    gives most full-length proteins is dropped. The Lean term uses the helper `form` of
    `BioLean/Examples/ReactomeForms.lean`, and the import's names for PSI-MOD terms."""
    ref = bp.reference(k)
    if bp.cls(k) != 'Protein' or bp.members(k) or not uniprot(ref) or range_unknown(bp, k): return None
    rng = form_range(bp, k, lengths)
    residues = [(mod, pos) for mod, _, pos in bp.residues(k) if mod]
    return (pf.curie(ref[0], rng, residues),
            pf.lean_expr(f'(⟨{lean_str(ref[0])}, {lean_str(ref[1])}⟩ : E .protein)', rng, residues, lean_name))


def is_event(bp, k): return bp.cls(k) in ('Pathway', 'BiochemicalReaction', 'TemplateReaction', 'Degradation')


def reaction(bp, model, rid, row, flags, pmids, terms):
    """Lean source of one reaction, and its row of reactome_stated.tsv."""
    rxn = bp.by_stid[rid]
    left, right = bp.sides(rxn)
    n = bp.stoich(rxn)
    cats, regs = controllers(bp, rxn)
    claims, candidates = [], []
    r = 'r'
    for side, rel, use in ((left, 'in', '.consumes'), (right, 'out', '.produces')):
        for k in side:
            claims.append(f'{rel}{LETTER[model.kind(k)]} {r} {model.entity(k)}')
            if n.get(k, 1) > 1: claims.append(f'{use} {r} {model.entity(k)} {n[k]}')
    fl = flags['reactions'][rid]
    for c in fl['compartments']:
        model.compartments.setdefault(c, terms[c]['name'] if c in terms else c)
        claims.append(f'occursIn {r} {lean_name(c)}')
    functions = []
    for ctl, go in cats:
        claims.append(f'enables{LETTER[model.kind(ctl)]} {model.entity(ctl)} {r}')
        if go and go not in functions:
            functions.append(go); model.functions[go] = terms[go]['name'] if go in terms else go
            claims.append(f'isFunction {r} {lean_name(go)}')
    event_regs = [c for c, _ in regs if is_event(bp, c)]
    for ctl, sign in regs:
        if not is_event(bp, ctl): claims.append(f'.effect {model.entity(ctl)} {sign} (.process {r})')
    pathways = []
    for pw in bp.parents[rxn]:
        pid = bp.stid(pw)
        model.processes[pid] = bp.label(pw)
        claims.append(f'partOf {r} {lean_name(pid)}')
        pathways.append(pid)
        for db, go in bp.xrefs(pw, 'RelationshipXref'):
            if db == 'GENE ONTOLOGY':
                model.processes[go] = terms[go]['name'] if go in terms else go
                claims.append(f'isProcess {lean_name(pid)} {lean_name(go)}')
    seen = set()
    for k in left + right + [c for c, _ in cats] + [c for c, _ in regs if not is_event(bp, c)]:
        model.structure(k, claims, candidates, seen)
    claims = list(dict.fromkeys(claims))
    candidates = [c for c in dict.fromkeys(candidates) if c not in claims]

    own = pmids.get(rid, [])
    papers = [f'ref {p} {bp.pubmed.get(p, 0)}' for p in own]
    source, source_id = 'own' if own else '', ''
    if not own:
        for src, species, taxon in fl['inferred_from']:
            if taxon and flags['inferred'].get(src):
                papers += [f'refFrom {p} {y} {lean_str(src)} ⟨"NCBITaxon:{taxon}", {lean_str(species)}⟩'
                           for p, y in flags['inferred'][src]]
                source, source_id = f'inferred ({species})', src
    papers = list(dict.fromkeys(papers))

    f = facts(bp, left + right + [c for c, _ in cats] + [c for c, _ in regs if not is_event(bp, c)], model.chebi)
    io_f = facts(bp, left + right, model.chebi)
    lost = []
    if any(range_unknown(bp, k) for root in left + right + [c for c, _ in cats] + [c for c, _ in regs if not is_event(bp, c)]
           for k in bp.leaves(root) if not bp.members(k)): lost.append('range end unknown')
    if f['ungrounded']: lost.append('entity without id')
    if f['polymers']: lost.append('polymer unit')
    if fl['requirement']: lost.append('requirement')
    if event_regs: lost.append('regulation by an event')
    verdict = 'none' if not io_f['grounded'] else 'loss' if lost else 'full'
    lean = [f'/-- {rid}: {lean_doc(bp.label(rxn))} -/',
            f'def {lean_name(rid)} : Rx :=',
            f'  let r := rxn {lean_str(rid)} {lean_str(bp.label(rxn))}',
            f'  ⟨r, [{", ".join(papers)}],',
            '   [' + ',\n    '.join(claims) + '],',
            '   [' + ',\n    '.join(candidates) + ']⟩']
    stated = {
        'id': rid, 'type': fl['type'], 'name': bp.label(rxn), 'statements': len(claims) + len(candidates),
        'candidate_statements': len(candidates), 'papers': len(papers), 'paper_source': source or 'none', 'inferred_from': source_id,
        'verdict': verdict, 'lost': '; '.join(lost), 'n_inputs': len(left), 'n_outputs': len(right),
        'catalyst_functions': ' '.join(functions), 'regulators': len(regs), 'pathways': ' '.join(pathways),
        'ungrounded': '; '.join(sorted(f['ungrounded']))[:300],
        'classed': '; '.join(sorted(f['classed']))[:300],
        'polymers': '; '.join(sorted(f['polymers']))[:300],
    }
    return '\n'.join(lean), stated, len(claims) + len(candidates)


# --- first step: the probe's sample from BioPAX alone ------------------------------------------------------------

def sample_row(bp, rid, pmids):
    """The probe's columns for one reaction, from BioPAX alone (no content service)."""
    rxn = bp.by_stid[rid]
    left, right = bp.sides(rxn)
    n = bp.stoich(rxn)
    cats, regs = controllers(bp, rxn)
    roots = left + right + [c for c, _ in cats] + [c for c, _ in regs if not is_event(bp, c)]
    f, io_f = facts(bp, roots), facts(bp, left + right)
    fragments = [acc for acc, forms in f['forms'].items() if len(forms) > 1]
    lost = []
    if f['positions']: lost.append('residue position')
    if fragments: lost.append('fragment')
    if f['ungrounded']: lost.append('entity without id')
    verdict = 'none' if not io_f['grounded'] else 'loss' if lost else 'full'
    comps = {bp.location(k)[1] for k in left + right if bp.location(k)}
    reg_names = sorted('NegativeRegulation' if s == '.neg' else 'PositiveRegulation' for _, s in regs)
    return {
        'id': rid, 'name': bp.label(rxn), 'verdict': verdict, 'lost': '; '.join(lost),
        'n_inputs': len(left), 'n_outputs': len(right),
        'stoichiometry': 'yes' if any(v > 1 for v in n.values()) or f['inner_stoichiometry'] else 'no',
        'compartments': len(comps), 'complexes': len(f['complexes']), 'sets': len(f['sets']),
        'modified_residues': len(f['residues']),
        'catalyst': '; '.join(sorted({go or 'no GO function' for _, go in cats})),
        'regulation': '; '.join(reg_names), 'ungrounded': len(f['ungrounded']),
        'n_pmids': len(pmids.get(rid, [])), 'pmids': ' '.join(map(str, sorted(pmids.get(rid, [])))),
    }


def compare_sample(rows):
    """Per column, how many of the probe's 100 rows the BioPAX rebuild agrees with, and the rows that differ."""
    with open(PROBE, newline='', encoding='utf-8') as f: probe = {r['id']: r for r in csv.DictReader(f, delimiter='\t')}
    def probe_value(p, col):
        if col == 'sets': return int(p['defined_sets']) + int(p['candidate_sets'])
        if col == 'ungrounded': return len([x for x in p['ungrounded'].split('; ') if x])
        if col == 'catalyst': return '; '.join(sorted({x.split(' ')[0] for x in p['catalyst'].split('; ') if x}))
        if col == 'lost': return '; '.join(x for x in p['lost'].split('; ') if x not in ('candidate set', 'requirement'))
        if col == 'verdict': return 'full' if p['verdict'] == 'loss' and not probe_value(p, 'lost') else p['verdict']
        if col == 'regulation':
            return '; '.join(sorted({'Requirement': 'PositiveRegulation'}.get(x, x) for x in p['regulation'].split('; ') if x))
        return p[col]
    cols = ['verdict', 'lost', 'n_inputs', 'n_outputs', 'stoichiometry', 'compartments', 'complexes', 'sets',
            'modified_residues', 'catalyst', 'regulation', 'ungrounded', 'n_pmids', 'pmids']
    out = {}
    for col in cols:
        diff = [r['id'] for r in rows if str(r[col]) != str(probe_value(probe[r['id']], col))]
        out[col] = {'agree': len(rows) - len(diff), 'differ': diff}
    return out


def forms_summary(bp, prots, lengths):
    """How the imported proteins with an accession become forms: ranges dropped as the whole chain, ranges kept."""
    acc = lambda k: bp.reference(k)[0]   # noqa: E731
    with_range = [k for k in prots if bp.range(k) != (None, None)]
    whole = [k for k in with_range if form_range(bp, k, lengths) is None]
    unknown = [k for k in prots if range_unknown(bp, k)]
    forms = {protein_form(bp, k, lengths)[0] for k in prots if k not in unknown}
    invalid = sorted(bp.stid(k) for k in prots if k not in unknown and not pf.valid(
        form_range(bp, k, lengths), [(m, p) for m, _, p in bp.residues(k) if m]))
    past = sorted(bp.stid(k) for k in with_range if k not in unknown and acc(k) in lengths
                  and bp.range(k)[1] > lengths[acc(k)])
    return {'proteins': len(prots), 'accessions': len({acc(k) for k in prots}), 'distinct_forms': len(forms),
            'biopax_range': len(with_range), 'range_is_whole_chain': len(whole),
            'range_kept': len(with_range) - len(whole) - len(unknown), 'range_end_unknown': len(unknown),
            'range_past_uniprot_length': past, 'with_residues': sum(bool(bp.residues(k)) for k in prots),
            'accessions_without_length': sorted({acc(k) for k in prots} - lengths.keys()),
            'residues_not_valid': invalid}


# --- writing -----------------------------------------------------------------------------------------------------

def helpers_module():
    kinds = ['protein', 'chemical', 'component', 'gene']
    lines = [f'import BioLean.Examples.ReactomeForms\n\n/-! # Reactome immune reactions: helpers\n\n{HEADER}\n\n'
             'The probe\'s helpers (`BioLean/Examples/ReactomeProbe.lean`) and the ones the import adds. Relation and '
             'kinds are fixed per helper, so `Rel.accepts` is decided once per helper, not once per statement. -/\n',
             'namespace BioLean.Immune.Reactome\nopen BioLean BioLean.ReactomeProbe\n',
             'export BioLean.ReactomeProbe (E rxn cplx at_ ref inP inC inX inG outP outC outX occursIn partP partC partX',
             '  enablesP enablesX isFunction fragmentOf)',
             '-- a protein form (decision D11): accession, residue range unless the whole chain, PSI-MOD residues',
             'export BioLean.ReactomeForms (form)\n',
             'def outG (r : E .process) (x : E .gene) : Claim := .rel Rel.hasOutput r x',
             'def partG (x : E .component) (p : E .gene) : Claim := .rel Rel.hasPart x p',
             'def enablesC (p : E .chemical) (r : E .process) : Claim := .rel Rel.enables p r',
             'def enablesG (p : E .gene) (r : E .process) : Claim := .rel Rel.enables p r',
             'def partOf (r pathway : E .process) : Claim := .rel Rel.partOf r pathway',
             'def isProcess (pathway go : E .process) : Claim := .rel Rel.isA pathway go',
             '/-- A bare entity Reactome knows only by name ("Antigen", "viral double-stranded RNA") is a member of the',
             'ChEBI class Reactome links it to (G2.8c). -/',
             'def isClass (x c : E .chemical) : Claim := .rel Rel.isA x c',
             '/-- A bare entity that is a part of a cell ("Cell surface") is a member of the GO component class chosen',
             'for it by hand (G2.8h), and is itself a component. -/',
             'def isClassX (x c : E .component) : Claim := .rel Rel.isA x c',
             '/-- A polymer of chemicals (2\'-5\' oligoadenylate, peptidoglycan) has_part its repeated unit (G2.8b); a',
             'polymer of proteins or complexes is a component and uses `partP`, `partX`. -/',
             'def partCC (x u : E .chemical) : Claim := .rel Rel.hasPart x u',
             '/-- A set member: `m is_a s`. A set takes the kind of its members; a mixed set is a component. -/']
    for a in kinds:
        for b in kinds:
            lines.append(f'def member{LETTER[a]}{LETTER[b]} (m : E .{a}) (s : E .{b}) : Claim := .rel Rel.isA m s')
    lines += [
        '',
        '/-- A paper of the reaction Reactome inferred this human one from, in another species: cross-species',
        'evidence, marked with that species. -/',
        'def refFrom (pmid year : Nat) (source : String) (taxon : Entity .taxon) : Evidence :=',
        '  { pmid, year, kind := .review, eco := some "ECO:0000304", taxon := some taxon,',
        '    note := s!"Reactome literature reference of {source}, from which {release} infers the human reaction" }',
        '',
        '/-- A reaction as imported: the probe\'s `Reaction` plus the candidate set members, which Reactome marks as',
        'likely but not shown. They are stated with the same papers as `hypothesis` (weight 0). -/',
        'structure Rx where',
        '  id : E .process',
        '  papers : List Evidence',
        '  claims : List Claim',
        '  candidates : List Claim := []',
        '',
        '/-- A paper as support for a candidate member: kept for provenance, weight 0. -/',
        'def hypothesis (e : Evidence) : Evidence :=',
        '  { e with kind := .hypothesis, note := e.note ++ "; candidate member" }',
        '',
        'def Rx.statements (r : Rx) : List Statement :=',
        '  (r.claims.map (fun c => { id := s!"{r.id.curie}:{c}", text := toString c, claim := c, evidence := r.papers })) ++',
        '  let weak := r.papers.map hypothesis',
        '  r.candidates.map (fun c => { id := s!"{r.id.curie}:candidate:{c}", text := toString c, claim := c, evidence := weak })',
        '',
        'end BioLean.Immune.Reactome', '']
    return '\n'.join(lines)


def terms_module(model):
    out = [f'import BioLean.Lib.Immune.ReactomeHelpers\n\n/-! # Reactome immune reactions: terms\n\n{HEADER}\n\n'
           'GO components (compartments), GO functions (catalysis), Reactome pathways and their GO processes, '
           'PSI-MOD residue kinds (filed as chemicals, as in the probe), and the ChEBI classes of bare entities. -/\n',
           'namespace BioLean.Immune.Reactome\nopen BioLean\n']
    for go, label in sorted(model.compartments.items()):
        out.append(f'def {lean_name(go)} : E .component := ⟨{lean_str(go)}, {lean_str(label)}⟩')
    for go, label in sorted(model.functions.items()):
        out.append(f'def {lean_name(go)} : E .function := ⟨{lean_str(go)}, {lean_str(label)}⟩')
    for i, label in sorted(model.processes.items()):
        curie = i if i.startswith('GO:') else f'Reactome:{i}'
        out.append(f'def {lean_name(i)} : E .process := ⟨{lean_str(curie)}, {lean_str(label)}⟩')
    for mod, label in sorted(model.mods.items()):
        out.append(f'def {lean_name(mod)} : E .chemical := ⟨{lean_str(mod)}, {lean_str(label)}⟩')
    for c, label in sorted(model.classes.items()):
        out.append(f'def {lean_name(c)} : E .chemical := ⟨{lean_str(c)}, {lean_str(label)}⟩')
    out.append('\nend BioLean.Immune.Reactome\n')
    return '\n'.join(out)


def entity_modules(model):
    ents = sorted(model.entities.values(), key=lambda e: e[0])
    mods = []
    for i in range(0, len(ents), ENTITIES_PER_MODULE):
        part = ents[i:i + ENTITIES_PER_MODULE]
        out = [f'import BioLean.Lib.Immune.ReactomeTerms\n\n/-! # Reactome immune reactions: entities, part '
               f'{len(mods) + 1}\n\n{HEADER}\n\n{len(part)} physical entities, each named by its Reactome id. A protein '
               'is a protein form (accession, residue range unless the whole chain, modified residues with positions); '
               'a small molecule or gene with an id outside Reactome is that id; each in its compartment. A complex '
               'or set is its Reactome id. -/\n',
               'namespace BioLean.Immune.Reactome\nopen BioLean\n']
        for name, kind, expr, label in part:
            out.append(f'/-- {lean_doc(label)} -/')
            out.append(f'def {name} : E .{kind} := {expr}')
        out.append('\nend BioLean.Immune.Reactome\n')
        mods.append('\n'.join(out))
    return mods


def reaction_modules(blocks, n_entity_modules):
    """Shards of about STATEMENTS_PER_MODULE statements, each with its own checks."""
    shards, cur, size = [], [], 0
    for rid, src, n, has_paper in blocks:
        if cur and size + n > STATEMENTS_PER_MODULE: shards.append(cur); cur, size = [], 0
        cur.append((rid, src, n, has_paper)); size += n
    if cur: shards.append(cur)
    imports = '\n'.join(f'import BioLean.Lib.Immune.ReactomeEntities{i + 1}' for i in range(n_entity_modules))
    mods = []
    for i, shard in enumerate(shards, 1):
        n_st = sum(n for _, _, n, _ in shard)
        n_paper = sum(h for *_, h in shard)
        out = [f'{imports}\n\n/-! # Reactome immune reactions: part {i}\n\n{HEADER}\n\n{len(shard)} reactions and '
               f'{n_st} statements. -/\n',
               'namespace BioLean.Immune.Reactome\nopen BioLean\nset_option maxRecDepth 4096\n']
        out += [src + '\n' for _, src, _, _ in shard]
        names = [lean_name(rid) for rid, *_ in shard]
        rows = [', '.join(names[j:j + 8]) for j in range(0, len(names), 8)]
        out.append(f'def part{i} : List Rx := [\n  ' + ',\n  '.join(rows) + ']\n')
        out.append(f'def statements{i} : List Statement := part{i}.flatMap Rx.statements\n')
        out.append(f'#guard part{i}.length == {len(shard)}')
        out.append(f'#guard statements{i}.length == {n_st}')
        out.append(f'-- reactions with a paper: every statement carries one, with a nonzero PubMed id')
        out.append(f'#guard (part{i}.filter (!·.papers.isEmpty)).length == {n_paper}')
        out.append(f'#guard part{i}.all fun r => r.papers.all (·.pmid != 0)')
        out.append('\nend BioLean.Immune.Reactome\n')
        mods.append(('\n'.join(out), len(shard), n_st, n_paper))
    return mods


def umbrella(n_parts, n_rx, n_st, n_paper, n_share, population):
    imports = '\n'.join(f'import BioLean.Lib.Immune.ReactomeReactions{i}' for i in range(1, n_parts + 1))
    parts = ' ++ '.join(f'part{i}' for i in range(1, n_parts + 1))
    return f'''{imports}

/-! # Reactome immune reactions: index

{HEADER}

{n_rx} of the {population} reactions of the G2 reactions list (`data/immunology/reactions.tsv`) and their {n_st}
statements. {n_paper} reactions carry at least one paper (their own, or that of the reaction in another species
Reactome inferred them from). G2 reactions share: {n_share} of {population}, leaving out the reactions none of whose
inputs or outputs has an id outside Reactome. What is lost per reaction is in `data/immunology/reactome_stated.tsv`. -/

namespace BioLean.Immune.Reactome
open BioLean

def reactions : List Rx := {parts}

def statements : List Statement := reactions.flatMap Rx.statements

#guard reactions.length == {n_rx}
#guard statements.length == {n_st}
#guard (reactions.filter (!·.papers.isEmpty)).length == {n_paper}

end BioLean.Immune.Reactome
'''


def process_rows(bp, rows, flags, pmids):
    """The rows of reactome_processes.tsv (task G2.19a), in the columns of import_cl's cells_processes.tsv: one per GO
    process and pathway that a reaction with a paper states with `isProcess pathway GO` (the pathway's GO xref), its
    papers the reactions'. Species is human for the reaction's own papers, else the species its papers are inferred
    from; `import_go.py` counts a process of the G2 list as stated when a row has a paper and is not mouse."""
    out = collections.defaultdict(set)
    for row in rows:
        rid = row['id']
        rxn = bp.by_stid[rid]
        own = pmids.get(rid, [])
        if own: papers = {('human', p) for p in own}
        else:
            papers = {(species, p) for src, species, taxon in flags['reactions'][rid]['inferred_from']
                      if taxon and flags['inferred'].get(src) for p, _ in flags['inferred'][src]}
        for pw in bp.parents[rxn]:
            for db, go in bp.xrefs(pw, 'RelationshipXref'):
                if db != 'GENE ONTOLOGY': continue
                for sp, p in papers: out[(go, bp.stid(pw), 'pathway', 'is_a', sp)].add(p)
                if not papers: out[(go, bp.stid(pw), 'pathway', 'is_a', 'human')]
    return tsv([dict(zip(['process', 'subject', 'route', 'relation', 'species', 'papers'], (*k, '|'.join(map(str, sorted(v))))))
                for k, v in sorted(out.items())], ['process', 'subject', 'route', 'relation', 'species', 'papers'])


def tsv(rows, cols):
    buf = io.StringIO()
    w = csv.DictWriter(buf, cols, delimiter='\t', lineterminator='\n'); w.writeheader(); w.writerows(rows)
    return buf.getvalue()


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument('--check', action='store_true')
    ap.add_argument('--limit', type=int)
    a = ap.parse_args()
    offline = a.check

    bp = Biopax(load_biopax(offline))
    with open(DATA / 'reactions.tsv', newline='', encoding='utf-8') as f:
        population = [r for r in csv.DictReader(f, delimiter='\t')]
    rows = population[:a.limit] if a.limit else population
    pmids = collections.defaultdict(list)
    with open(bl.fetch('reactome_pmids'), encoding='utf-8') as f:
        for line in f:
            rid, _, pmid = line.rstrip('\n').partition('\t')
            if pmid.strip().isdigit(): pmids[rid].append(int(pmid))
    pmids = {k: sorted(set(v)) for k, v in pmids.items()}
    missing = [r['id'] for r in population if r['id'] not in bp.by_stid]
    if missing: sys.exit(f'{len(missing)} reactions are not in BioPAX: {missing[:5]}')
    terms, _, _, _ = bl.ontology(bl.fetch('go'))

    # first step: the probe's 100, rebuilt from BioPAX alone
    with open(PROBE, newline='', encoding='utf-8') as f: probe_ids = [r['id'] for r in csv.DictReader(f, delimiter='\t')]
    sample = [sample_row(bp, rid, pmids) for rid in probe_ids]
    comparison = compare_sample(sample)

    rxns = [bp.by_stid[r['id']] for r in rows]
    roots = lambda rxn: [c for c in sum(bp.sides(rxn), []) + [c for c, _ in sum(controllers(bp, rxn), [])]  # noqa: E731
                         if not is_event(bp, c)]
    while True:   # polymer units (G2.8b) bring new leaves, which may be sets, bare entities or polymers themselves
        leaves = {k for rxn in rxns for c in roots(rxn) for k in bp.leaves(c)}
        sets = sorted({bp.stid(k) for k in leaves if bp.members(k)})
        bare = sorted({bp.stid(k) for k in leaves if bp.bare(k)})
        flags = service_flags([r['id'] for r in rows], sets, bare, {r['id'] for r in rows if not pmids.get(r['id'])},
                              offline)
        pin = polymer_pin({i for i, c in flags['classes'].items() if c == 'Polymer'}, bp, offline)
        if not bp.graft(pin): break
    prots = {k for k in leaves if bp.cls(k) == 'Protein' and not bp.members(k) and uniprot(bp.reference(k))}
    lengths = uniprot_lengths({bp.reference(k)[0] for k in prots}, offline)
    chebi = chebi_labels({c for k in leaves for c in bp.chebi_classes(k)}, offline)
    chebi.update({c: label for c, label in bare_classes().values() if c})   # G2.8h: labels of the hand-chosen classes
    model = Model(bp, terms, lengths, flags['sets'], chebi)
    blocks, stated = [], []
    for row in rows:
        src, st, n = reaction(bp, model, row['id'], row, flags, pmids, terms)
        blocks.append((row['id'], src, n, st['papers'] > 0)); stated.append(st)

    files = {OUT_LEAN / 'ReactomeHelpers.lean': helpers_module(), OUT_LEAN / 'ReactomeTerms.lean': terms_module(model)}
    ents = entity_modules(model)
    for i, src in enumerate(ents, 1): files[OUT_LEAN / f'ReactomeEntities{i}.lean'] = src
    shards = reaction_modules(blocks, len(ents))
    for i, (src, *_) in enumerate(shards, 1): files[OUT_LEAN / f'ReactomeReactions{i}.lean'] = src
    n_st = sum(s[2] for s in shards)
    n_paper = sum(st['papers'] > 0 for st in stated)
    # G2 reactions share: stated (an input or output with an id outside Reactome) with at least one paper
    n_share = sum(st['papers'] > 0 and st['verdict'] != 'none' for st in stated)
    n_own = sum(st['paper_source'] == 'own' and st['verdict'] != 'none' for st in stated)
    n_full = sum(st['papers'] > 0 and st['verdict'] == 'full' for st in stated)
    n_full_class = sum(st['papers'] > 0 and st['verdict'] == 'full' and bool(st['classed']) for st in stated)
    files[OUT_LEAN / 'Reactome.lean'] = umbrella(len(shards), len(rows), n_st, n_paper, n_share, len(population))
    cols = list(stated[0])
    files[STATED] = tsv(stated, cols)
    files[PROCESSES] = process_rows(bp, rows, flags, pmids)
    files[SAMPLE] = tsv(sample, list(sample[0]))
    c = collections.Counter
    lost = c(x for s in stated for x in s['lost'].split('; ') if x)
    summary = {
        'reactome_release': RELEASE, 'biopax_sha256': BIOPAX_SHA256, 'population': len(population),
        'imported': len(rows), 'statements': n_st,
        'candidate_statements': sum(s['candidate_statements'] for s in stated),
        'modules': {'entities': len(ents), 'reactions': len(shards), 'entities_defined': len(model.entities)},
        'reactions_share': {
            'stated_with_paper': n_share, 'of': len(population), 'percent': round(100 * n_share / len(population), 1),
            'own_human_paper_only': n_own, 'own_percent': round(100 * n_own / len(population), 1),
            'stated_in_full_with_paper': n_full, 'full_percent': round(100 * n_full / len(population), 1),
            'in_full_with_a_chebi_class': n_full_class,
            'with_any_paper': n_paper},
        'paper_source': dict(c(s['paper_source'] for s in stated).most_common()),
        'verdict': dict(sorted(c(s['verdict'] for s in stated).items())),
        'verdict_with_paper': dict(sorted(c(s['verdict'] for s in stated if s['papers']).items())),
        'lost': dict(lost.most_common()),
        'lost_only': dict(c(s['lost'] for s in stated if s['verdict'] == 'loss' and '; ' not in s['lost']).most_common()),
        'protein_forms': forms_summary(bp, prots, lengths),
        'polymers': {'polymers': len(pin['units']), 'with_a_unit': sum(bool(u) for u in pin['units'].values()),
                     'units': len({u for us in pin['units'].values() for u, _ in us}),
                     'units_biopax_lacks': len({u for us in pin['units'].values() for u, _ in us} & pin['entities'].keys()),
                     'entities_from_the_content_service': len(pin['entities'])},
        'paper_years_missing': sorted({p for r in rows for p in pmids.get(r['id'], []) if p not in bp.pubmed}),
        'probe_sample_from_biopax': {k: {'agree': v['agree'], 'differ': v['differ']} for k, v in comparison.items()},
    }
    files[SUMMARY] = json.dumps(summary, indent=1) + '\n'

    if a.check:
        bad = [str(p.relative_to(ROOT)) for p, t in files.items() if not p.exists() or p.read_text(encoding='utf-8') != t]
        stale = [str(p.relative_to(ROOT)) for p in OUT_LEAN.glob('Reactome[ER]*[0-9].lean') if p not in files]
        if bad or stale: sys.exit(f'differs from a fresh run: {", ".join(bad + stale)}')
    else:
        for p in OUT_LEAN.glob('Reactome[ER]*[0-9].lean'):
            if p not in files: p.unlink()
        for p, t in files.items(): p.write_text(t, encoding='utf-8')
    print(json.dumps({k: v for k, v in summary.items() if k not in ('probe_sample_from_biopax', 'paper_years_missing')},
                     indent=1))
    print('probe sample from BioPAX, rows agreeing of 100:',
          {k: v['agree'] for k, v in comparison.items()})


if __name__ == '__main__':
    main()
