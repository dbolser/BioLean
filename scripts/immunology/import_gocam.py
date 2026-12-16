"""Import the asserted edges of human GO-CAM models into Lean (task G2.5; pilot I5, docs/research/sources-2026-12.md).

Source: the GO-CAM models of GO release 2026-08-05 (`products/json/noctua-models-json.tgz`, sha256 pinned below). A
model is used when it is in production, its `in_taxon` is human (NCBITaxon:9606) and one of its individuals is an
item of the G2 lists (`data/immunology/`: a cell, process or gene product). The I5 pilot is the human T cell receptor
signalling model, `gomodel:685de18700002961`, also emitted on its own.

A GO-CAM model states facts about individuals: this kinase activity, enabled by LCK, occurs in this plasma membrane,
part of this CD4 T cell. Each asserted edge is lifted to a class-level claim the way GO's own GPAD export reads it
(an activity is named by its enabler):

  A enabled_by P                       P enables MF(A)
  A part_of BP           (A enabled)   P involved_in BP                      (RO chain: enables o part_of)
  A occurs_in X          (A enabled)   P enables MF(A) in context X          (X a component, cell or anatomy, with
                                                                              the part_of edges above X as context)
  A has_input / has_output X           P enables MF(A) with input / output X (the class MF and has_input X)
  A -[signed causal]-> B               P has a +/- effect on the activity of Q, B's enabler (or of MF(B), or on BP(B))
  C -[small molecule activator / inhibitor of]-> B   chemical C has a +/- effect on B, as above
  complex has_part P                   complex has_part P

where A, B are molecular-function individuals, P, Q their enablers and C a chemical. Signed causal relations: directly,
indirectly or plainly positively or negatively regulates, and causally upstream of with a positive or negative effect;
the effect claim keeps the sign and drops which of these it was. Every other edge is left out and counted by relation
(unsigned causal edges, provides input for, located_in, happens_during, BP part_of BP, ...): an instance-level process
parthood does not lift to "every such process is part of one".

Evidence: each edge's own evidence individuals, one item each, with the ECO class (kind from
`biolean.evidence.lookup`) and the reference: a PMID, or a GO_REF, DOI or Reactome id with paper id 0. A statement is
kept only when at least one item cites a PMID; edges with none are dropped and counted. A context statement takes the
evidence of its occurs_in edge and of the part_of edges it follows. Statements with the same claim are merged.

Functions of the G2 cells (task G2.17): an activity or process that occurs_in a CL cell, directly or through part_of
edges, gives `cell capable_of MF` or `cell capable_of BP` with the evidence of those edges; `import_cl.py` adds them to
the cells (`cell_functions` below), as it adds GO annotation functions (G2.14).

PMID years are pinned in data/immunology/gocam_pmid_years.tsv (PubMed, fetched once; `--check` is offline).
Standard library plus `biolean.evidence`.

Usage: uv run python scripts/immunology/import_gocam.py [--check]
"""
import argparse, collections, csv, functools, hashlib, io, json, os, pathlib, re, sys, tarfile, tempfile

ROOT = pathlib.Path(__file__).parents[2]
sys.path.insert(0, str(pathlib.Path(__file__).parent))
sys.path.insert(0, str(ROOT))
import build_lists as bl  # noqa: E402
import import_go  # noqa: E402
from biolean.evidence import lookup  # noqa: E402

URL = f'https://release.geneontology.org/{bl.GO_RELEASE}/products/json/noctua-models-json.tgz'
SHA256 = '7a6999245e9265f2167d6e47c7565adb17433ad26611f1a877dc79564279523b'
PILOT = 'gomodel:685de18700002961'  # T cell receptor signaling (Human), source survey I5
DATA = ROOT / 'data' / 'immunology'
YEARS = DATA / 'gocam_pmid_years.tsv'
OUT_TSV = DATA / 'gocam_models.tsv'
OUT_PROCESSES = DATA / 'gocam_processes.tsv'  # G2.19a: read by import_go.py
OUT_LEAN = ROOT / 'BioLean' / 'Lib' / 'Immune'
MODULE = 5000  # statements per module (docs/c1-scale-test.md)
LITERAL = 500  # statements per list literal: 2,000 of these exceed Lean's default recursion depth

MF, BP, CC = 'GO:0003674', 'GO:0008150', 'GO:0005575'
ENABLED_BY, PART_OF, HAS_PART, OCCURS_IN = 'RO:0002333', 'BFO:0000050', 'BFO:0000051', 'BFO:0000066'
HAS_INPUT, HAS_OUTPUT = 'RO:0002233', 'RO:0002234'
SIGNED = {'RO:0002629': 'pos', 'RO:0002630': 'neg', 'RO:0002407': 'pos', 'RO:0002409': 'neg',
          'RO:0002213': 'pos', 'RO:0002212': 'neg', 'RO:0002304': 'pos', 'RO:0002305': 'neg'}
CHEM_SIGNED = {'RO:0012005': 'pos', 'RO:0012006': 'neg'}  # is small molecule activator / inhibitor of
PREFIX_KIND = {'UniProtKB': 'protein', 'CHEBI': 'chemical', 'RNAcentral': 'chemical', 'ComplexPortal': 'component',
               'CL': 'cellType', 'UBERON': 'anatomy'}
SUFFIX = {'protein': 'P', 'chemical': 'C', 'component': 'X', 'function': 'F', 'process': 'B'}
CTX = ('component', 'cellType', 'anatomy')  # context slots, from an occurs_in filler and the part_of edges above it


def fetch(check=False):
    path = bl.CACHE / hashlib.sha256(URL.encode()).hexdigest()[:12] / 'noctua-models-json.tgz'
    if not path.exists():
        if check: sys.exit(f'{URL} is not cached; run without --check once')
        path.parent.mkdir(parents=True, exist_ok=True)
        print(f'downloading {URL}', file=sys.stderr)
        fd, tmp = tempfile.mkstemp(dir=path.parent, suffix='.part')
        try:
            with os.fdopen(fd, 'wb') as f: f.write(bl.get(URL))
            os.replace(tmp, path)
        finally:
            if os.path.exists(tmp): os.remove(tmp)
    if bl.sha256(path) != SHA256: sys.exit(f'{path}: sha256 differs from the pinned GO-CAM archive')
    return path


DROPPED_ITEMS = collections.Counter()  # evidence items whose ECO class is not evidence (ND) or not in the table


@functools.cache
def usable(eco):
    try: return eco is not None and not lookup(eco).dropped
    except KeyError: return False


def annotations(x):
    out = collections.defaultdict(list)
    for a in x.get('annotations', []): out[a['key']].append(a['value'])
    return out


def immune_ids():
    ids = set()
    for name in ('cells', 'processes', 'genes'):
        with open(DATA / f'{name}.tsv', newline='', encoding='utf-8') as f:
            ids |= {r['id'] for r in csv.DictReader(f, delimiter='\t')}
    return ids


@functools.cache
def human_models(check=False):
    """{model id: (title, json)} of the production human models; and the count of all models in the archive."""
    out, n = {}, 0
    with tarfile.open(fetch(check)) as t:
        for m in t:
            if not m.name.endswith('.json'): continue
            n += 1
            d = json.load(t.extractfile(m))
            a = annotations(d)
            taxa = a.get('https://w3id.org/biolink/vocab/in_taxon', []) + a.get('in_taxon', [])
            if 'production' in a.get('state', []) and any(x.endswith(('NCBITaxon:9606', 'NCBITaxon_9606')) for x in taxa):
                out[d['id']] = (' '.join((a.get('title') or [''])[0].split()), d)
    return dict(sorted(out.items())), n


def origin(mid):
    m = mid.split(':', 1)[1]
    if m.startswith('R-HSA-'): return 'Reactome'
    if m.startswith('SYNGO'): return 'SynGO'
    if '_' in m: return m.split('_')[0]
    return 'curated'


class Model:
    """One model's individuals and asserted facts."""

    def __init__(self, mid, d):
        self.id, self.cls, self.root, self.label = mid, {}, {}, {}
        for i in d['individuals']:
            cls = [t for t in i.get('type', []) if t.get('type') == 'class']
            if len(cls) == 1:  # a class expression (complement, union) or several types: left out
                self.cls[i['id']], self.label[i['id']] = cls[0]['id'], cls[0].get('label', '')
            self.root[i['id']] = {t.get('id') for t in i.get('root-type', [])}
        self.evid = {}
        for i in d['individuals']:
            a = annotations(i)
            self.evid[i['id']] = (self.cls.get(i['id']), [s.strip() for s in a.get('source', [])])
        self.facts = [f for f in d.get('facts', [])]
        self.out = collections.defaultdict(list)
        for f in self.facts: self.out[f['subject']].append(f)
        self.enablers = collections.defaultdict(list)
        for f in self.facts:
            if f['property'] == ENABLED_BY and self.kind(f['object']) in ('protein', 'chemical', 'component'):
                self.enablers[f['subject']].append(f['object'])

    def evidence(self, f):
        """[(eco, reference)] of one fact: one item per reference of each evidence individual."""
        items = []
        for a in f.get('annotations', []):
            if a['key'] != 'evidence' or a['value'] not in self.evid: continue
            eco, refs = self.evid[a['value']]
            if not usable(eco): DROPPED_ITEMS[eco] += 1; continue
            for r in refs or ['']:
                items.append((eco, r))
        return items

    def kind(self, i):
        c, root = self.cls.get(i), self.root.get(i, set())
        if c is None: return None
        if c.startswith('GO:'):
            return 'function' if MF in root else 'process' if BP in root else 'component' if CC in root else None
        return PREFIX_KIND.get(c.split(':')[0])

    def context(self, x, depth=0):
        """(ctx {slot: individual}, facts used) of an occurs_in filler: its own slot and the part_of edges above it."""
        k = self.kind(x)
        if k not in CTX: return None, []
        ctx, used = {k: x}, []
        cur = x
        for _ in range(6):
            nxt = [f for f in self.out[cur] if f['property'] == PART_OF and self.kind(f['object']) in CTX]
            if not nxt: break
            f = nxt[0]
            k2 = self.kind(f['object'])
            if k2 in ctx: break  # a second filler for one slot: stop, keep the nearer one
            ctx[k2], cur = f['object'], f['object']
            used.append(f)
        return ctx, used


KNOWN = set()  # PMIDs PubMed knows (set by `known_pmids`); a PMID it does not know is a typo, not a paper


def pmid(ref):
    ref = ref.strip()
    return int(ref[5:]) if ref.startswith('PMID:') and ref[5:].isdigit() else None


def paper(items): return any(pmid(r) in KNOWN for _, r in items)


def known_pmids(models, check):
    """Pin the year of every PMID the models cite; fill KNOWN with those PubMed knows. Returns the years."""
    pm = {pmid(r) for _, d in models.values() for i in d['individuals'] for r in annotations(i).get('source', [])}
    years = import_go.years(sorted(pm - {None}), check, YEARS, unknown_ok=True)
    KNOWN.clear()
    KNOWN.update(p for p in pm if years.get(p))
    return years


def flatten(m):
    """Statements of one model: [(key, items, edges)], cell functions [(cell, term, kind, items)], and counters.
    key: (shape, subject, subject kind, object, object kind, extra); `edges` are the asserted facts it rests on."""
    st, cellfn, left, edges = [], [], collections.Counter(), collections.Counter()
    for f in m.facts:
        p, s, o = f['property'], f['subject'], f['object']
        ks, ko = m.kind(s), m.kind(o)
        items = m.evidence(f)
        out = []
        if p == ENABLED_BY and ks == 'function' and ko in ('protein', 'chemical', 'component'):
            out.append((('enables', m.cls[o], ko, m.cls[s], 'function', ()), items))
        elif p == PART_OF and ks == 'function' and ko == 'process':
            out += [(('involvedIn', m.cls[e], m.kind(e), m.cls[o], 'process', ()), items) for e in m.enablers[s]]
            if not m.enablers[s]: left['part_of a process, activity with no enabler'] += 1; continue
        elif p == OCCURS_IN and ks in ('function', 'process'):
            ctx, used = m.context(o)
            if ctx is None: left[f'occurs_in a {ko or m.cls.get(o, "?").split(":")[0]}'] += 1; continue
            chain = items + [it for g in used for it in m.evidence(g)]
            if 'cellType' in ctx: cellfn.append((m.cls[ctx['cellType']], m.cls[s], ks, chain))
            c = tuple((k, m.cls[ctx[k]]) for k in CTX if k in ctx)
            if ks == 'function':
                out += [(('enables', m.cls[e], m.kind(e), m.cls[s], 'function', (('ctx', c),)), chain)
                        for e in m.enablers[s]]
            if not out:
                left['occurs_in, process' if ks == 'process' else 'occurs_in, activity with no enabler'] += 1
                if 'cellType' in ctx: edges['cell function only' + ('' if paper(chain) else ', no paper')] += 1
                continue
        elif p in (HAS_INPUT, HAS_OUTPUT) and ks == 'function' and ko in ('protein', 'chemical', 'component'):
            io_ = 'in' if p == HAS_INPUT else 'out'
            out += [(('enables', m.cls[e], m.kind(e), m.cls[s], 'function', ((io_, m.cls[o], ko),)), items)
                    for e in m.enablers[s]]
            if not m.enablers[s]: left[f'has_{io_}put, activity with no enabler'] += 1; continue
        elif p in SIGNED and ks == 'function' and ko in ('function', 'process'):
            agents = [(m.cls[e], m.kind(e)) for e in m.enablers[s]] or [(m.cls[s], 'function')]
            tgt = [(m.cls[q], 'protein') for q in m.enablers[o] if m.kind(q) == 'protein'] if ko == 'function' else []
            tgt = tgt or [(m.cls[o], ko)]
            out += [(('effect', a, ka, t, kt, (SIGNED[p],)), items) for a, ka in agents for t, kt in tgt]
        elif p in CHEM_SIGNED and ks == 'chemical' and ko == 'function':
            tgt = [(m.cls[q], 'protein') for q in m.enablers[o] if m.kind(q) == 'protein'] or [(m.cls[o], 'function')]
            out += [(('effect', m.cls[s], 'chemical', t, kt, (CHEM_SIGNED[p],)), items) for t, kt in tgt]
        elif p == HAS_PART and ks == 'component' and ko in ('protein', 'chemical', 'component'):
            out.append((('hasPart', m.cls[s], 'component', m.cls[o], ko, ()), items))
        else:
            if p == PART_OF and ks == 'component' and ko in CTX: left['part_of a cell, anatomy or component (as context only)'] += 1
            else: left[f'{p} ({ks or m.cls.get(s, "?").split(":")[0]} to {ko or m.cls.get(o, "?").split(":")[0]})'] += 1
            continue
        edges['compiled' if any(paper(it) for _, it in out) else 'no paper'] += 1
        st += [(k, it) for k, it in out]
    return st, cellfn, left, edges


def labels(models):
    lab = {}
    for _, d in models.values():
        for i in d['individuals']:
            for t in i.get('type', []):
                if t.get('type') == 'class' and t.get('label'): lab.setdefault(t['id'], t['label'])
    return lab


def collect(models):
    """Merged statements {key: {(eco, ref, model)}}, cell functions, per-model rows and counters."""
    merged, cellfn = collections.defaultdict(set), collections.defaultdict(lambda: collections.defaultdict(set))
    left, edges, rows, dropped = collections.Counter(), collections.Counter(), [], collections.Counter()
    for mid, (title, d) in models.items():
        m = Model(mid, d)
        st, cf, lf, ed = flatten(m)
        left += lf
        kept = 0
        short = mid.split(':', 1)[1]
        for key, items in st:
            if not paper(items): dropped[key[0]] += 1; continue
            kept += 1
            merged[key] |= {(eco, ref, short) for eco, ref in items}
        for cell, term, k, items in cf:
            if paper(items): cellfn[cell][(term, k)] |= {(eco, ref, short) for eco, ref in items}
        n_pm = sum(1 for f in m.facts for _, r in m.evidence(f) if r.startswith('PMID:'))
        rows.append([mid, origin(mid), title, len(m.facts), n_pm, len(st), kept])
        edges += ed
    return merged, cellfn, left, edges, rows, dropped


def lean_name(curie): return re.sub(r'\W', '_', curie)


def lean_str(s): return '"' + s.replace('\\', '\\\\').replace('"', '\\"') + '"'


def eco_name(eco): return 'e' + eco.split(':')[1]


def ev_code(items, years):
    """Lean evidence items, PMIDs first; refs that are not PMIDs keep paper id 0 and name the reference."""
    def one(eco, ref, mdl):
        p = pmid(ref.strip())
        if p in KNOWN:
            return (0, p, f'{eco_name(eco)} {p} {years[p]} "" {lean_str(mdl)}')
        return (1, 0, f'{eco_name(eco)} 0 0 {lean_str(ref)} {lean_str(mdl)}')
    return [x[2] for x in sorted(one(*i) for i in items)]


def term_code(curie, kind, extra):
    """The Lean entity of a statement's object: the term, refined by its context or input."""
    t = lean_name(curie)
    for e in extra:
        if e[0] == 'ctx':
            fields = ', '.join(f'{k} := {lean_name(v)}' for k, v in e[1])
            t = f'({t}.inCtx {{ {fields} }})'
        elif e[0] in ('in', 'out'):
            t = f'({e[0]}put{SUFFIX[e[2]]} {t} {lean_name(e[1])})'
    return t


def stmt_code(key, ev):
    shape, s, ks, o, ko, extra = key
    evs = ',\n     '.join(ev)
    if shape == 'effect':
        return f'eff{SUFFIX[ks]}{SUFFIX[ko]} {lean_name(s)} .{extra[0]} {lean_name(o)}\n    [{evs}]'
    suffix = SUFFIX[ko if shape == 'hasPart' else ks]
    return f'{shape}{suffix} {lean_name(s)} {term_code(o, ko, extra)}\n    [{evs}]'


def entities_of(keys, cellfn):
    ents = {}
    for shape, s, ks, o, ko, extra in keys:
        ents[s], ents[o] = ks, ko
        if shape == 'effect': continue  # extra is the sign
        for e in extra:
            if e[0] == 'ctx': ents.update({v: k for k, v in e[1]})
            else: ents[e[1]] = e[2]
    return ents


HEAD = f'''Generated by `scripts/immunology/import_gocam.py` from the GO-CAM models of GO release {bl.GO_RELEASE}
(`noctua-models-json.tgz`, sha256 {SHA256[:12]}). Do not edit.'''


def emit_entities(ents, lab):
    out = io.StringIO()
    out.write(f'import BioLean.Evidence\nimport BioLean.Context\n\n/-! # GO-CAM human models: entities\n\n{HEAD}\n\n'
              f'The {len(ents)} terms the imported statements name, labels as the models give them. -/\n\n'
              'namespace BioLean.Immune.GOCAM\nopen BioLean\n\n')
    for c in sorted(ents):
        out.write(f'def {lean_name(c)} : Entity .{ents[c]} := ⟨{lean_str(c)}, {lean_str(lab.get(c, c))}⟩\n')
    out.write('\nend BioLean.Immune.GOCAM\n')
    return out.getvalue()


def emit_helpers(ecos):
    out = io.StringIO()
    out.write(f'''import BioLean.Lib.Immune.GOCAMEntities

/-! # GO-CAM human models: helpers

{HEAD}

One evidence maker per ECO class: the paper (0 for a GO_REF, DOI or Reactome reference, which the note names), its
year, the kind from `data/evidence/evidence_codes.tsv`, and the model. One statement maker per shape and kinds, so
`Rel.accepts` and `Target.activity`'s kind check are decided once per helper, not once per statement. -/

namespace BioLean.Immune.GOCAM
open BioLean

def release : String := "GO-CAM, GO release {bl.GO_RELEASE}"

''')
    for eco in sorted(ecos):
        e = lookup(eco)
        out.write(f'/-- {eco}: {e.eco_label}. -/\n'
                  f'def {eco_name(eco)} (pmid year : Nat) (ref m : String) : Evidence :=\n'
                  f'  {{ pmid, year, kind := {e.lean_kind}, eco := some {lean_str(e.eco_id)},\n'
                  f'    note := s!"gomodel:{{m}} {{ref}}, {{release}}" }}\n\n')
    out.write('''def stmt (c : Claim) (ev : List Evidence) : Statement :=
  { id := s!"GOCAM:{c}", text := toString c, claim := c, evidence := ev }

abbrev E := Entity
def enablesP (a : E .protein) (b : E .function) := stmt (.rel Rel.enables a b)
def enablesC (a : E .chemical) (b : E .function) := stmt (.rel Rel.enables a b)
def enablesX (a : E .component) (b : E .function) := stmt (.rel Rel.enables a b)
def involvedInP (a : E .protein) (b : E .process) := stmt (.rel Rel.involvedIn a b)
def involvedInC (a : E .chemical) (b : E .process) := stmt (.rel Rel.involvedIn a b)
def involvedInX (a : E .component) (b : E .process) := stmt (.rel Rel.involvedIn a b)
def hasPartX (a : E .component) (b : E .component) := stmt (.rel Rel.hasPart a b)
def hasPartP (a : E .component) (b : E .protein) := stmt (.rel Rel.hasPart a b)
def hasPartC (a : E .component) (b : E .chemical) := stmt (.rel Rel.hasPart a b)
def inputP (f : E .function) (x : E .protein) : E .function := f.refine Rel.hasInput x
def inputC (f : E .function) (x : E .chemical) : E .function := f.refine Rel.hasInput x
def inputX (f : E .function) (x : E .component) : E .function := f.refine Rel.hasInput x
def outputP (f : E .function) (x : E .protein) : E .function := f.refine Rel.hasOutput x
def outputC (f : E .function) (x : E .chemical) : E .function := f.refine Rel.hasOutput x
def outputX (f : E .function) (x : E .component) : E .function := f.refine Rel.hasOutput x
''')
    for ka, a in SUFFIX.items():
        if ka == 'process': continue
        out.write(f'def eff{a}P (a : E .{ka}) (s : Sign) (b : E .protein) := stmt (.effect a s (.activity b))\n')
        out.write(f'def eff{a}F (a : E .{ka}) (s : Sign) (b : E .function) := stmt (.effect a s (.activity b))\n')
        out.write(f'def eff{a}B (a : E .{ka}) (s : Sign) (b : E .process) := stmt (.effect a s (.process b))\n')
    out.write('''
/-- Every statement cites a paper. -/
def allPaper (l : List Statement) : Bool := l.all (·.evidence.any (·.pmid != 0))

end BioLean.Immune.GOCAM
''')
    return out.getvalue()


def emit_part(name, title, doc, keys, merged, years):
    out = io.StringIO()
    out.write(f'import BioLean.Lib.Immune.GOCAMHelpers\n\n/-! # GO-CAM human models: {title}\n\n{HEAD}\n\n{doc} -/\n\n'
              'namespace BioLean.Immune.GOCAM\nopen BioLean\n\n')
    chunks = [keys[i:i + LITERAL] for i in range(0, len(keys), LITERAL)] or [[]]
    for j, ch in enumerate(chunks):
        out.write(f'def {name}_{j + 1} : List Statement := [\n  ')
        out.write(',\n  '.join(stmt_code(k, ev_code(merged[k], years)) for k in ch))
        out.write(']\n\n')
    out.write(f'def {name} : List Statement := ' + ' ++ '.join(f'{name}_{j + 1}' for j in range(len(chunks))) + '\n\n')
    out.write(f'theorem {name}_length : {name}.length = {len(keys)} := by decide +kernel\n')
    out.write(f'theorem {name}_paper : allPaper {name} = true := by decide +kernel\n\nend BioLean.Immune.GOCAM\n')
    return out.getvalue()


def order(key):
    return (key[1], key[0], key[3], repr(key[5]))


def touching(models):
    """The models with an individual of a class on a G2 list."""
    imm = immune_ids()
    return {k: v for k, v in models.items()
            if imm & {t['id'] for i in v[1]['individuals'] for t in i.get('type', []) if t.get('type') == 'class'}}


@functools.cache
def cell_functions(check=False):
    """{cell: {(term, kind): {(eco, ref, model)}}}: what G2 cells do, from occurs_in a cell edges citing a paper."""
    models = touching(human_models(check)[0])
    known_pmids(models, check)
    cells = immune_ids() & {c for c in labels(models) if c.startswith('CL:')}
    _, cellfn, *_ = collect(models)
    return {c: dict(d) for c, d in cellfn.items() if c in cells}, labels(models)


def process_rows(merged):
    """The rows of gocam_processes.tsv (task G2.19a), in the columns of import_cl's cells_processes.tsv: one per GO
    process and gene product with an `involved_in` statement (its context dropped), with the PMIDs it cites. Models are
    human (`in_taxon`); `import_go.py` counts a process of the G2 list as stated when a row has a paper."""
    out = collections.defaultdict(set)
    for (shape, s, _, o, _, _), ev in merged.items():
        if shape == 'involvedIn': out[(o, s)] |= {p for _, r, _ in ev if (p := pmid(r)) in KNOWN}
    t = io.StringIO()
    w = csv.writer(t, delimiter='\t', lineterminator='\n')
    w.writerow(['process', 'subject', 'route', 'relation', 'species', 'papers'])
    for (o, s), ps in sorted(out.items()): w.writerow([o, s, 'gocam', 'involved_in', 'human', '|'.join(map(str, sorted(ps)))])
    return t.getvalue()


def main():
    ap = argparse.ArgumentParser(description=__doc__.split('\n')[0])
    ap.add_argument('--check', action='store_true')
    check = ap.parse_args().check
    models, n_all = human_models(check)
    touch = touching(models)
    lab = labels(touch)
    years = known_pmids(touch, check)
    merged, cellfn, left, edges, rows, dropped = collect(touch)
    pilot, _, p_left, p_edges, p_rows, p_dropped = collect({PILOT: touch[PILOT]})
    pm = sorted({pmid(r) for d in (merged, pilot) for v in d.values() for _, r, _ in v} & KNOWN)
    keys = sorted(merged, key=order)
    p_keys = sorted(pilot, key=order)
    ents = entities_of(keys + p_keys, None)
    ecos = {eco for d in (merged, pilot) for v in d.values() for eco, _, _ in v}
    parts = [keys[i:i + MODULE] for i in range(0, len(keys), MODULE)]
    files = {OUT_LEAN / 'GOCAMEntities.lean': emit_entities(ents, lab), OUT_LEAN / 'GOCAMHelpers.lean': emit_helpers(ecos)}
    pilot_doc = (f'The I5 pilot: the asserted edges of `{PILOT}`, "{touch[PILOT][0]}", alone. {p_rows[0][3]} asserted '
                 f'edges; {len(p_keys)} statements after merging, each citing a paper.')
    files[OUT_LEAN / 'GOCAMPilot.lean'] = emit_part('pilot', 'I5 pilot, T cell receptor signalling', pilot_doc,
                                                    p_keys, pilot, years)
    for i, ks in enumerate(parts, 1):
        files[OUT_LEAN / f'GOCAM{i}.lean'] = emit_part(
            f'part{i}', f'statements, part {i}', f'{len(ks)} of the {len(keys)} statements, ordered by subject.',
            ks, merged, years)
    by_origin = collections.Counter(r[1] for r in rows)
    no_pm = collections.Counter(r[1] for r in rows if r[4] == 0)
    files[OUT_LEAN / 'GOCAM.lean'] = (
        ''.join(f'import BioLean.Lib.Immune.GOCAM{i}\n' for i in range(1, len(parts) + 1))
        + f'''import BioLean.Lib.Immune.GOCAMPilot

/-! # GO-CAM human models: index

{HEAD}

Task G2.5. {len(touch)} production human models that name an item of the G2 lists ({', '.join(f'{k} {v}' for k, v in
by_origin.most_common())}); {len(keys)} statements, each citing a paper, in {len(parts)} modules of at most {MODULE}. -/

namespace BioLean.Immune.GOCAM
open BioLean

def statements : List Statement := {' ++ '.join(f'part{i}' for i in range(1, len(parts) + 1))}

theorem statements_length : statements.length = {len(keys)} := by decide +kernel

end BioLean.Immune.GOCAM
''')
    t = io.StringIO()
    w = csv.writer(t, delimiter='\t', lineterminator='\n')
    w.writerow(['model', 'origin', 'title', 'edges', 'pmid_refs', 'statements', 'with_paper'])
    w.writerows(rows)
    files[OUT_TSV] = t.getvalue()
    files[OUT_PROCESSES] = process_rows(merged)
    if check:
        stale = [str(p.relative_to(ROOT)) for p, s in files.items() if not p.exists() or p.read_text() != s]
        if stale: sys.exit(f'stale, re-run the script: {stale}')
    else:
        for p, s in files.items(): p.write_text(s)
    # report
    n_hum = len(models)
    print(f'GO-CAM archive, GO release {bl.GO_RELEASE}: {n_all} models; production human {n_hum}; '
          f'naming a G2 list item {len(touch)} (' + ', '.join(f'{k} {v}' for k, v in by_origin.most_common()) + ')')
    allo = collections.Counter(origin(k) for k in models)
    allno = collections.Counter(origin(k) for k, (_, d) in models.items()
                                if not any(r.startswith('PMID:') for i in d['individuals']
                                           for r in annotations(i).get('source', [])))
    print('  models citing no PMID at all, of the production human models: ' +
          ', '.join(f'{k} {allno[k]} of {v}' for k, v in allo.most_common()))
    print('  of the models used: ' + ', '.join(f'{k} {no_pm[k]} of {v}' for k, v in by_origin.most_common()))
    n_edges = sum(r[3] for r in rows)
    print(f'Asserted edges {n_edges}: compiled with a paper {edges["compiled"]}, dropped with no paper '
          f'{edges["no paper"]}, left out by relation {sum(left.values())}')
    print('  statements dropped for no paper (before merging), by shape: ' + ', '.join(f'{k} {v}' for k, v in dropped.most_common()))
    print('  left out: ' + ', '.join(f'{k} {v}' for k, v in left.most_common(25)))
    shapes = collections.Counter(k[0] + ('+ctx' if any(e[0] == 'ctx' for e in k[5]) else '') +
                                 ''.join('+' + e[0] for e in k[5] if e[0] in ('in', 'out')) for k in keys)
    print(f'Statements {len(keys)} in {len(parts)} modules, {len(pm)} papers; by shape: ' +
          ', '.join(f'{k} {v}' for k, v in shapes.most_common()))
    print(f'Pilot {PILOT} ({touch[PILOT][0]}): {p_rows[0][3]} edges, {p_edges["compiled"]} compiled, '
          f'{p_edges["no paper"]} with no paper, {sum(p_left.values())} left out ({dict(p_left)}); {len(p_keys)} statements')
    cells = immune_ids() & {c for c in cellfn if c.startswith('CL:')}
    print('Evidence items dropped, ECO not evidence or not mapped: ' + ', '.join(f'{k} {v}' for k, v in DROPPED_ITEMS.most_common()))
    print(f'Cell functions (occurs_in a G2 cell, with a paper): {sum(len(cellfn[c]) for c in cells)} on {len(cells)} cells')


if __name__ == '__main__':
    main()
