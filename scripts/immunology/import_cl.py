"""Import the Cell Ontology axioms of the 576 G2 immune cells (data/immunology/cells.tsv) into Lean, and print the
G2 cells share (task G2.2; plan docs/plan-2026-12-goals.md section 2.3).

For each cell, three groups of statements, each from a CL axiom on that cell's own term:
  lineage    is_a (rdfs:subClassOf) to a CL parent; develops_from (RO:0002202) a CL cell.
  markers    has_plasma_membrane_part (RO:0002104), has high / low plasma membrane amount (RO:0015015, RO:0015016),
             expresses (RO:0002292), each to a protein (PR) or a complex (GO cellular component);
             lacks_plasma_membrane_part (CL:4030046), which is CL's stand-in for a negation, becomes
             `notRel has_plasma_membrane_part`, as its own `expand_expression_to` says.
  functions  capable_of (RO:0002215) a GO process or molecular function; participates_in (RO:0000056) a GO process
             (task G2.14: a weaker axiom than capable_of, but CL's only other statement of what the cell does).
An axiom counts whether CL states it as a `relationship` (subclass axiom) or as a differentia of the term's
equivalence axiom (`intersection_of`): a defining condition is also a necessary one. Each statement keeps its
source, the CL term and release, as one evidence item with ECO:0000305; the C4 table gives its kind (`curatedDb`).

Papers (task G2.12): CL axioms cite none, but a term's text definition (`def:` line) often cites papers as `PMID:`
xrefs, and sometimes as `PMCID:` or `DOI:` xrefs (task G2.16), which NCBI and Europe PMC turn into PMIDs once (pinned in
data/immunology/cells_def_refs.tsv; a ref with no PubMed record, such as a preprint, is left out). Each such paper is added to every statement of that cell as a second kind of evidence item, ECO:0000304 (author
statement supported by traceable reference used in manual assertion, as GO maps TAS); its note says the paper is cited
by the definition and has not been checked against the statement (that check belongs to task G2.7). PMID years are
pinned in data/immunology/cells_pmid_years.tsv (fetched once from PubMed by import_go.years; `--check` is offline).

Functions from GO annotations (task G2.14): a line of the pinned human GAF (all lines, not only the immune ones)
whose annotation extension says the process or activity `occurs_in` one of the 576 cells, and which cites a PMID,
gives `cell capable_of term`, with that paper and GO code as its evidence (kind and ECO id from the C4 table). The
annotation says the gene product acted in the term inside that cell type, so some cell of the type did the term; the
class-level reading of that is CL's own `capable_of` (a disposition), not `contains process` (which would claim every
such cell is doing it). Only the exact cell is used: a term seen in a CD4 T cell says nothing about all T cells. NOT
lines are dropped; lines citing only a GO_REF are left out (no paper). These statements do not take the definition's
papers (`Cell.cite` runs before `Cell.go`). PMID years join the definition papers' in cells_pmid_years.tsv.

Mouse functions (task G2.17): the same reading of MGI's GAF (`MOUSE-mod.gaf.gz`, same GO release, sha256 pinned below)
gives `mouse cell capable_of term`: the subject is the cell in a mouse context (`in_taxon` Mus musculus) and each
evidence item sets `taxon := mouse`, so the species is part of the claim and `Statement.taxonConsistent` holds. They
count for the cells share like any function with a paper; the share without them is pinned beside
(`with_all_paper_no_mouse`).

Functions through GO's logical definitions (task G2.17c): go-plus defines some GO processes on a cell (T cell
activation has primary input T cell; basophil chemotaxis results in movement of basophil). A line of the pinned human GAF
annotated to such a term itself (not a descendant), citing a PMID, not NOT, gives the cell a function with that paper:
`capable_of` when the cell does the process or it happens in the cell (occurs_in, results_in_movement_of,
process_has_causal_agent, has_participant), `participates_in` when the cell is what the process acts on (has primary
input: activation, costimulation; acts on population of: proliferation, homeostasis). Terms that make the cell (results
in acquisition of features of, results in development of, results in commitment to: differentiation, fate commitment)
are left out: the cell is their product, not their agent. Human evidence, so they count for the share without mouse.

Functions from the definition's own text (task G2.17b): for the cells with a definition paper and a marker but no
function, def_functions.py has a cheap model read the CL text definition, name the GO biological process it says the
cell performs, and check it against each cited paper's abstract, with a quote found in the abstract word for word. Each
accepted row of data/immunology/cell_def_functions.tsv gives `cell capable_of process`, with the one paper whose abstract
supports it (ECO:0000304) and the quote in its note. `build(deftext=False)` leaves them out, as def_functions.py needs.

Functions from a paper search (task G2.17d): for the cells whose definition states a function that no cited abstract
showed, function_papers.py searched Europe PMC (the G3.5 searcher, Haiku checking and Opus rechecking each quote, the
species pinned by hand). Each accepted row of data/immunology/cell_function_papers.tsv gives the same `cell capable_of
process`, with that paper (ECO:0000304) and the quote in its note; a mouse-cell quote states it in a mouse context.
`build(deftext=False)` leaves these out too.

Markers from HuBMAP's ASCT+B tables (task G2.16c): import_asctb.py reads the immune organs' tables and pins, per
G2 cell and marker gene (HGNC), the papers the table's row cites (data/immunology/asctb_markers.tsv). Each marker with
a paper gives `cell expresses gene` (RO:0002292, whose object is the gene), one evidence item per paper and table,
ECO:0000304; its note names the table, the marker type (protein or RNA) and the paper's species (MeSH). `Cell.mark`
adds them after `Cell.cite`, so they carry only the table's papers, not the definition's.

Checked quotes for the cells whose definition cites no paper (task G2.16b): cell_quotes.py had Haiku search Europe PMC
(seeded with the papers already here) for a quote stating the cell's CL lineage, a CL marker or a CL function, and Opus
recheck each one Haiku passed; the quotes both pass are pinned in data/immunology/cell_quotes.tsv with the species of the
cells the quote is about. Each gives the CL statement (`cell is_a parent`, `cell has_plasma_membrane_part marker`, ...)
with that paper as evidence ({DEF_ECO}), the quote in its note; mouse quotes state it for the cell in a mouse context
with `taxon := mouse`, as for MGI's functions. `Cell.quote` adds them after `Cell.cite`. Rat and other species are
left out. The share without mouse counts only statements with no mouse evidence, in all three groups.

Other CL relations on these cells (part_of, has_part, in_taxon, output_of, produces, ...) are not imported;
the script prints how many were left out. Source: the full cl.obo of the pinned release (cl-basic.obo, which
build_lists.py uses, drops the marker axioms). Standard library only.

Usage: uv run python scripts/immunology/import_cl.py [--check]
  --check   regenerate in memory and fail if the committed files differ.
"""
import argparse, collections, csv, gzip, hashlib, io, json, os, pathlib, re, sys, tempfile, time
import urllib.parse, urllib.request

ROOT = pathlib.Path(__file__).parents[2]
sys.path.insert(0, str(pathlib.Path(__file__).parent))
import build_lists as bl  # noqa: E402
import import_go  # noqa: E402
import import_gocam  # noqa: E402
sys.path.insert(0, str(ROOT))
from biolean import synonyms as syn  # noqa: E402
from biolean.evidence import lookup  # noqa: E402

# A CL axiom is a curator's assertion with no evidence code of its own; ECO's nearest term, through the C4 table.
ECO = 'ECO:0000305'  # curator inference used in manual assertion
DEF_ECO = 'ECO:0000304'  # a paper a curator cites for a statement (TAS)

CL_URL = f'https://github.com/obophenotype/cell-ontology/releases/download/{bl.CL_RELEASE}/cl.obo'
CL_SHA256 = 'f6c5911182da822693ac55e5cc3ca240301ac93e9a0b2494e87909705c852941'
MOUSE_GAF_URL = f'https://release.geneontology.org/{bl.GO_RELEASE}/annotations/gaf/MOUSE-mod.gaf.gz'
MOUSE_GAF_SHA256 = '6cbefce3a2efd9862f102a2732e923fde525c8fa59a3e5ce22e8178c3ebb0093'
GOPLUS_URL = f'https://release.geneontology.org/{bl.GO_RELEASE}/ontology/extensions/go-plus.json.gz'
GOPLUS_SHA256 = 'f1e1ed10cbbf86e660e2193ed2b799523d46368079ece0bfed688c40b7c86fce'
RELEASE = 'releases/2026-11-13'
CELLS = ROOT / 'data' / 'immunology' / 'cells.tsv'
OUT_TSV = ROOT / 'data' / 'immunology' / 'cells_stated.tsv'
OUT_PROCESSES = ROOT / 'data' / 'immunology' / 'cells_processes.tsv'  # G2.19a: read by import_go.py
YEARS = ROOT / 'data' / 'immunology' / 'cells_pmid_years.tsv'
DEF_REFS = ROOT / 'data' / 'immunology' / 'cells_def_refs.tsv'
DEF_FNS = ROOT / 'data' / 'immunology' / 'cell_def_functions.tsv'
SEARCH_FNS = ROOT / 'data' / 'immunology' / 'cell_function_papers.tsv'
ASCTB = ROOT / 'data' / 'immunology' / 'asctb_markers.tsv'
ASCTB_REFS = ROOT / 'data' / 'immunology' / 'asctb_refs.tsv'
QUOTES = ROOT / 'data' / 'immunology' / 'cell_quotes.tsv'
CANDIDATES = ROOT / 'data' / 'immunology' / 'cell_function_candidates.tsv'  # G2.17h: (cell, GO process) by hand
MARKER_CANDIDATES = ROOT / 'data' / 'immunology' / 'cell_marker_candidates.tsv'  # G2.18a: (cell, PR or HGNC) by hand
EPMC = 'https://www.ebi.ac.uk/europepmc/webservices/rest/search'
IDCONV = 'https://pmc.ncbi.nlm.nih.gov/tools/idconv/api/v1/articles/'
OUT_LEAN = ROOT / 'BioLean' / 'Lib' / 'Immune'

# CL relation -> (group, Lean helper stem, English, negated?)
RELS = {
    'is_a': ('lineage', 'isA', 'is a', False),
    'RO:0002202': ('lineage', 'developsFrom', 'develops from', False),
    'RO:0002104': ('markers', 'pmPart', 'has plasma membrane part', False),
    'CL:4030046': ('markers', 'pmPart', 'lacks plasma membrane part', True),
    'RO:0015015': ('markers', 'pmHigh', 'has high plasma membrane amount of', False),
    'RO:0015016': ('markers', 'pmLow', 'has low plasma membrane amount of', False),
    'RO:0002292': ('markers', 'expresses', 'expresses', False),
    'RO:0002215': ('functions', 'capableOf', 'is capable of', False),
    'RO:0000056': ('functions', 'participatesIn', 'participates in', False),
}
GROUPS = ['lineage', 'markers', 'functions']
HOW = ['subclass', 'equivalence', 'inferred']
# object kind by prefix (GO by namespace)
GO_KIND = {'cellular_component': 'component', 'biological_process': 'process', 'molecular_function': 'function'}
# Lean helpers: (stem, object kind) -> suffix. Only these pairs are emitted; others are counted as left out.
HELPERS = {('isA', 'cellType'): '', ('developsFrom', 'cellType'): '',
           ('pmPart', 'protein'): 'P', ('pmPart', 'component'): 'C', ('pmHigh', 'protein'): 'P',
           ('pmHigh', 'component'): 'C', ('pmLow', 'protein'): 'P', ('pmLow', 'component'): 'C',
           ('expresses', 'protein'): 'P', ('capableOf', 'process'): 'P', ('capableOf', 'function'): 'F',
           ('participatesIn', 'process'): 'P'}
GO_KIND_HELPER = {'process': 'goCapableOfP', 'function': 'goCapableOfF'}
# go-plus property linking a GO process to the cell it is defined on -> (Lean helper, English) (task G2.17c). The
# properties left out make the cell (differentiation, development, commitment) and are counted as left out.
LOGDEF = {
    'BFO:0000066': ('ldCapableOfP', 'occurs in'),
    'RO:0002565': ('ldCapableOfP', 'results in movement of'),
    'RO:0002608': ('ldCapableOfP', 'process has causal agent'),
    'RO:0000057': ('ldCapableOfP', 'has participant'),
    'RO:0004009': ('ldParticipatesInP', 'has primary input'),
    'RO:0012003': ('ldParticipatesInP', 'acts on population of'),
}


def fetch(url=CL_URL, sha=CL_SHA256, check=False):
    """Path of the cached download of `url` (cl.obo by default), checked against its pinned sha256."""
    path = bl.CACHE / hashlib.sha256(url.encode()).hexdigest()[:12] / url.rsplit('/', 1)[-1]
    if not path.exists():
        if check: sys.exit(f'{url} is not cached; run without --check once')
        path.parent.mkdir(parents=True, exist_ok=True)
        print(f'downloading {url}', file=sys.stderr)
        fd, tmp = tempfile.mkstemp(dir=path.parent, suffix='.part')  # one per run: two runs never share it
        try:
            with os.fdopen(fd, 'wb') as f: f.write(bl.get(url))
            os.replace(tmp, path)
        finally:
            if os.path.exists(tmp): os.remove(tmp)
    if bl.sha256(path) != sha: sys.exit(f'{path}: sha256 differs from the pinned {path.name}')
    return path


def stanzas(path):
    """id -> dict(name, namespace, obsolete, lines) for every [Term] in an OBO file."""
    out, cur = {}, None
    for line in open(path, encoding='utf-8'):
        line = line.rstrip('\n')
        if line.startswith('['):
            cur = {'lines': []} if line == '[Term]' else None
            continue
        if cur is None or not line: continue
        tag, _, val = line.partition(': ')
        if tag == 'id': out[val] = cur
        elif tag == 'name': cur['name'] = val
        elif tag == 'namespace': cur['namespace'] = val
        elif tag == 'is_obsolete': cur['obsolete'] = val == 'true'
        else: cur['lines'].append((tag, val))
    return out


def kind(curie, terms):
    p = curie.split(':')[0]
    if p == 'CL': return 'cellType'
    if p == 'PR': return 'protein'
    if p == 'CHEBI': return 'chemical'
    if p == 'GO': return GO_KIND.get(terms.get(curie, {}).get('namespace'))
    return None


def axioms(cid, terms):
    """(relation, object, how) of a cell's own axioms, deduplicated. `how`: 'subclass' (asserted), 'equivalence'
    (a differentia of the term's equivalence axiom) or 'inferred' (an edge CL's reasoner added, `is_inferred="true"`).
    An axiom stated more than one way keeps the first of that order."""
    seen = {}
    for tag, val in terms[cid]['lines']:
        tok = val.split()
        if tag == 'is_a': r, o, how = 'is_a', tok[0], 'inferred' if 'is_inferred="true"' in val else 'subclass'
        elif tag in ('relationship', 'intersection_of') and len(tok) > 1 and re.match(r'\w+:\w', tok[1]):
            r, o, how = tok[0], tok[1], 'equivalence'
            if tag == 'relationship': how = 'inferred' if 'is_inferred="true"' in val else 'subclass'
        else: continue
        if (r, o) not in seen or HOW.index(how) < HOW.index(seen[(r, o)]): seen[(r, o)] = how
    return [(r, o, how) for (r, o), how in seen.items()]


def exact_synonyms(stanza):
    """A term's EXACT synonyms, in CL's order."""
    return [m[1].replace('\\"', '"') for tag, val in stanza.get('lines', []) if tag == 'synonym'
            and (m := re.fullmatch(r'"((?:[^"\\]|\\.)*)" EXACT\b.*', val))]


def cell_synonyms(curie, terms):
    """The exact synonyms of a cell type that may stand for it in a meaning (C22): those that do not name a broader
    cell (`synonyms.cell_widens`: one lacking a qualifier of the label, a CD marker of it, or naming a CL term above)."""
    up, todo = set(), [curie]
    while todo:
        for tag, val in terms[todo.pop()].get('lines', []):
            if tag == 'is_a' and (p := val.split()[0]).startswith('CL:') and p in terms and p not in up:
                up.add(p); todo.append(p)
    names = {syn.folded(n) for a in up for n in [terms[a]['name'], *exact_synonyms(terms[a])]}
    return [s for s in exact_synonyms(terms[curie]) if not syn.cell_widens(terms[curie]['name'], s, names)]


def def_refs(stanza):
    """The papers a term's text definition cites (`def: "..." [xref, ...]`), in CL's order, without repeats: PMIDs as
    ints, PMCIDs and DOIs as their xref strings (`PMCID:PMC...`, `DOI:10...`), which `resolve` turns into PMIDs."""
    for tag, val in stanza['lines']:
        if tag != 'def': continue
        m = re.fullmatch(r'"(?:[^"\\]|\\.)*"\s*\[(.*?)\]\s*(\{.*\})?', val)
        if not m: sys.exit(f'cannot parse def: {val}')
        refs = [x.strip() for x in m[1].split(',')]
        return list(dict.fromkeys(int(x[5:]) if x.startswith('PMID:') else
                                  'DOI:' + x.split(':', 1)[1].lstrip('/') if x.lower().startswith('doi:') else x
                                  for x in refs if x.startswith(('PMID:', 'PMCID:')) or x.lower().startswith('doi:')))
    return []


def get_json(url):
    """GET a JSON answer, retrying a stalled or refused request (both services sometimes drop one)."""
    for attempt in range(4):
        try:
            req = urllib.request.Request(url, headers={'User-Agent': 'biolean-cl-import'})
            with urllib.request.urlopen(req, timeout=30) as r: return json.load(r)
        except (OSError, ValueError):
            if attempt == 3: raise
            time.sleep(5 * (attempt + 1))


def resolve(refs, check):
    """PMCID or DOI xref -> PMID (None when there is no PubMed record), from the pinned file DEF_REFS; missing refs are
    looked up once (task G2.16) and pinned: PMCIDs with NCBI's PMC id converter, DOIs with Europe PMC (exact DOI match).
    `--check` is offline."""
    have = {}
    if DEF_REFS.exists():
        with open(DEF_REFS, newline='', encoding='utf-8') as f:
            have = {r['ref']: int(r['pmid']) if r['pmid'] else None for r in csv.DictReader(f, delimiter='\t')}
    missing = sorted(set(refs) - have.keys())
    if missing and check: sys.exit(f'{len(missing)} definition refs have no pinned PMID; run without --check')
    pmcids = [r.partition(':')[2] for r in missing if r.startswith('PMCID:')]
    if pmcids:
        q = urllib.parse.urlencode({'ids': ','.join(pmcids), 'format': 'json', 'tool': 'biolean'})
        recs = {x['requested-id']: x.get('pmid') for x in get_json(f'{IDCONV}?{q}')['records']}
        for v in pmcids: have[f'PMCID:{v}'] = int(recs[v]) if recs.get(v) else None
    for ref in (r for r in missing if r.startswith('DOI:')):
        val = ref.partition(':')[2]
        q = urllib.parse.urlencode({'query': f'DOI:"{val}"', 'format': 'json', 'resultType': 'lite'})
        hits = get_json(f'{EPMC}?{q}')['resultList']['result']
        pm = {int(h['pmid']) for h in hits if h.get('pmid') and h.get('doi', '').lower() == val.lower()}
        if len(pm) > 1: sys.exit(f'{ref}: more than one PubMed record {pm}')
        have[ref] = pm.pop() if pm else None
        time.sleep(0.2)
    if missing:
        with open(DEF_REFS, 'w', newline='', encoding='utf-8') as f:
            f.write('ref\tpmid\n')
            for r in sorted(have): f.write(f'{r}\t{have[r] or ""}\n')
    return have


def go_functions(cells, check):
    """Functions of the cells from GO annotations (G2.14, mouse G2.17): ({cell: {GO id: [(pmid, code, gene,
    qualifier)]}} from the human GAF, the same from MGI's mouse GAF, the GO terms, counts of what was left out of each).
    Every GAF line, NOT lines dropped, with an `occurs_in(CL:...)` in any "|" alternative of its extension naming one
    of `cells`, and a PMID reference."""
    paths = {}
    for key in ('go', 'gaf'):
        path = bl.CACHE / hashlib.sha256(bl.URL[key].encode()).hexdigest()[:12] / bl.URL[key].rsplit('/', 1)[-1]
        if check and not path.exists(): sys.exit(f'{bl.URL[key]} is not cached; run without --check once')
        paths[key] = bl.fetch(key)
    pinned = {s['url']: s['sha256'] for e in json.loads((ROOT / 'data' / 'immunology' / 'manifest.json').read_text())
              for s in e['sources']}
    for key, p in paths.items():
        if bl.sha256(p) != pinned[bl.URL[key]]: sys.exit(f'{p}: sha256 differs from data/immunology/manifest.json')
    terms, alt, _, _ = bl.ontology(paths['go'])
    human, left = gaf_functions(paths['gaf'], 'taxon:9606', set(cells), terms, alt)
    mouse, mleft = gaf_functions(fetch(MOUSE_GAF_URL, MOUSE_GAF_SHA256, check), 'taxon:10090', set(cells), terms, alt)
    logdef, lleft = logdef_functions(paths['gaf'], fetch(GOPLUS_URL, GOPLUS_SHA256, check), set(cells), terms, alt)
    return human, mouse, terms, left, mleft, logdef, lleft


def logdefs(path, cellset):
    """{GO id: {(property, cell)}} from go-plus's logical definitions that name one of `cellset` (task G2.17c)."""
    cur = lambda iri: iri.rsplit('/', 1)[-1].replace('_', ':', 1)
    out = collections.defaultdict(set)
    with gzip.open(path, 'rt', encoding='utf-8') as f:
        for ax in json.load(f)['graphs'][0].get('logicalDefinitionAxioms', []):
            for r in ax.get('restrictions', []):
                if (cl := cur(r['fillerId'])) in cellset: out[cur(ax['definedClassId'])].add((cur(r['propertyId']), cl))
    return out


def logdef_functions(gaf, goplus, cellset, terms, alt):
    """Functions through GO's logical definitions (task G2.17c): ({cell: {(GO process, helper, property): [(pmid,
    code, gene, qualifier)]}}, counts of what was left out). A human GAF line annotated to a GO process that go-plus
    defines on one of the cells, citing a PMID, not NOT; only the properties in LOGDEF."""
    defs, left = logdefs(goplus, cellset), collections.Counter()
    out = collections.defaultdict(lambda: collections.defaultdict(set))
    with gzip.open(gaf, 'rt', encoding='utf-8') as f:
        for line in f:
            if line.startswith('!'): continue
            c = line.rstrip('\n').split('\t')
            go = alt.get(c[4], c[4])
            if go not in defs: continue
            if 'NOT' in c[3].split('|'): left['NOT'] += 1; continue
            pmids = [int(r[5:]) for r in c[5].split('|') if r.startswith('PMID:')]
            if not pmids: left[f'{c[6]} with no PMID'] += 1; continue
            if terms.get(go, {}).get('namespace') != 'biological_process': left[f'term {go} not a live process'] += 1; continue
            for prop, cl in defs[go]:
                if prop not in LOGDEF: left[f'{prop} (makes the cell)'] += 1; continue
                for p in pmids: out[cl][(go, LOGDEF[prop][0], prop)].add((p, c[6], f'{c[0]}:{c[1]}', c[3]))
    return {cl: {k: sorted(ev) for k, ev in d.items()} for cl, d in out.items()}, left


def gaf_functions(path, taxon, cellset, terms, alt):
    """The `occurs_in` a cell lines of one GAF whose first taxon is `taxon` (see `go_functions`)."""
    out, left = collections.defaultdict(lambda: collections.defaultdict(set)), collections.Counter()
    with gzip.open(path, 'rt', encoding='utf-8') as f:
        for line in f:
            if line.startswith('!'): continue
            c = line.rstrip('\n').split('\t')
            ext = c[15] if len(c) > 15 else ''
            if 'occurs_in(CL:' not in ext or c[12].split('|')[0].replace('NCBITaxon:', 'taxon:') != taxon: continue
            hits = {cl for alt_ in ext.split('|') for cl in re.findall(r'occurs_in\((CL:\d{7})\)', alt_)} & cellset
            if not hits: continue
            if 'NOT' in c[3].split('|'): left['NOT'] += len(hits); continue
            pmids = [int(r[5:]) for r in c[5].split('|') if r.startswith('PMID:')]
            if not pmids: left[f'{c[6]} with no PMID'] += len(hits); continue
            go = alt.get(c[4], c[4])
            if go not in terms or GO_KIND.get(terms[go]['namespace']) not in GO_KIND_HELPER:
                left[f'term {c[4]} not a live process or function'] += len(hits); continue
            for cl in hits:
                for p in pmids: out[cl][go].add((p, c[6], f'{c[0]}:{c[1]}', c[3]))
    return {cl: {g: sorted(ev) for g, ev in d.items()} for cl, d in out.items()}, left


def lean_name(curie): return re.sub(r'\W', '_', curie)


def lean_str(s): return '"' + s.replace('\\', '\\\\').replace('"', '\\"') + '"'


def def_functions(cells, path=DEF_FNS):
    """{cell: [(GO process, PMID, phrase, quote, taxon)]} from the accepted rows of DEF_FNS (task G2.17b), or of
    SEARCH_FNS (G2.17d, same columns); taxon is the species the paper reports the evidence in, human or mouse."""
    if not path.exists(): return {}
    out = collections.defaultdict(list)
    with open(path, newline='', encoding='utf-8') as f:
        for r in csv.DictReader((l for l in f if not l.startswith('#')), delimiter='\t'):
            if r['verdict'] != 'accepted': continue
            if r['id'] not in cells: sys.exit(f'{path.name}: {r["id"]} is not a G2 cell')
            if r['taxon'] not in ('human', 'mouse'): sys.exit(f'{path.name}: {r["id"]} has taxon {r["taxon"]!r}')
            out[r['id']].append((r['go_id'], int(r['pmid']), r['phrase'], r['quote'], r['taxon']))
    return dict(out)


def asctb_markers(cells):
    """{cell: {HGNC id: (symbol, [(pmid, table, type, species)])}} from ASCTB (task G2.16c): markers whose row cites
    a paper with a PubMed record; species from the paper's MeSH (asctb_refs.tsv), '' when it has none."""
    if not ASCTB.exists(): return {}
    with open(ASCTB_REFS, newline='', encoding='utf-8') as f:
        species = {r['pmid']: r['species'] for r in csv.DictReader(f, delimiter='\t') if r['pmid']}
    out = collections.defaultdict(dict)
    with open(ASCTB, newline='', encoding='utf-8') as f:
        for r in csv.DictReader(f, delimiter='\t'):
            if not r['pmids']: continue
            if r['cell'] not in cells: sys.exit(f'{ASCTB.name}: {r["cell"]} is not a G2 cell')
            sym, ev = out[r['cell']].setdefault(r['hgnc'], (r['symbol'], []))
            ev.extend((int(p), r['table'], r['type'], species[p]) for p in r['pmids'].split('|'))

    def merge(ev):
        """One item per paper and table; its type 'gene', 'protein' or both only as the rows citing that paper give it."""
        types = collections.defaultdict(set)
        for p, t, ty, sp in ev: types[(p, t, sp)].add(ty)
        return sorted((p, t, '|'.join(sorted(ty)), sp) for (p, t, sp), ty in types.items())
    return {c: {g: (s, merge(ev)) for g, (s, ev) in d.items()} for c, d in out.items()}


# Lean relation of a quoted CL statement (G2.16b)
QUOTE_REL = {'is_a': 'Rel.isA', 'RO:0002104': '⟨.ro, 2104, false⟩', 'RO:0015015': '⟨.ro, 15015, false⟩',
             'RO:0015016': '⟨.ro, 15016, false⟩', 'RO:0002292': '⟨.ro, 2292, false⟩', 'RO:0002215': 'Rel.capableOf',
             'RO:0000056': '⟨.ro, 56, false⟩'}
QUOTE_SPECIES = {'human': False, 'not stated': False, 'mouse': True}  # species -> stated in a mouse context


CANDIDATE_RELS = ('RO:0002215', 'RO:0000056')  # G2.19g: a candidate is capable_of, or participates_in, its process


def candidate_functions():
    """{(cell, GO process): relation} pinned by hand as candidate functions of cells with none (task G2.17h): the
    cell `capable_of` the process, or since G2.19g `participates_in` it (the process acts on the cell)."""
    if not CANDIDATES.exists(): return {}
    out = {}
    with open(CANDIDATES, newline='', encoding='utf-8') as f:
        for r in csv.DictReader((l for l in f if not l.startswith('#')), delimiter='\t'):
            if r['rel'] not in CANDIDATE_RELS: sys.exit(f'{CANDIDATES.name}: {r["cell"]} {r["go_id"]}: rel {r["rel"]!r}')
            if out.setdefault((r['cell'], r['go_id']), r['rel']) != r['rel']:
                sys.exit(f'{CANDIDATES.name}: {r["cell"]} {r["go_id"]} pinned with two relations')
    return out


MARKER_REL = 'RO:0002292'  # G2.18a: a candidate marker is stated as `cell expresses marker`, surface or not
HUMAN_GENE = re.compile(r'translation product of the human (\S+) gene')


def marker_gene(curie, terms, symbol=''):
    """The human gene symbol a marker stands for: an HGNC id's symbol (given), or the gene a PR term's definition
    names, through its PR is_a parents for a species-specific form (PR:P16871 is_a PR:000001869, IL7R)."""
    if curie.startswith('HGNC:'): return symbol.upper()
    seen, todo = set(), [curie]
    while todo:
        t = todo.pop()
        if t in seen or t not in terms: continue
        seen.add(t)
        for tag, val in terms[t].get('lines', []):
            if tag == 'def' and (m := HUMAN_GENE.search(val)): return m[1].upper()
            if tag == 'is_a' and val.startswith('PR:'): todo.append(val.split()[0])
    return curie


def marker_names(curie, terms, symbol=''):
    """Words by which a definition may name a marker: its gene symbol, and the label and exact synonyms (CD123) of its
    PR term and the PR terms above it (a species form's generic term)."""
    names, seen, todo = {marker_gene(curie, terms, symbol), symbol}, set(), [curie]
    while todo:
        t = todo.pop()
        if t in seen or t not in terms: continue
        seen.add(t)
        names.add(terms[t]['name'])
        for tag, val in terms[t].get('lines', []):
            if tag == 'synonym' and (m := re.fullmatch(r'"((?:[^"\\]|\\.)*)" EXACT.*', val)): names.add(m[1])
            if tag == 'is_a' and val.startswith('PR:'): todo.append(val.split()[0])
    return {n for n in names if n}


def candidate_marker_rows(path=MARKER_CANDIDATES):
    if not path.exists(): return []
    with open(path, newline='', encoding='utf-8') as f:
        return list(csv.DictReader((l for l in f if not l.startswith('#')), delimiter='\t'))


def candidate_markers(terms, hub, rows=None):
    """{(cell, marker): (kind, label)} pinned by hand as candidate markers of cells with none (task G2.18a): a PR
    protein in cl.obo or an HGNC gene. Each row must be for a cell with no CL marker axiom and no HuBMAP row, and
    (Dan's D9) must not be a marker of the cell's CL is_a parent or child, by gene, whether from CL, HuBMAP or another
    candidate row, unless the cell's own CL definition names it (plasmacytoid dendritic cell: "CD123-positive"): then
    it is CL's statement about the cell, not one borrowed from its kin."""
    rows = candidate_marker_rows() if rows is None else rows
    if not rows: return {}
    parents = collections.defaultdict(set)
    children = collections.defaultdict(set)
    for k, st in terms.items():
        for tag, val in st.get('lines', []):
            if k.startswith('CL:') and tag == 'is_a':
                parents[k].add(val.split()[0]); children[val.split()[0]].add(k)
    cand_genes = collections.defaultdict(set)
    for r in rows: cand_genes[r['cell']].add(marker_gene(r['marker'], terms, r['marker_label']))

    def genes(k):
        """Genes of every marker the cell has: CL axioms (present or absent), HuBMAP rows, candidate rows."""
        out = {marker_gene(o, terms) for r, o, _ in axioms(k, terms) if r in RELS and RELS[r][0] == 'markers'}
        out |= {marker_gene(g, terms, sym) for g, (sym, _) in hub.get(k, {}).items()}
        return out | cand_genes[k]
    out = {}
    for r in rows:
        c, m = r['cell'], r['marker']
        where = f'{MARKER_CANDIDATES.name}: {c} {m}'
        if c not in terms or terms[c]['name'] != r['label']: sys.exit(f'{where}: CL names the cell {terms.get(c, {}).get("name")!r}')
        if any(rr in RELS and RELS[rr][0] == 'markers' for rr, _, _ in axioms(c, terms)) or c in hub:
            sys.exit(f'{where}: the cell has a CL or HuBMAP marker; candidates are for cells with none')
        if m.startswith('PR:'):
            if m not in terms or terms[m].get('obsolete'): sys.exit(f'{where}: not a live PR term in cl.obo')
            kind, lab = 'protein', terms[m]['name']
        elif re.fullmatch(r'HGNC:\d+', m) and r['marker_label']:
            kind, lab = 'gene', r['marker_label']
        else: sys.exit(f'{where}: a marker is a PR protein, or an HGNC gene with its symbol as marker_label')
        g = marker_gene(m, terms, r['marker_label'])
        if g != r['marker_label'].upper(): sys.exit(f'{where}: its gene is {g}, not {r["marker_label"]}')
        kin = sorted(k for k in parents[c] | children[c] if g in genes(k))
        if kin:
            text = next((val for tag, val in terms[c].get('lines', []) if tag == 'def'), '')
            if not any(re.search(rf'(?<!\w){re.escape(n)}(?!\w)', text) for n in marker_names(m, terms, r['marker_label'])):
                sys.exit(f'{where}: {g} is a marker of its parent or child {", ".join(kin)} and the cell\'s own CL '
                         'definition does not name it (D9)')
        out[(c, m)] = (kind, lab)
    return out


def quote_rows():
    if not QUOTES.exists(): return []
    with open(QUOTES, newline='', encoding='utf-8') as f:
        return list(csv.DictReader((l for l in f if not l.startswith('#')), delimiter='\t'))


def cell_quotes(cells, facts, cand_markers=()):
    """({cell: {(group, rel, object, mouse): [(pmid, quote, species)]}}, rows left out by species) from QUOTES
    (task G2.16b). Each row must restate one of the cell's own CL axioms, or be a candidate function (G2.17h:
    a GO process pinned in CANDIDATES, by the relation pinned there: capable_of, or participates_in since G2.19g) or a
    candidate marker (G2.18a: `expresses` a marker of `cand_markers`, from `candidate_markers`)."""
    if not QUOTES.exists(): return {}, collections.Counter()
    cand = candidate_functions()
    out, left = collections.defaultdict(lambda: collections.defaultdict(list)), collections.Counter()
    for r in quote_rows():
        c = r['cell']
        if c not in cells: sys.exit(f'{QUOTES.name}: {c} is not a G2 cell')
        group = {'is_a': 'lineage', 'marker': 'markers', 'function': 'functions'}[r['statement']]
        candidate = (group == 'functions' and cand.get((c, r['object'])) == r['rel']
                     or group == 'markers' and r['rel'] == MARKER_REL and (c, r['object']) in cand_markers)
        if not candidate and not any(x[0] == r['rel'] and x[1] == r['object'] and not x[4] for x in facts[c][group]):
            sys.exit(f'{QUOTES.name}: {c} {r["rel"]} {r["object"]} is neither a CL axiom of the cell nor a candidate')
        if r['species'] not in QUOTE_SPECIES: left[r['species']] += 1; continue
        out[c][(group, r['rel'], r['object'], QUOTE_SPECIES[r['species']])].append((int(r['pmid']), r['quote'], r['species']))
    return {c: dict(d) for c, d in out.items()}, left


def build(path, check=False, deftext=True):
    terms = stanzas(path)
    with open(CELLS, newline='', encoding='utf-8') as f:
        cells = [r['id'] for r in csv.DictReader(f, delimiter='\t')]
    missing = [c for c in cells if c not in terms or terms[c].get('obsolete')]
    if missing: sys.exit(f'cells not live in cl.obo: {missing}')
    facts, entities, left_out = {}, {}, collections.Counter()
    for cid in cells:
        entities[cid] = 'cellType'
        facts[cid] = {g: [] for g in GROUPS}
        for r, o, how in axioms(cid, terms):
            if r not in RELS: left_out[r] += 1; continue
            group, stem, _, neg = RELS[r]
            k = kind(o, terms)
            if (stem, k) not in HELPERS or o not in terms or terms[o].get('obsolete'):
                left_out[f'{r} to {o.split(":")[0]} ({k})'] += 1; continue
            entities[o] = k
            facts[cid][group].append((r, o, how, stem + HELPERS[(stem, k)], neg))
    for f in facts.values():
        for g in GROUPS: f[g].sort(key=lambda x: (list(RELS).index(x[0]), x[1]))
    refs = {cid: def_refs(terms[cid]) for cid in cells}
    pmid_of = resolve({r for rs in refs.values() for r in rs if isinstance(r, str)}, check)
    papers = {cid: list(dict.fromkeys(r if isinstance(r, int) else pmid_of[r] for r in rs
                                      if isinstance(r, int) or pmid_of[r])) for cid, rs in refs.items()}
    by_ref = {cid for cid, rs in refs.items() if any(isinstance(r, str) and pmid_of[r] for r in rs)
              and not any(isinstance(r, int) for r in rs)}  # cells whose only papers come as a PMCID or DOI (G2.16)
    gofn, mousefn, go_terms, go_left, mouse_left, ldfn, ld_left = go_functions(cells, check)
    for d in (*gofn.values(), *mousefn.values(), *({g for g, *_ in d} for d in ldfn.values())):
        for g in d:
            entities[g] = GO_KIND[go_terms[g]['namespace']]
            if g not in terms: terms[g] = {'name': go_terms[g]['name'], 'lines': []}  # label from GO, for CellEntities
    deffn = def_functions(set(cells)) if deftext else {}
    srchfn = def_functions(set(cells), SEARCH_FNS) if deftext else {}
    for d in (*deffn.values(), *srchfn.values()):
        for g, *_ in d:
            if go_terms.get(g, {}).get('namespace') != 'biological_process': sys.exit(f'{g} is not a live GO process')
            entities[g] = 'process'
            if g not in terms: terms[g] = {'name': go_terms[g]['name'], 'lines': []}
    cand = candidate_functions()
    for r in quote_rows():  # G2.17h: a quoted candidate function's GO process is not a CL object
        if (r['cell'], r['object']) in cand and r['statement'] == 'function':
            g = r['object']
            if go_terms.get(g, {}).get('namespace') != 'biological_process': sys.exit(f'{g} is not a live GO process')
            entities[g] = 'process'
            if g not in terms: terms[g] = {'name': go_terms[g]['name'], 'lines': []}
    hub = asctb_markers(set(cells))
    for d in hub.values():
        for g, (sym, _) in d.items():
            entities[g] = 'gene'
            if g not in terms: terms[g] = {'name': sym, 'lines': []}
    cmk = candidate_markers(terms, hub)
    for r in quote_rows():  # G2.18a: a quoted candidate marker's object is not a CL object either
        if r['statement'] == 'marker' and (key := (r['cell'], r['object'])) in cmk:
            entities[r['object']] = cmk[key][0]
            if r['object'] not in terms: terms[r['object']] = {'name': cmk[key][1], 'lines': []}
    camfn, camlab = import_gocam.cell_functions(check)
    camfn = {c: d for c, d in camfn.items() if c in facts}
    for d in camfn.values():
        for g, k in d:
            entities[g] = k
            if g not in terms: terms[g] = {'name': camlab.get(g, g), 'lines': []}
    return (terms, cells, facts, entities, left_out, papers, gofn, go_left, camfn, by_ref, pmid_of, mousefn, mouse_left,
            deffn, srchfn, ldfn, ld_left, hub)


HEADER = '''/-! # Cell Ontology immune cells: {what}

Generated by `scripts/immunology/import_cl.py` from Cell Ontology {release} (`cl.obo`, sha256 {sha}). Do not edit.
{doc} -/
'''


def emit_entities(terms, entities, sha):
    out = io.StringIO()
    out.write('import BioLean.Evidence\n\n')
    out.write(HEADER.format(what='entities', release=RELEASE, sha=sha[:12], doc=(
        f'The {len(entities)} terms the imported axioms name: {sum(1 for k in entities.values() if k == "cellType")} '
        'cell types (the immune cells, their parents and precursors), proteins (PR) and GO terms. Labels as released.')))
    out.write('\nnamespace BioLean.Immune.CL\n\n')
    for c in sorted(entities):
        out.write(f'def {lean_name(c)} : Entity .{entities[c]} := ⟨{lean_str(c)}, {lean_str(terms[c]["name"])}⟩\n')
    out.write('\nend BioLean.Immune.CL\n')
    return out.getvalue()


def emit_go(terms, cells, entities, gofn, years, camfn, mousefn, deffn, srchfn, ldfn):
    """The GO-derived functions (G2.14), one list per cell that has any."""
    codes = sorted({code for d in gofn.values() for ev in d.values() for _, code, _, _ in ev})
    n_st = sum(len(d) for d in gofn.values())
    out = io.StringIO()
    out.write('import BioLean.Lib.Immune.CellEntities\n\n')
    out.write(f'''/-! # Cell Ontology immune cells: functions from GO annotations

Generated by `scripts/immunology/import_cl.py` from the human GAF of GO release {bl.GO_RELEASE}. Do not edit.

Task G2.14. A GAF line whose annotation extension says its process or molecular function `occurs_in` one of the G2
immune cells, and which cites a PMID, gives `cell capable_of term`: some cell of the type did the term, which at class
level is CL's own reading of `capable_of` (a disposition), not `contains process`. Only the exact cell named is used.
Each evidence item is one paper, GO code and gene product; its kind and ECO id come from
`data/evidence/evidence_codes.tsv`. {n_st} statements on {len(gofn)} cells, from {len(codes)} GO codes. -/

namespace BioLean.Immune.CL
open BioLean

def goRelease : String := "GO release {bl.GO_RELEASE}"

''')
    for code in codes:
        e = lookup(code)
        out.write(f'/-- GO {code}: {e.eco_label} ({e.eco_id}). -/\n'
                  f'def go{code} (pmid year : Nat) (gene qual : String) : Evidence :=\n'
                  f'  {{ pmid, year, kind := {e.lean_kind}, eco := some {lean_str(e.eco_id)},\n'
                  f'    note := s!"GO {code}: {{gene}} {{qual}} this term, occurs_in this cell; {{goRelease}}" }}\n\n')
    out.write('''/-- A function of a cell from GO annotations: `cell capable_of term`, with their papers. -/
def goStmt (c : Claim) (ev : List Evidence) : Statement :=
  { id := s!"GO-CL:{c}", text := toString c, claim := c, evidence := ev }

def goCapableOfP (a : Entity .cellType) (b : Entity .process) := goStmt (.rel Rel.capableOf a b)
def goCapableOfF (a : Entity .cellType) (b : Entity .function) := goStmt (.rel Rel.capableOf a b)

''')
    for cid in cells:
        if cid not in gofn: continue
        c = lean_name(cid)
        out.write(f'/-- {terms[cid]["name"]} -/\ndef go_{c} : List Statement := [\n  ')
        items = []
        for g, ev in sorted(gofn[cid].items()):
            evs = ',\n     '.join(f'go{code} {p} {years[p]} {lean_str(gene)} {lean_str(q)}' for p, code, gene, q in ev)
            items.append(f'{GO_KIND_HELPER[entities[g]]} {c} {lean_name(g)}\n    [{evs}]')
        out.write(',\n  '.join(items) + ']\n\n')
    write_gocam(out, terms, cells, camfn, years)
    write_mouse(out, terms, cells, entities, mousefn, years)
    write_deftext(out, terms, cells, deffn, years)
    write_search(out, terms, cells, srchfn, years)
    write_logdef(out, terms, cells, ldfn, years)
    out.write('end BioLean.Immune.CL\n')
    return out.getvalue()


def write_gocam(out, terms, cells, camfn, years):
    """The GO-CAM-derived functions (G2.17), one list per cell that has any."""
    ecos = sorted({eco for d in camfn.values() for ev in d.values() for eco, _, _ in ev})
    out.write(f'''/-! ## Functions from GO-CAM models (task G2.17)

An activity or process of a production human GO-CAM model that occurs_in one of the cells, directly or through part_of
edges (`scripts/immunology/import_gocam.py`), gives `cell capable_of term`, with the evidence of those edges: ECO class,
paper (0 for a GO_REF, which the note names) and model. Kept only when an item cites a paper.
{sum(len(d) for d in camfn.values())} statements on {len(camfn)} cells. -/

def camRelease : String := "GO-CAM, GO release {bl.GO_RELEASE}"

''')
    for eco in ecos:
        e = lookup(eco)
        out.write(f'/-- {eco}: {e.eco_label}. -/\n'
                  f'def cam{eco.split(":")[1]} (pmid year : Nat) (ref m : String) : Evidence :=\n'
                  f'  {{ pmid, year, kind := {e.lean_kind}, eco := some {lean_str(e.eco_id)},\n'
                  f'    note := s!"gomodel:{{m}} {{ref}}, occurs_in this cell; {{camRelease}}" }}\n\n')
    out.write('''def camStmt (c : Claim) (ev : List Evidence) : Statement :=
  { id := s!"GOCAM-CL:{c}", text := toString c, claim := c, evidence := ev }

def camCapableOfP (a : Entity .cellType) (b : Entity .process) := camStmt (.rel Rel.capableOf a b)
def camCapableOfF (a : Entity .cellType) (b : Entity .function) := camStmt (.rel Rel.capableOf a b)

''')
    for cid in cells:
        if cid not in camfn: continue
        c = lean_name(cid)
        items = []
        for (g, k), ev in sorted(camfn[cid].items()):
            evs = ',\n     '.join(x[2] for x in sorted(cam_item(eco, r, m, years) for eco, r, m in ev))
            items.append(f'camCapableOf{"P" if k == "process" else "F"} {c} {lean_name(g)}\n    [{evs}]')
        out.write(f'/-- {terms[cid]["name"]} -/\ndef gocam_{c} : List Statement := [\n  ' + ',\n  '.join(items) + ']\n\n')


def write_mouse(out, terms, cells, entities, mousefn, years):
    """The functions from MGI's mouse GAF (G2.17), one list per cell that has any, each in a mouse context."""
    codes = sorted({code for d in mousefn.values() for ev in d.values() for _, code, _, _ in ev})
    out.write(f'''/-! ## Functions from mouse GO annotations (task G2.17)

The same reading of MGI's GAF (`MOUSE-mod.gaf.gz`, GO release {bl.GO_RELEASE}): a line whose extension says its term
`occurs_in` one of the cells, citing a PMID, gives `capable_of term` with the cell in a mouse context as subject
(`in_taxon` Mus musculus), and each evidence item sets `taxon := mouse`, so `Statement.taxonConsistent` holds. Whether
a mouse paper counts for human immunology is task G2.4's question; the cells share is pinned with and without these.
{sum(len(d) for d in mousefn.values())} statements on {len(mousefn)} cells, from {len(codes)} GO codes. -/

def mgiRelease : String := "MGI GAF, GO release {bl.GO_RELEASE}"

''')
    for code in codes:
        e = lookup(code)
        out.write(f'/-- GO {code} (mouse): {e.eco_label} ({e.eco_id}). -/\n'
                  f'def mgi{code} (pmid year : Nat) (gene qual : String) : Evidence :=\n'
                  f'  {{ pmid, year, kind := {e.lean_kind}, eco := some {lean_str(e.eco_id)}, taxon := some Taxa.mouse,\n'
                  f'    note := s!"GO {code}: {{gene}} {{qual}} this term, occurs_in this cell; {{mgiRelease}}" }}\n\n')
    out.write('''/-- A cell type in a mouse context: `cell ⊓ in_taxon Mus musculus`. -/
def inMouse (a : Entity .cellType) : Entity .cellType := a.inCtx { taxon := Taxa.mouse }

def mgiStmt (c : Claim) (ev : List Evidence) : Statement :=
  { id := s!"MGI-CL:{c}", text := toString c, claim := c, evidence := ev }

def mgiCapableOfP (a : Entity .cellType) (b : Entity .process) := mgiStmt (.rel Rel.capableOf (inMouse a) b)
def mgiCapableOfF (a : Entity .cellType) (b : Entity .function) := mgiStmt (.rel Rel.capableOf (inMouse a) b)

''')
    helper = {'process': 'mgiCapableOfP', 'function': 'mgiCapableOfF'}
    for cid in cells:
        if cid not in mousefn: continue
        c = lean_name(cid)
        items = []
        for g, ev in sorted(mousefn[cid].items()):
            evs = ',\n     '.join(f'mgi{code} {p} {years[p]} {lean_str(gene)} {lean_str(q)}' for p, code, gene, q in ev)
            items.append(f'{helper[entities[g]]} {c} {lean_name(g)}\n    [{evs}]')
        out.write(f'/-- {terms[cid]["name"]} -/\ndef mgi_{c} : List Statement := [\n  ' + ',\n  '.join(items) + ']\n\n')
    out.write('''/-! Every mouse function names the mouse as its subject's taxon, as its evidence does. A lint run at build time:
`taxonConsistent` reads curies as strings, which the kernel does not reduce. -/
#guard (''' + ' ++ '.join(f'mgi_{lean_name(c)}' for c in cells if c in mousefn) + ''').all Statement.taxonConsistent

''')


def write_deftext(out, terms, cells, deffn, years):
    """The functions from the cells' own CL definition text (G2.17b), one list per cell that has any."""
    e = lookup(DEF_ECO)
    out.write(f'''/-! ## Functions from the definition's own text (task G2.17b)

A cheap model read the CL text definition of each cell with a definition paper and a marker but no function, named the
GO biological process the definition says the cell performs, and checked it against the abstract of each paper the
definition cites; the quote it gave is in that abstract word for word, and Opus rechecked it and named the species of the
evidence (`scripts/immunology/def_functions.py`; on a sample of 40 the pipeline agreed with a reading by Opus 5.5 on 38,
`data/immunology/cell_def_functions_reference.tsv`). Each accepted row gives `cell capable_of process`, with the one
paper whose abstract supports it; when that evidence is in mouse cells the subject is the cell in a mouse context and
the evidence item sets `taxon := mouse`, as for MGI's functions above. {sum(len(d) for d in deffn.values())}
statements on {len(deffn)} cells. -/

def defRelease : String := "Cell Ontology {RELEASE}"

/-- A paper whose abstract says the cell does what its CL definition says. {DEF_ECO}: {e.eco_label}. -/
def defText (pmid year : Nat) (phrase quote : String) (taxon : Option (Entity .taxon) := none) : Evidence :=
  {{ pmid, year, kind := .{e.kind}, eco := some "{DEF_ECO}", taxon,
    note := s!"CL definition says \\"{{phrase}}\\"; the abstract says \\"{{quote}}\\" (model-checked, G2.17b); {{defRelease}}" }}

def defStmt (c : Claim) (ev : List Evidence) : Statement :=
  {{ id := s!"CLdef-CL:{{c}}", text := toString c, claim := c, evidence := ev }}

def defCapableOfP (a : Entity .cellType) (b : Entity .process) := defStmt (.rel Rel.capableOf a b)
def defMouseCapableOfP (a : Entity .cellType) (b : Entity .process) := defStmt (.rel Rel.capableOf (inMouse a) b)

''')
    for cid in cells:
        if cid not in deffn: continue
        c = lean_name(cid)
        items = [f'{"defMouseCapableOfP" if t == "mouse" else "defCapableOfP"} {c} {lean_name(g)}\n    [defText {p} {years[p]} '
                 f'{lean_str(ph)} {lean_str(q)}{" (some Taxa.mouse)" if t == "mouse" else ""}]'
                 for g, p, ph, q, t in sorted(deffn[cid])]
        out.write(f'/-- {terms[cid]["name"]} -/\ndef deftext_{c} : List Statement := [\n  ' + ',\n  '.join(items) + ']\n\n')
    if deffn: out.write('#guard (' + ' ++ '.join(f'deftext_{lean_name(c)}' for c in cells if c in deffn) +
                        ').all Statement.taxonConsistent\n\n')


def write_search(out, terms, cells, srchfn, years):
    """The functions the definition states, with a paper from a Europe PMC search (G2.17d), one list per cell."""
    if not srchfn: return
    out.write(f'''/-! ## Functions the definition states, with a paper found by search (task G2.17d)

For the cells whose CL definition states a function that no abstract it cites showed (G2.17b), the G3.5 search
(`scripts/evidence/link_evidence.py`) looked in Europe PMC for a paper saying this cell type does that process; Haiku
marked each quote, Opus rechecked those Haiku marked sound, and the species of the cells was read from the quote and
abstract (`scripts/immunology/function_papers.py`, `data/immunology/cell_function_papers.tsv`). Each accepted quote
gives `cell capable_of process` with its paper ({DEF_ECO}); mouse-cell evidence is stated in a mouse context, as above.
{sum(len(d) for d in srchfn.values())} statements on {len(srchfn)} cells. -/

/-- A paper a search found saying the cell does what its CL definition says. -/
def fnPaper (pmid year : Nat) (phrase quote : String) (taxon : Option (Entity .taxon) := none) : Evidence :=
  {{ pmid, year, kind := .{lookup(DEF_ECO).kind}, eco := some "{DEF_ECO}", taxon,
    note := s!"CL definition says \\"{{phrase}}\\"; the paper says \\"{{quote}}\\" (found by search, Haiku and Opus checked, G2.17d)" }}

def fnStmt (c : Claim) (ev : List Evidence) : Statement :=
  {{ id := s!"CLfn-CL:{{c}}", text := toString c, claim := c, evidence := ev }}

def fnCapableOfP (a : Entity .cellType) (b : Entity .process) := fnStmt (.rel Rel.capableOf a b)
def fnMouseCapableOfP (a : Entity .cellType) (b : Entity .process) := fnStmt (.rel Rel.capableOf (inMouse a) b)

''')
    for cid in cells:
        if cid not in srchfn: continue
        c = lean_name(cid)
        items = [f'{"fnMouseCapableOfP" if t == "mouse" else "fnCapableOfP"} {c} {lean_name(g)}\n    [fnPaper {p} {years[p]} '
                 f'{lean_str(ph)} {lean_str(q)}{" (some Taxa.mouse)" if t == "mouse" else ""}]'
                 for g, p, ph, q, t in sorted(srchfn[cid])]
        out.write(f'/-- {terms[cid]["name"]} -/\ndef fnpaper_{c} : List Statement := [\n  ' + ',\n  '.join(items) + ']\n\n')
    out.write('#guard (' + ' ++ '.join(f'fnpaper_{lean_name(c)}' for c in cells if c in srchfn) +
              ').all Statement.taxonConsistent\n\n')


def write_logdef(out, terms, cells, ldfn, years):
    """The functions through GO's logical definitions (G2.17c), one list per cell that has any."""
    codes = sorted({code for d in ldfn.values() for ev in d.values() for _, code, _, _ in ev})
    out.write(f'''/-! ## Functions through GO's logical definitions (task G2.17c)

go-plus (GO release {bl.GO_RELEASE}) defines some processes on a cell: T cell activation has primary input T cell,
basophil chemotaxis results in movement of basophil. A human GAF line annotated to such a term itself, citing a PMID,
gives the cell a function with that paper and GO code: `capable_of` when the cell does the process or it happens in the
cell (occurs in, results in movement of, process has causal agent, has participant), `participates_in` when the
cell is what the process acts on (has primary input, acts on population of). Terms that make the cell (differentiation,
development, commitment) are left out: the cell is their product. {sum(len(d) for d in ldfn.values())} statements on
{len(ldfn)} cells, from {len(codes)} GO codes. -/

''')
    for code in codes:
        e = lookup(code)
        out.write(f'/-- GO {code} through a logical definition: {e.eco_label} ({e.eco_id}). -/\n'
                  f'def ld{code} (pmid year : Nat) (gene qual prop : String) : Evidence :=\n'
                  f'  {{ pmid, year, kind := {e.lean_kind}, eco := some {lean_str(e.eco_id)},\n'
                  f'    note := s!"GO {code}: {{gene}} {{qual}} this term, which GO defines as {{prop}} this cell; {{goRelease}}" }}\n\n')
    out.write('''def ldStmt (c : Claim) (ev : List Evidence) : Statement :=
  { id := s!"GOdef-CL:{c}", text := toString c, claim := c, evidence := ev }

def ldCapableOfP (a : Entity .cellType) (b : Entity .process) := ldStmt (.rel Rel.capableOf a b)
def ldParticipatesInP (a : Entity .cellType) (b : Entity .process) := ldStmt (.rel ⟨.ro, 56, false⟩ a b)

''')
    for cid in cells:
        if cid not in ldfn: continue
        c = lean_name(cid)
        items = []
        for (g, helper, prop), ev in sorted(ldfn[cid].items()):
            evs = ',\n     '.join(f'ld{code} {p} {years[p]} {lean_str(gene)} {lean_str(q)} {lean_str(LOGDEF[prop][1])}'
                                   for p, code, gene, q in ev)
            items.append(f'{helper} {c} {lean_name(g)}\n    [{evs}]')
        out.write(f'/-- {terms[cid]["name"]} -/\ndef logdef_{c} : List Statement := [\n  ' + ',\n  '.join(items) + ']\n\n')


def emit_markers(terms, cells, hub, years):
    """The HuBMAP ASCT+B markers (G2.16c), one list per cell that has any."""
    e = lookup(DEF_ECO)
    n_st = sum(len(d) for d in hub.values())
    out = io.StringIO()
    out.write('import BioLean.Lib.Immune.CellEntities\n\n')
    out.write(f'''/-! # Cell Ontology immune cells: markers from HuBMAP's ASCT+B tables

Generated by `scripts/immunology/import_cl.py` from `data/immunology/asctb_markers.tsv` (`import_asctb.py`). Do not edit.

Task G2.16c. HuBMAP's Anatomical Structures, Cell Types and Biomarkers tables (CC BY 4.0) give each cell type of an
organ its marker genes and proteins (HGNC) and the references that support the row. A marker whose row cites a paper
with a PubMed record gives `cell expresses gene` (RO:0002292), one evidence item per paper and table: {DEF_ECO},
{e.eco_label}. The note names the table and version, whether the table lists it as a protein (antibody) or RNA marker,
and the species of the paper by its MeSH headings. The paper is cited for the row as a whole; that it shows this
marker has not been checked (task G2.7). {n_st} statements on {len(hub)} cells. -/

namespace BioLean.Immune.CL
open BioLean

/-- A paper an ASCT+B table's row cites for the cell's markers. -/
def hub (pmid year : Nat) (table type species : String) : Evidence :=
  {{ pmid, year, kind := .{e.kind}, eco := some "{DEF_ECO}",
    note := s!"HuBMAP ASCT+B {{table}} cites this paper for the cell's {{type}} markers; paper species: {{species}}" }}

def hubStmt (c : Claim) (ev : List Evidence) : Statement :=
  {{ id := s!"ASCTB-CL:{{c}}", text := toString c, claim := c, evidence := ev }}

def hubExpresses (a : Entity .cellType) (b : Entity .gene) := hubStmt (.rel ⟨.ro, 2292, false⟩ a b)

''')
    for cid in cells:
        if cid not in hub: continue
        c = lean_name(cid)
        items = []
        for g, (_, ev) in sorted(hub[cid].items()):
            evs = ',\n     '.join(f'hub {p} {years[p]} {lean_str(t)} {lean_str("protein" if ty == "protein" else "RNA" if ty == "gene" else "protein and RNA")} '
                                   f'{lean_str(sp.replace("|", " and ") or "not given")}' for p, t, ty, sp in ev)
            items.append(f'hubExpresses {c} {lean_name(g)}\n    [{evs}]')
        out.write(f'/-- {terms[cid]["name"]} -/\ndef hubmap_{c} : List Statement := [\n  ' + ',\n  '.join(items) + ']\n\n')
    out.write('end BioLean.Immune.CL\n')
    return out.getvalue()


def emit_quotes(terms, cells, entities, quotes, years):
    """The checked quotes (G2.16b): per cell with any, its quoted lineage, markers and functions."""
    e = lookup(DEF_ECO)
    used = sorted({(r, entities[o], m) for d in quotes.values() for _, r, o, m in d})
    out = io.StringIO()
    out.write('import BioLean.Lib.Immune.CellGOFunctions\n\n')
    out.write(f'''/-! # Cell Ontology immune cells: checked quotes for lineage, markers and functions

Generated by `scripts/immunology/import_cl.py` from `data/immunology/cell_quotes.tsv` (`cell_quotes.py`). Do not edit.

Task G2.16b. For the cells with lineage, a marker and a function in CL but no definition paper, Haiku searched Europe
PMC (seeded with the papers the repository already holds for the cell) for a quote that states the cell's CL lineage,
one of its CL markers or one of its CL functions; each quote is in its paper word for word, and Opus rechecked every
quote Haiku passed. A quote both pass gives that CL statement with the paper as evidence: {DEF_ECO}, {e.eco_label}.
When the quote is about mouse cells the subject is the cell in a mouse context and the item sets `taxon := mouse`.
{sum(len(d) for d in quotes.values())} statements on {len(quotes)} cells. No person has checked these marks. -/

namespace BioLean.Immune.CL
open BioLean

/-- A paper whose quote states the statement, found by Haiku and rechecked by Opus. -/
def quote (pmid year : Nat) (q species : String) (taxon : Option (Entity .taxon) := none) : Evidence :=
  {{ pmid, year, kind := .{e.kind}, eco := some "{DEF_ECO}", taxon,
    note := s!"the paper says \\"{{q}}\\" (model-checked, G2.16b); cells: {{species}}" }}

def quoteStmt (c : Claim) (ev : List Evidence) : Statement :=
  {{ id := s!"quote-CL:{{c}}", text := toString c, claim := c, evidence := ev }}

''')
    for r, k, m in used:
        out.write(f'def {quote_helper(r, k, m)} (a : Entity .cellType) (b : Entity .{k}) := '
                  f'quoteStmt (.rel {QUOTE_REL[r]} {"(inMouse a)" if m else "a"} b)\n')
    out.write('\n')
    for cid in cells:
        if cid not in quotes: continue
        c = lean_name(cid)
        lists = []
        for g in GROUPS:
            items = []
            for (gg, r, o, m), ev in sorted(quotes[cid].items()):
                if gg != g: continue
                evs = ',\n     '.join(f'quote {p} {years[p]} {lean_str(q)} {lean_str(sp)}{" (some Taxa.mouse)" if m else ""}'
                                      for p, q, sp in sorted(ev))
                items.append(f'{quote_helper(r, entities[o], m)} {c} {lean_name(o)}\n    [{evs}]')
            lists.append('[' + ',\n   '.join(items) + ']')
        out.write(f'/-- {terms[cid]["name"]}: lineage, markers, functions -/\n'
                  f'def quoted_{c} : List Statement × List Statement × List Statement :=\n  (' + ',\n   '.join(lists) + ')\n\n')
    if quotes:
        out.write('#guard (' + ' ++ '.join(f'(quoted_{lean_name(c)}.1 ++ quoted_{lean_name(c)}.2.1 ++ quoted_{lean_name(c)}.2.2)'
                                         for c in cells if c in quotes) + ').all Statement.taxonConsistent\n\n')
    out.write('end BioLean.Immune.CL\n')
    return out.getvalue()


def quote_helper(rel, kind, mouse):
    stem = RELS[rel][1]
    return f'q{"Mouse" if mouse else ""}{stem[0].upper()}{stem[1:]}{kind[0].upper()}{kind[1:]}'


def cam_item(eco, ref, model, years):
    """(sort key, Lean evidence) of one GO-CAM item: papers first; another reference keeps paper id 0 and is named."""
    p, n = import_gocam.pmid(ref), eco.split(':')[1]
    if p in import_gocam.KNOWN: return (0, p, f'cam{n} {p} {years[p]} "" {lean_str(model)}')
    return (1, 0, f'cam{n} 0 0 {lean_str(ref)} {lean_str(model)}')


def emit_cells(terms, cells, facts, sha, counts, papers, years, gofn, camfn, mousefn, deffn, srchfn, ldfn, hub, quotes):
    n, ev, dev = len(cells), lookup(ECO), lookup(DEF_ECO)
    out = io.StringIO()
    out.write('import BioLean.Lib.Immune.CellGOFunctions\nimport BioLean.Lib.Immune.CellMarkers\nimport BioLean.Lib.Immune.CellQuotes\n\n')
    out.write(HEADER.format(what='lineage, markers and functions', release=RELEASE, sha=sha[:12], doc=f'''
For each of the {n} immune cells of the G2 list (`data/immunology/cells.tsv`), the CL axioms on its own term:
lineage (is_a, develops_from), markers (plasma membrane parts, present, absent, high or low; expresses) and
functions (capable_of, participates_in). `lacks_plasma_membrane_part` is CL's shortcut for a negation and is stated as
`notRel has_plasma_membrane_part`. Each statement has one evidence item, kind `curatedDb`, whose note names the CL
term, how CL states it (`How`: a subclass axiom, part of the term's equivalence axiom, or an edge CL's reasoner
inferred from its curated axioms) and the release. That item carries no paper id.

Papers (task G2.12): when the cell's CL text definition cites papers (`PMID:` xrefs on its `def:` line; or `PMCID:` or
`DOI:` xrefs with a PubMed record, task G2.16), `Cell.cite`
adds each to every statement of the cell, as a second evidence item: {DEF_ECO}, {dev.eco_label}.
The paper is cited for the definition as a whole; that it supports each statement has not been checked (task G2.7).

Functions from GO annotations (task G2.14, `CellGOFunctions.lean`): `Cell.go` adds them after `Cell.cite`, so they
carry their own papers and not the definition's. {counts["go"]} cells have one from the human GAF; {counts["mouse"]} from
MGI's mouse GAF (task G2.17), stated for the cell in a mouse context with mouse evidence; {counts["deftext"]} from their own
definition's text, checked against a cited abstract (task G2.17b); {counts["search"]} from the same text, with a paper
found by a search (task G2.17d); {counts["logdef"]} through GO's logical definitions,
from human GAF lines to a process GO defines on the cell (task G2.17c).

Markers from HuBMAP's ASCT+B tables (task G2.16c, `CellMarkers.lean`): `Cell.mark` adds them after `Cell.cite`, so they
carry the papers the table's row cites, not the definition's. {counts["hubmap"]} cells have one ({counts["hubmap_new"]} with no
CL marker).

Checked quotes (task G2.16b, `CellQuotes.lean`): `Cell.quote` adds, after `Cell.cite`, CL statements of the cells
with no definition paper whose quote Haiku found and Opus rechecked, and the pinned candidate functions (G2.17h) and
markers (G2.18a, `expresses`) of cells that have none in CL, once a quote is checked: {counts["quoted"]} cells have one.

The relation and kinds of each statement are fixed by its helper, so `Rel.accepts` is decided once per helper,
not once per statement: that keeps this file quick to build.

Stated, by CL axioms and GO annotations: {counts["lineage"]} of {n} cells with their lineage; {counts["markers"]} with a
marker, {counts["functions"]} with a function, {counts["all"]} with all three. The plan's G2 cells layer counts a cell when all
three are stated, each with a paper id or checked quote (`docs/plan-2026-12-goals.md` 2.3).
{counts["paper"]} of {n} cells have a definition citing a paper, {counts["lineage_paper"]} a paper on their lineage with the checked
quotes (`with_paper`); with all three and a paper, the G2 cells share:
{counts["all_paper"]} of {n} (`with_all_paper`); without mouse evidence, {counts["all_paper_no_mouse"]}.'''))
    out.write('''
namespace BioLean.Immune.CL
open BioLean

def release : String := "Cell Ontology ''' + RELEASE + '''"

/-- How CL states an axiom. -/
inductive How
  | subclass     -- asserted on the term
  | equivalence  -- a differentia of the term's equivalence axiom: defining, hence also necessary
  | inferred     -- an edge CL's reasoner added from its curated axioms (`is_inferred="true"`)

def How.note : How → String
  | .subclass => "subclass axiom"
  | .equivalence => "equivalence axiom"
  | .inferred => "inferred by the CL reasoner"

/-- One CL axiom as evidence: the cell's term, which axiom, and the release. ''' + f'{ECO} ({ev.eco_label}) gives the kind, by `data/evidence/evidence_codes.tsv`.' + ''' -/
def src (cell : Entity .cellType) (h : How) : Evidence :=
  { pmid := 0, year := 2026, kind := .''' + ev.kind + ''', eco := some "''' + ECO + '''",
    note := s!"{cell.curie} {h.note}, {release}" }

def stmt (cell : Entity .cellType) (h : How) (c : Claim) : Statement :=
  { id := s!"CL:{c}", text := toString c, claim := c, evidence := [src cell h] }

/-- A paper the CL text definition of a cell cites. ''' + f'{DEF_ECO} gives the kind:\n{dev.eco_label}.' + ''' -/
def defPaper (cell : Entity .cellType) (pmid year : Nat) : Evidence :=
  { pmid, year, kind := .''' + dev.kind + ''', eco := some "''' + DEF_ECO + '''",
    note := s!"cited by the CL definition of {cell.curie}, {release}; not checked against this statement" }

def hasPMPart : Rel := ⟨.ro, 2104, false⟩
def hasPMHigh : Rel := ⟨.ro, 15015, false⟩
def hasPMLow : Rel := ⟨.ro, 15016, false⟩
def expressesR : Rel := ⟨.ro, 2292, false⟩
def developsFromR : Rel := ⟨.ro, 2202, false⟩
def participatesInR : Rel := ⟨.ro, 56, false⟩

abbrev E := Entity
def isA (e : How) (a b : E .cellType) := stmt a e (.rel Rel.isA a b)
def developsFrom (e : How) (a b : E .cellType) := stmt a e (.rel developsFromR a b)
def pmPartP (e : How) (a : E .cellType) (b : E .protein) := stmt a e (.rel hasPMPart a b)
def pmPartC (e : How) (a : E .cellType) (b : E .component) := stmt a e (.rel hasPMPart a b)
def noPmPartP (e : How) (a : E .cellType) (b : E .protein) := stmt a e (.notRel hasPMPart a b)
def noPmPartC (e : How) (a : E .cellType) (b : E .component) := stmt a e (.notRel hasPMPart a b)
def pmHighP (e : How) (a : E .cellType) (b : E .protein) := stmt a e (.rel hasPMHigh a b)
def pmHighC (e : How) (a : E .cellType) (b : E .component) := stmt a e (.rel hasPMHigh a b)
def pmLowP (e : How) (a : E .cellType) (b : E .protein) := stmt a e (.rel hasPMLow a b)
def pmLowC (e : How) (a : E .cellType) (b : E .component) := stmt a e (.rel hasPMLow a b)
def expressesP (e : How) (a : E .cellType) (b : E .protein) := stmt a e (.rel expressesR a b)
def capableOfP (e : How) (a : E .cellType) (b : E .process) := stmt a e (.rel Rel.capableOf a b)
def capableOfF (e : How) (a : E .cellType) (b : E .function) := stmt a e (.rel Rel.capableOf a b)
def participatesInP (e : How) (a : E .cellType) (b : E .process) := stmt a e (.rel participatesInR a b)

/-- One immune cell and its imported statements. -/
structure Cell where
  cell : Entity .cellType
  lineage : List Statement
  markers : List Statement
  functions : List Statement

/-- Add the papers (PMID, year) the cell's CL definition cites to every statement of the cell. -/
def Cell.cite (papers : List (Nat × Nat)) (c : Cell) : Cell :=
  let add (s : Statement) : Statement := { s with evidence := s.evidence ++ papers.map fun (p, y) => defPaper c.cell p y }
  { c with lineage := c.lineage.map add, markers := c.markers.map add, functions := c.functions.map add }

/-- Add the functions GO annotations give the cell (G2.14); after `Cell.cite`, so they keep only their own papers. -/
def Cell.go (fs : List Statement) (c : Cell) : Cell := { c with functions := c.functions ++ fs }

/-- Add the markers HuBMAP's ASCT+B tables give the cell (G2.16c); after `Cell.cite`, so they keep only their own papers. -/
def Cell.mark (ms : List Statement) (c : Cell) : Cell := { c with markers := c.markers ++ ms }

/-- Add the checked quotes' lineage, markers and functions (G2.16b); after `Cell.cite`, so they keep only their own papers. -/
def Cell.quote (q : List Statement × List Statement × List Statement) (c : Cell) : Cell :=
  { c with lineage := c.lineage ++ q.1, markers := c.markers ++ q.2.1, functions := c.functions ++ q.2.2 }

def hasPaper (l : List Statement) : Bool := l.any (·.evidence.any (·.pmid != 0))

/-- The statements with no mouse evidence (G2.17, G2.16b). -/
def noMouse (l : List Statement) : List Statement := l.filter (·.evidence.all (·.taxon.isNone))

/-- The G2 bar for a cell: lineage, a marker and a function, each with a paper. -/
def Cell.withPaper (c : Cell) : Bool := hasPaper c.lineage && hasPaper c.markers && hasPaper c.functions

/-- The same bar, counting only statements with no mouse evidence (G2.17, G2.16b), for the share without them. -/
def Cell.withPaperNoMouse (c : Cell) : Bool :=
  hasPaper (noMouse c.lineage) && hasPaper (noMouse c.markers) && hasPaper (noMouse c.functions)

''')
    for cid in cells:
        c = lean_name(cid)
        cite = f'Cell.cite [{", ".join(f"({p}, {years[p]})" for p in papers[cid])}] ' if papers[cid] else ''
        fns = [f'go_{c}'] * (cid in gofn) + [f'gocam_{c}'] * (cid in camfn) + [f'mgi_{c}'] * (cid in mousefn) + \
            [f'deftext_{c}'] * (cid in deffn) + [f'fnpaper_{c}'] * (cid in srchfn) + [f'logdef_{c}'] * (cid in ldfn)
        if fns: cite = f'Cell.go {fns[0] if len(fns) == 1 else "(" + " ++ ".join(fns) + ")"} <| ' + cite
        if cid in hub: cite = f'Cell.mark hubmap_{c} <| ' + cite
        if cid in quotes: cite = f'Cell.quote quoted_{c} <| ' + cite
        out.write(f'/-- {terms[cid]["name"]} -/\ndef cell_{c} : Cell := {cite}⟨{c},\n')
        for i, g in enumerate(GROUPS):
            items = [f'{"no" + h[0].upper() + h[1:] if neg else h} {"." + how} {c} '
                     f'{lean_name(o)}' for r, o, how, h, neg in facts[cid][g]]
            sep = ',\n' if i < 2 else '⟩\n'
            out.write('  [' + ',\n   '.join(items) + ']' + sep)
        out.write('\n')
    out.write(f'/-- The {n} cells of the G2 list, in its order. -/\ndef cells : List Cell := [\n  ')
    out.write(',\n  '.join(f'cell_{lean_name(c)}' for c in cells))
    out.write(']\n\n')
    out.write(f'''/-! The G2 cells share, pinned: the counts the script printed, checked by the kernel. -/
theorem cells_length : cells.length = {n} := by decide +kernel
theorem with_lineage : (cells.filter (!·.lineage.isEmpty)).length = {counts["lineage"]} := by decide +kernel
theorem with_markers : (cells.filter (!·.markers.isEmpty)).length = {counts["markers"]} := by decide +kernel
theorem with_functions : (cells.filter (!·.functions.isEmpty)).length = {counts["functions"]} := by decide +kernel
theorem with_all : (cells.filter fun c => !c.lineage.isEmpty && !c.markers.isEmpty && !c.functions.isEmpty).length =
    {counts["all"]} := by decide +kernel
theorem with_paper : (cells.filter (hasPaper ·.lineage)).length = {counts["lineage_paper"]} := by decide +kernel
theorem with_all_paper : (cells.filter Cell.withPaper).length = {counts["all_paper"]} := by decide +kernel
theorem with_all_paper_no_mouse : (cells.filter Cell.withPaperNoMouse).length = {counts["all_paper_no_mouse"]} :=
  by decide +kernel

end BioLean.Immune.CL
''')
    return out.getvalue()


PROCESS_COLS = ['process', 'subject', 'route', 'relation', 'species', 'papers']


def process_rows(cells, facts, papers, go_terms, gofn, camfn, mousefn, deffn, srchfn, ldfn, quotes):
    """The rows of cells_processes.tsv (task G2.19a): one per GO process, cell and route that states the cell does the
    process, with the species of its evidence (human, mouse or unstated) and its papers. `import_go.py` counts a process
    of the G2 list as stated when a row has a paper and is not mouse. Route `cl` is a CL axiom, whose papers are the
    ones its cell's definition cites (G2.12), not checked against the statement; the other routes name their own."""
    out = set()
    proc = lambda g: go_terms.get(g, {}).get('namespace') == 'biological_process'
    rel = {'RO:0002215': 'capable_of', 'RO:0000056': 'participates_in'}
    pm = lambda ps: '|'.join(map(str, sorted(set(ps))))
    for c in cells:
        for r, o, *_ in facts[c]['functions']:
            if proc(o): out.add((o, c, 'cl', rel[r], 'unstated', pm(papers[c])))
        for route, d, sp in (('go', gofn, 'human'), ('mouse_go', mousefn, 'mouse')):
            for g, ev in d.get(c, {}).items():
                if proc(g): out.add((g, c, route, 'capable_of', sp, pm(p for p, *_ in ev)))
        for (g, _), ev in camfn.get(c, {}).items():
            ps = [p for _, ref, _ in ev if (p := import_gocam.pmid(ref)) in import_gocam.KNOWN]
            if proc(g) and ps: out.add((g, c, 'gocam', 'capable_of', 'human', pm(ps)))
        for (g, helper, _), ev in ldfn.get(c, {}).items():
            out.add((g, c, 'logdef', 'participates_in' if 'Participates' in helper else 'capable_of', 'human',
                     pm(p for p, *_ in ev)))
        for route, d in (('deftext', deffn), ('search', srchfn)):
            for g, p, _, _, taxon in d.get(c, []): out.add((g, c, route, 'capable_of', taxon, str(p)))
        for (group, r, o, mouse), ev in quotes.get(c, {}).items():
            if group == 'functions' and proc(o):
                sp = 'mouse' if mouse else 'human' if all(s == 'human' for *_, s in ev) else 'unstated'
                out.add((o, c, 'quote', rel[r], sp, pm(p for p, *_ in ev)))
    # one row per (process, cell, route, relation, species): papers of duplicate keys merged
    merged = collections.defaultdict(set)
    for *k, ps in out: merged[tuple(k)] |= {int(p) for p in ps.split('|') if p}
    rows = io.StringIO()
    w = csv.writer(rows, delimiter='\t', lineterminator='\n')
    w.writerow(PROCESS_COLS)
    for k in sorted(merged): w.writerow([*k, pm(merged[k])])
    return rows.getvalue()


def main():
    ap = argparse.ArgumentParser(description=__doc__.split('\n')[0])
    ap.add_argument('--check', action='store_true')
    check = ap.parse_args().check
    path = fetch()
    sha = bl.sha256(path)
    (terms, cells, facts, entities, left_out, papers, gofn, go_left, camfn, by_ref, pmid_of, mousefn, mouse_left, deffn,
     srchfn, ldfn, ld_left, hub) = build(path, check)
    cmk = candidate_markers(terms, hub)
    quotes, q_left = cell_quotes(set(cells), facts, cmk)
    has = {g: {c for c in cells if facts[c][g]} for g in GROUPS}
    cl_mark = set(has['markers'])
    has['markers'] |= hub.keys()
    # G2.18a: a candidate marker counts only with a checked quote, so a cell's marker may come from a quote alone
    q_mk = {c for c, d in quotes.items() if any(g == 'markers' and (c, o) in cmk for g, _, o, _ in d)}
    q_mk_h = {c for c, d in quotes.items() if any(g == 'markers' and (c, o) in cmk and not m for g, _, o, m in d)}
    has['markers'] |= q_mk
    marker_route = cl_mark | hub.keys() | {c for c, _ in cmk}
    cl_fn = set(has['functions'])
    before = {c for c in cells if papers[c] and facts[c]['markers'] and not facts[c]['functions'] and c not in gofn}
    q_fn = {c for c, d in quotes.items() if any(g == 'functions' for g, *_ in d)}  # G2.17h's candidates; else CL's
    q_fn_h = {c for c, d in quotes.items() if any(g == 'functions' and not m for g, _, _, m in d)}
    has['functions'] |= gofn.keys() | camfn.keys() | mousefn.keys() | deffn.keys() | srchfn.keys() | ldfn.keys() | q_fn
    counts = {g: len(has[g]) for g in GROUPS}
    counts['go'], counts['mouse'], counts['deftext'], counts['logdef'] = len(gofn), len(mousefn), len(deffn), len(ldfn)
    counts['search'] = len(srchfn)
    counts['hubmap'], counts['hubmap_new'] = len(hub), len(hub.keys() - cl_mark)
    counts['quoted'] = len(quotes)
    def_human = {c for c, d in (*deffn.items(), *srchfn.items()) if any(t == 'human' for *_, t in d)}
    cam_paper = {c for c, d in camfn.items() if any(import_gocam.pmid(r) in import_gocam.KNOWN for ev in d.values()
                                                    for _, r, _ in ev)}

    def quoted(group, human):
        return {c for c, d in quotes.items() if any(g == group and not (human and m) for g, _, _, m in d)}
    defp = {c for c in cells if papers[c]}

    def share(ld, q=True):
        """(cells with all three, cells of the share, cells of the share without mouse), with or without G2.17c and
        the checked quotes (G2.16b). Each group needs a statement with a paper: the definition's papers cite every
        statement of the cell; HuBMAP's cite markers, GO's, the definition text's and the searched functions, the quotes their own."""
        extra = ldfn.keys() if ld else set()
        qq = (lambda g, h: quoted(g, h)) if q else (lambda g, h: set())
        mk = cl_mark | hub.keys() | (q_mk if q else set())
        mk_h = cl_mark | hub.keys() | (q_mk_h if q else set())
        all3 = has['lineage'] & mk & (cl_fn | gofn.keys() | camfn.keys() | mousefn.keys() | deffn.keys()
                                                  | srchfn.keys() | extra | (q_fn if q else set()))
        no_mouse = has['lineage'] & mk_h & (cl_fn | gofn.keys() | camfn.keys() | def_human | extra
                                                      | (q_fn_h if q else set()))
        # a cell's CL and GO-CAM functions carry a paper only through its definition (GO-CAM items may cite only a GO_REF)
        base_fn = {c for c in cl_fn | camfn.keys() if papers[c]} | gofn.keys() | cam_paper | extra
        paper_fn = base_fn | mousefn.keys() | deffn.keys() | srchfn.keys() | qq('functions', False)
        paper_fn_h = base_fn | def_human | qq('functions', True)
        shared = all3 & (defp | qq('lineage', False)) & (defp | hub.keys() | qq('markers', False)) & paper_fn
        shared_h = no_mouse & (defp | qq('lineage', True)) & (defp | hub.keys() | qq('markers', True)) & paper_fn_h
        return all3, shared, shared_h

    all3, shared, shared_human = share(True)
    _, shared_wo, shared_human_wo = share(False)
    ld_only, ld_human = shared - shared_wo, shared_human - shared_human_wo  # what G2.17c adds
    _, shared_nq, shared_human_nq = share(True, q=False)
    counts['all'] = len(all3)
    # as `hasPaper` and `Cell.withPaper` in Lean: every statement of a cell carries its definition's papers
    counts['paper'] = sum(1 for c in has['lineage'] if papers[c])
    counts['lineage_paper'] = sum(1 for c in has['lineage'] if papers[c] or c in quoted('lineage', False))
    counts['all_paper'], counts['all_paper_no_mouse'] = len(shared), len(shared_human)
    def_pm = {p for ps in papers.values() for p in ps}
    go_pm = {p for d in gofn.values() for ev in d.values() for p, *_ in ev}
    m_pm = {p for d in mousefn.values() for ev in d.values() for p, *_ in ev}
    cam_pm = {p for d in camfn.values() for ev in d.values() for _, r, _ in ev if (p := import_gocam.pmid(r)) in import_gocam.KNOWN}
    dt_pm = {p for d in (*deffn.values(), *srchfn.values()) for _, p, *_ in d}
    ld_pm = {p for d in ldfn.values() for ev in d.values() for p, *_ in ev}
    hub_pm = {p for d in hub.values() for _, ev in d.values() for p, *_ in ev}
    q_pm = {p for d in quotes.values() for ev in d.values() for p, *_ in ev}
    pmids = sorted(def_pm | go_pm | cam_pm | m_pm | dt_pm | ld_pm | hub_pm | q_pm)
    years = import_go.years(pmids, check, YEARS)
    stmts = collections.Counter((g, r) for c in cells for g in GROUPS for r, *_ in facts[c][g])
    rows = io.StringIO()
    w = csv.writer(rows, delimiter='\t', lineterminator='\n')
    w.writerow(['id', 'label', 'lineage', 'markers', 'functions', 'go_functions', 'gocam_functions', 'mouse_go_functions',
                'def_text_functions', 'search_functions', 'logdef_functions', 'hubmap_markers', 'quoted_lineage',
                'quoted_markers', 'quoted_functions', 'def_pmids'])
    for c in cells:
        w.writerow([c, terms[c]['name']] + [len(facts[c][g]) for g in GROUPS] + [len(gofn.get(c, {})), len(camfn.get(c, {})),
                   len(mousefn.get(c, {})), len(deffn.get(c, [])), len(srchfn.get(c, [])), len(ldfn.get(c, {})), len(hub.get(c, {}))] +
                  [sum(g == gg for gg, *_ in quotes.get(c, {})) for g in GROUPS] + ['|'.join(map(str, papers[c]))])
    go_terms = bl.ontology(bl.fetch('go'))[0]
    files = {OUT_TSV: rows.getvalue(), OUT_LEAN / 'CellEntities.lean': emit_entities(terms, entities, sha),
             OUT_PROCESSES: process_rows(cells, facts, papers, go_terms, gofn, camfn, mousefn, deffn, srchfn, ldfn, quotes),
             OUT_LEAN / 'CellGOFunctions.lean': emit_go(terms, cells, entities, gofn, years, camfn, mousefn, deffn, srchfn, ldfn),
             OUT_LEAN / 'CellMarkers.lean': emit_markers(terms, cells, hub, years),
             OUT_LEAN / 'CellQuotes.lean': emit_quotes(terms, cells, entities, quotes, years),
             OUT_LEAN / 'Cells.lean': emit_cells(terms, cells, facts, sha, counts, papers, years, gofn, camfn, mousefn, deffn, srchfn, ldfn, hub, quotes),
             YEARS: 'pmid\tyear\n' + ''.join(f'{p}\t{years[p]}\n' for p in pmids)}
    if check:
        stale = [str(p.relative_to(ROOT)) for p, s in files.items() if not p.exists() or p.read_text() != s]
        if stale: sys.exit(f'stale, re-run the script: {stale}')
    else:
        OUT_LEAN.mkdir(parents=True, exist_ok=True)
        for p, s in files.items(): p.write_text(s)
    n = len(cells)
    pct = lambda k: f'{100 * k / n:.1f} percent'
    print(f'Cell Ontology {RELEASE}: {n} immune cells, {sum(stmts.values())} statements from CL axioms, {len(entities)} entities')
    print(f'Stated in Lean from CL axioms and GO annotations: with lineage {counts["lineage"]} of {n}, {pct(counts["lineage"])}')
    for g in ('markers', 'functions', 'all'):
        print(f'  also with {"markers, functions" if g == "all" else g}{" and lineage" if g == "all" else ""}: '
              f'{counts[g]} of {n}, {pct(counts[g])}')
    print(f'With a paper the CL definition cites (G2.12): {counts["paper"]} of {n}, {pct(counts["paper"])}; '
          f'{len(def_pm)} distinct papers')
    go_codes = collections.Counter(code for d in gofn.values() for ev in d.values() for _, code, *_ in ev)
    print(f'Functions from GO annotations occurs_in the cell (G2.14): {sum(len(d) for d in gofn.values())} statements '
          f'on {len(gofn)} cells ({len(gofn.keys() - cl_fn)} with no CL function), {len(go_pm)} papers; evidence items '
          'by GO code: ' + ', '.join(f'{k} {v}' for k, v in go_codes.most_common()))
    print('  left out of the GAF lines naming a cell:', ', '.join(f'{r} {k}' for r, k in go_left.most_common()))
    got = sorted(by_ref & all3)
    print(f'Definitions citing a paper only as a PMCID or DOI (G2.16): {sum(1 for v in pmid_of.values() if v)} of '
          f'{len(pmid_of)} refs have a PubMed record; {len(by_ref)} cells gain a paper, {len(got)} of them with all three ('
          + ', '.join(terms[c]['name'] for c in got) + ')')
    print(f'Functions from GO-CAM models occurs_in the cell (G2.17): {sum(len(d) for d in camfn.values())} statements on '
          f'{len(camfn)} cells ({len(camfn.keys() - cl_fn - gofn.keys())} with no CL or GO annotation function); of the '
          f'{len(before)} cells with a definition paper and a marker but no function, {len(before & camfn.keys())} gain one')
    m_codes = collections.Counter(code for d in mousefn.values() for ev in d.values() for _, code, *_ in ev)
    gain = sorted(before & mousefn.keys())
    print(f'Functions from mouse GO annotations occurs_in the cell (G2.17, MGI GAF): {sum(len(d) for d in mousefn.values())} '
          f'statements on {len(mousefn)} cells ({len(mousefn.keys() - cl_fn - gofn.keys() - camfn.keys())} with no other '
          f'function), {len(m_pm)} papers; by GO code: ' + ', '.join(f'{k} {v}' for k, v in m_codes.most_common()))
    print('  left out of the mouse GAF lines naming a cell:', ', '.join(f'{r} {k}' for r, k in mouse_left.most_common()) or 'none')
    print(f'  of the {len(before)} cells with a definition paper and a marker but no function, {len(gain)} gain one ('
          + ', '.join(terms[c]['name'] for c in gain) + ')')
    gain = sorted(before & deffn.keys())
    print(f'Functions from the definition text, checked against a cited abstract (G2.17b): '
          f'{sum(len(d) for d in deffn.values())} statements on {len(deffn)} cells ({len(deffn.keys() - def_human)} on mouse '
          f'evidence only); of the {len(before)}, {len(gain)} gain one (' + ', '.join(terms[c]['name'] for c in gain) + ')')
    gain = sorted(before & srchfn.keys())
    print(f'Functions the definition states, with a paper found by search (G2.17d): '
          f'{sum(len(d) for d in srchfn.values())} statements on {len(srchfn)} cells ('
          f'{sum(not any(t == "human" for *_, t in d) for d in srchfn.values())} on mouse evidence only); of the '
          f'{len(before)}, {len(gain)} gain one (' + ', '.join(terms[c]['name'] for c in gain) + ')')
    ld_codes = collections.Counter(code for d in ldfn.values() for ev in d.values() for _, code, *_ in ev)
    ld_rel = collections.Counter(h for d in ldfn.values() for _, h, _ in d)
    print(f'Functions through GO\'s logical definitions (G2.17c, go-plus): {sum(len(d) for d in ldfn.values())} statements '
          f'({", ".join(f"{k} {v}" for k, v in sorted(ld_rel.items()))}) on {len(ldfn)} cells, {len(ld_pm)} papers; by GO '
          'code: ' + ', '.join(f'{k} {v}' for k, v in ld_codes.most_common()))
    print('  left out of the GAF lines to a term defined on a cell:', ', '.join(f'{r} {k}' for r, k in ld_left.most_common()))
    print(f'  cells of the share that only these give a function: {len(ld_only)} (' +
          ', '.join(terms[c]['name'] for c in sorted(ld_only)) + f'); cells of the share without mouse that only these give '
          f'a human function: {len(ld_human)} (' + ', '.join(terms[c]['name'] for c in sorted(ld_human)) + ')')
    hub_sp = collections.Counter(sp or 'not given' for d in hub.values() for _, ev in d.values() for *_, sp in ev)
    gain = sorted((all3 - cl_mark) & {c for c in cells if papers[c]})
    print(f'Markers from HuBMAP ASCT+B tables with a cited paper (G2.16c): {sum(len(d) for d in hub.values())} statements on '
          f'{len(hub)} cells ({len(hub.keys() - cl_mark)} with no CL marker), {len(hub_pm)} papers; evidence items by paper '
          'species: ' + ', '.join(f'{k} {v}' for k, v in hub_sp.most_common()))
    print(f'  cells of the share that only these give a marker: {len(gain)} (' + ', '.join(terms[c]['name'] for c in gain) + ')')
    no_def = [c for c in all3 if not papers[c]]
    print(f'With all three but no definition paper: {len(no_def)} (' + ', '.join(terms[c]['name'] for c in no_def) + ')')
    q_sp = collections.Counter(sp for d in quotes.values() for ev in d.values() for *_, sp in ev)
    gain, gain_h = sorted(shared - shared_nq), sorted(shared_human - shared_human_nq)
    print(f'Checked quotes for those cells (G2.16b): {sum(len(d) for d in quotes.values())} statements on {len(quotes)} cells, '
          f'{len(q_pm)} papers; quotes by species: ' + ', '.join(f'{k} {v}' for k, v in q_sp.most_common()) +
          (f'; left out: ' + ', '.join(f'{k} {v}' for k, v in q_left.items()) if q_left else ''))
    print(f'  cells of the share they add: {len(gain)} (' + ', '.join(terms[c]['name'] for c in gain) + f'); without mouse: '
          f'{len(gain_h)} (' + ', '.join(terms[c]['name'] for c in gain_h) + ')')
    still = [c for c in no_def if c not in shared]
    print(f'  with all three, no definition paper and still not in the share: {len(still)} (' +
          ', '.join(terms[c]['name'] for c in still) + ')')
    q_cm = sum(1 for c, d in quotes.items() for g, _, o, _ in d if g == 'markers' and (c, o) in cmk)
    print(f'Candidate markers pinned by hand (G2.18a): {len(cmk)} on {len({c for c, _ in cmk})} cells with no CL or '
          f'HuBMAP marker; {q_cm} with a checked quote, on {len(q_mk)} cells ({len(q_mk_h)} on human or unstated cells)')
    print(f'  cells with a marker route (a CL marker axiom, a HuBMAP row or a candidate): {len(marker_route)} of {n}; '
          f'with lineage too, the cells share\'s ceiling: {len(marker_route & has["lineage"])} of {n}, '
          f'{pct(len(marker_route & has["lineage"]))}')
    print(f'G2 cells share (lineage, markers and functions, each with a paper id): {counts["all_paper"]} of {n}, '
          f'{pct(counts["all_paper"])}; without mouse evidence {counts["all_paper_no_mouse"]}; the papers are not yet '
          'checked against the statements (G2.7)')
    print('statements by relation:', ', '.join(f'{RELS[r][2]} {k}' for (g, r), k in sorted(stmts.items())))
    print('left out:', ', '.join(f'{r} {k}' for r, k in left_out.most_common()))


if __name__ == '__main__':
    main()
