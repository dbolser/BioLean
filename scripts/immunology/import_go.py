"""Import the human GO annotations of the immune branch that cite a paper into Lean, and print the G2 processes and
genes shares (task G2.3; plan docs/plan-2026-12-goals.md section 2.3).

Rows: the lines of the pinned human GAF (GO release 2026-08-05) on a UniProtKB protein or RNAcentral miRNA, taxon
9606, no NOT, and a GO process inside immune system process by GO's regulates closure, with either an experimental
evidence code (the lines build_lists.py counted for the genes list) or, since task G2.19b, any other code with a PubMed
id that is not the PAINT paper (TAS, NAS, IC, ISS: a curator's statement from a paper, not an experiment). Their gene
products outside the genes list are emitted on their own (`others`); the genes list stays experimental by definition.
Each line becomes `gene product <relation> process`:

  relation   the GAF qualifier: involved_in (RO:0002331) or one of the acts_upstream_of family (RO:0002263,
             RO:0002264, RO:0004032 to RO:0004035). These RO relations declare no domain or range.
  context    occurs_in(CL:...), occurs_in(UBERON:...) and occurs_in(GO cellular component) in the annotation
             extension refine the process (`Entity.inCtx`: cell type, anatomy, component). Other extensions
             (has_input, part_of, happens_during, ...) are dropped; dropping a conjunct only weakens the claim. A
             second filler for the same slot is dropped too. "|" separates whole alternative extensions, and each
             alternative is its own statement.
  evidence   one item per paper and GO code: the PMID, its publication year (PubMed), the kind and ECO id from
             `biolean.evidence.lookup` (data/evidence/evidence_codes.tsv).

Lines that give the same claim are one statement with all their evidence. Proteins are `Kind.protein`; a mature miRNA
is a molecule and BioLean has no RNA kind, so miRNAs are `Kind.chemical`.

PMID years are pinned in data/immunology/go_pmid_years.tsv. A PMID missing there is looked up with NCBI E-utilities
(esummary) and added; `--check` never touches the network. The year is PubMed's sort date, the year of the issue: a
paper online in one year and printed in the next gets the later year. Standard library plus `biolean.evidence`.

The processes share (task G2.19a) also counts a process that another generated library states with a paper, read
from the tables those importers write in one shape (process, subject, route, relation, species, papers):
`cells_processes.tsv` (import_cl.py: a cell capable of or participating in the process), `reactome_processes.tsv`
(import_reactome.py: a pathway is_a the process, on reactions with a paper) and `gocam_processes.tsv` (import_gocam.py:
a gene product involved in it). A row counts when it has a paper and its species is human or unstated. A CL axiom
(route `cl`) carries only its cell's definition papers, as the cells share counts them (G2.12), and is printed on its
own line; mouse rows wait for Dan (G2.19c) and are printed beside.

Usage: uv run python scripts/immunology/import_go.py [--check] [--gaps]
  --check   regenerate in memory and fail if the committed files differ; offline, it stops if a download is not cached.
  --gaps    print what each process missing from the human GO experimental count lacks, in the nine groups of
            docs/g2-processes-route.md, cheapest first. Reads 18 more GAFs of the same release (pinned below; downloaded
            once unless --check), MGI's GAF and go-plus (pinned in import_cl.py). Writes nothing: run a plain import first.
"""
import argparse, collections, csv, gzip, io, json, pathlib, re, sys, time, urllib.parse, urllib.request

ROOT = pathlib.Path(__file__).parents[2]
sys.path.insert(0, str(pathlib.Path(__file__).parent))
sys.path.insert(0, str(ROOT))
import build_lists as bl  # noqa: E402
from biolean.evidence import lookup  # noqa: E402

DATA = ROOT / 'data' / 'immunology'
YEARS = DATA / 'go_pmid_years.tsv'
OUT_TSV = DATA / 'go_stated.tsv'
OUT_LEAN = ROOT / 'BioLean' / 'Lib' / 'Immune'
PARTS = 4  # statement modules; one module of all 2,856 statements is avoidable build memory
ESUMMARY = 'https://eutils.ncbi.nlm.nih.gov/entrez/eutils/esummary.fcgi'
# Labels of the anatomy in annotation extensions: the UBERON release before GO 2026-08-05.
UBERON_URL = 'https://github.com/obophenotype/uberon/releases/download/v2026-06-23/uberon-basic.obo'
UBERON_SHA256 = 'b27618d347df171d0dbbfc6178217487b98b96424641b8c8b4ece77256e67a14'

# Tables of the processes other importers state (G2.19a), and the routes of cells_processes.tsv counted on their own line
OTHER = {'cells': DATA / 'cells_processes.tsv', 'reactome': DATA / 'reactome_processes.tsv',
         'gocam': DATA / 'gocam_processes.tsv'}
HUMAN_SPECIES = ('human', 'unstated')
MOUSE_SPECIES = ('mouse', 'Mus musculus')
# --gaps: the other species' GAFs of the GO release, sha256 pinned (MGI's MOUSE-mod is pinned in import_cl.py)
SPECIES_GAFS = {
    'ARATH-mod': 'c98b5aef97ee2d5bb05d37729ea6f782e8d80c59fbee8c6045d5087d87ffd0e7',
    'BOVIN-uniprot': 'cd11907d8ec8c21f9df4498bc0073e64c0d9738745b6b5ab1bb0b0ea948f11b0',
    'CAEEL-mod': 'dafa69939d0b80dbf629113cd2cba4410e4a2d11eb55fefb0df114503c39a102',
    'CANLF-uniprot': 'e5a77f2c2f0624e2d8404b8d02fefdec229636400a10c9c2a8dc8b64921a317b',
    'CHICK-uniprot': '8c6e2f2b5496dbe0252703b7e92b90ba62da7dccf6b50adbc0316779b91d0a99',
    'DANRE-mod': '04fef6332f9f22cc71068fdb9b5b9a471c7b5486c371bd0cd6e45184424a1944',
    'DANRE-uniprot': '68fa646f570be8cf4104990d1476ba97305052e9fca14fa9572d11060e492ffd',
    'DICDI-mod': '267ad5ea9692a3e39b7023b41f269295ce1601febda292873c922ff4ac4a1ba1',
    'DROME-mod': '3467985327a266d610dd84c6d7b6f2606e27b4810d8970248a1bfb5d25ce1a11',
    'HORSE-uniprot': '4231f2fda5f371e13b6b9f4fc6830e888d5efd41f5152d4536ef269d31d4f52c',
    'MACMU-uniprot': '9cd238ec4f9af2defa2af95a72047ea18270fc67962346f68963f1404d97d4a5',
    'MOUSE-uniprot': 'ea07d1a19adad445da59b2d8c48e7f7678827b09c12cc056f3faf7a1f88068b8',
    'PANTR-uniprot': '01ff1c51ef3f51054de4f289543191c5e4273d2b44fe4ef35500b2693407f598',
    'PIG-uniprot': '422f339422a786470427749d4a1044054e885310ea1e02ad0624e4d741e7c251',
    'RAT-mod': 'c34076e471912d3e00b2fc6ae4959d51d23d2d31de7dab35fcaa38955c8fa612',
    'RAT-uniprot': '0a3c412ff9bf1d9431987d9e6e9c22305a3fc01d1022b589e5e9aaf8bafe8fc0',
    'XENLA-mod': 'b0b1b27da2709b967c3d61f724bbbb51b5b1a546d6ecc524a75d212cd23dd7f7',
    'XENTR-mod': '1e637442a202f7655412c4ee5acb8827c06276d56845824bb81d7b87c3af2980',
}
VERTEBRATES = {'MOUSE', 'RAT', 'BOVIN', 'PIG', 'CANLF', 'MACMU', 'HORSE', 'PANTR', 'CHICK', 'DANRE', 'XENLA', 'XENTR'}
PAINT = 21873635  # the PAINT method paper every IBA line cites: not a paper about the gene
# NCBITaxon ids of the human lineage (cellular organisms to Homo sapiens): a GO "only in taxon" limit to any other
# taxon, or a "never in taxon" limit to one of these, makes a process not human
HUMAN_LINEAGE = {131567, 2759, 33154, 33208, 6072, 33213, 33511, 7711, 89593, 7742, 7776, 117570, 117571, 8287,
                 1338369, 32523, 32524, 40674, 32525, 9347, 1437010, 314146, 9443, 376913, 314293, 9526, 314295,
                 9604, 207598, 9605, 9606}

# GAF qualifier -> (RO relation, Lean helper stem, English)
QUALS = {
    'involved_in': ('⟨.ro, 2331, false⟩', 'involvedIn', 'involved in'),
    'acts_upstream_of': ('⟨.ro, 2263, false⟩', 'upstreamOf', 'acts upstream of'),
    'acts_upstream_of_or_within': ('⟨.ro, 2264, false⟩', 'upstreamOrWithin', 'acts upstream of or within'),
    'acts_upstream_of_or_within_positive_effect': ('⟨.ro, 4032, false⟩', 'upstreamOrWithinPos',
                                                   'acts upstream of or within, positive effect'),
    'acts_upstream_of_or_within_negative_effect': ('⟨.ro, 4033, false⟩', 'upstreamOrWithinNeg',
                                                   'acts upstream of or within, negative effect'),
    'acts_upstream_of_positive_effect': ('⟨.ro, 4034, false⟩', 'upstreamOfPos', 'acts upstream of, positive effect'),
    'acts_upstream_of_negative_effect': ('⟨.ro, 4035, false⟩', 'upstreamOfNeg', 'acts upstream of, negative effect'),
}
SUBJECT = {'protein': ('protein', 'P'), 'miRNA': ('chemical', 'R')}  # GAF type -> (Lean kind, helper suffix)
SLOTS = ('anatomy', 'cellType', 'component')  # Ctx fields, in `Entity.inCtx`'s order


def lean_name(curie): return re.sub(r'\W', '_', curie)


def lean_str(s): return '"' + s.replace('\\', '\\\\').replace('"', '\\"') + '"'


def slot(filler, go_terms):
    """The Ctx slot of an occurs_in filler, or None."""
    if filler.startswith('CL:'): return 'cellType'
    if filler.startswith('UBERON:'): return 'anatomy'
    if filler.startswith('GO:') and go_terms.get(filler, {}).get('namespace') == 'cellular_component': return 'component'
    return None


def contexts(ext, go_terms, dropped):
    """The contexts (tuples of (slot, filler) in SLOTS order) of a GAF extension column, one per "|" alternative."""
    out = []
    for alt in (ext.split('|') if ext else ['']):
        ctx = {}
        for conj in filter(None, alt.split(',')):
            m = re.fullmatch(r'(\w+)\(([^)]+)\)', conj)
            rel, filler = m.groups() if m else (conj, '')
            s = slot(filler, go_terms) if rel == 'occurs_in' else None
            if s is None: dropped[f'{rel}({filler.split(":")[0]})'] += 1
            elif s in ctx: dropped[f'second occurs_in for {s}'] += 1
            else: ctx[s] = filler
        out.append(tuple((s, ctx[s]) for s in SLOTS if s in ctx))
    return out


def read(go_path, gaf_path):
    """Statements {(gene, qualifier, GO id, context): {(pmid, code)}}, gene info, GO terms and counts (lines by
    whether experimental)."""
    terms, alt, down, reg = bl.ontology(go_path)
    both = {k: down[k] | reg[k] for k in down.keys() | reg.keys()}
    full = bl.closure(bl.PROCESS_ROOT, both) & terms.keys()
    stmts, genes, dropped, lines = collections.defaultdict(set), {}, collections.Counter(), collections.Counter()
    with gzip.open(gaf_path, 'rt', encoding='utf-8') as f:
        for line in f:
            if line.startswith('!'): continue
            c = line.rstrip('\n').split('\t')
            db, acc, symbol, qual, go, ref, code, typ, taxon = c[0], c[1], c[2], c[3], c[4], c[5], c[6], c[11], c[12]
            go = alt.get(go, go)
            # the same filter as build_lists.gene_list, so the genes here are the 1,364 of genes.tsv
            if 'NOT' in qual.split('|') or go not in full: continue
            if (db, typ) not in bl.GENE_TYPES or taxon.split('|')[0] != 'taxon:9606': continue
            pmids = papers_of(ref)
            if code in bl.EXPERIMENTAL:
                if len(pmids) != 1: sys.exit(f'expected one PMID, got {ref!r}')
            elif not pmids: continue  # G2.19b: another code counts only with a paper
            if qual not in QUALS: sys.exit(f'unknown GAF qualifier {qual!r}')
            lines[code in bl.EXPERIMENTAL] += 1
            gene = f'{db}:{acc}'
            genes.setdefault(gene, (symbol, typ))
            for ctx in contexts(c[15] if len(c) > 15 else '', terms, dropped):
                stmts[(gene, qual, go, ctx)] |= {(p, code) for p in pmids}
    return stmts, genes, terms, down, dropped, lines


def years(pmids, offline, path=YEARS, unknown_ok=False):
    """PMID -> publication year, from the pinned file `path`; missing PMIDs are fetched from PubMed and pinned.
    With `unknown_ok`, a PMID PubMed does not know (a typo in the source) is pinned with year 0 instead of stopping."""
    have = {}
    if path.exists():
        with open(path, newline='', encoding='utf-8') as f:
            have = {int(r['pmid']): int(r['year']) for r in csv.DictReader(f, delimiter='\t')}
    missing = sorted(set(pmids) - have.keys())
    if missing and offline: sys.exit(f'{len(missing)} PMIDs have no pinned year; run a plain import first (no --check, no --gaps)')
    for i in range(0, len(missing), 200):
        batch = missing[i:i + 200]
        body = urllib.parse.urlencode({'db': 'pubmed', 'id': ','.join(map(str, batch)), 'retmode': 'json',
                                       'tool': 'biolean'}).encode()
        req = urllib.request.Request(ESUMMARY, data=body, headers={'User-Agent': 'biolean-go-import'})
        with urllib.request.urlopen(req, timeout=120) as r: res = json.load(r)['result']
        for p in batch:
            doc = res.get(str(p), {})
            m = re.match(r'(\d{4})', doc.get('sortpubdate') or doc.get('pubdate') or '')
            if not m and not unknown_ok: sys.exit(f'PubMed gives no year for PMID {p}: {doc.get("error", doc)}')
            have[p] = int(m[1]) if m else 0
        time.sleep(0.4)  # NCBI asks for at most 3 requests a second without a key
    if missing:
        with open(path, 'w', newline='', encoding='utf-8') as f:
            f.write('pmid\tyear\n')
            for p in sorted(have): f.write(f'{p}\t{have[p]}\n')
    return have


def other_libraries():
    """{GO id: {(library, route, species, has paper)}} from the tables of the other importers (G2.19a)."""
    out = collections.defaultdict(set)
    for lib, path in OTHER.items():
        with open(path, newline='', encoding='utf-8') as f:
            for r in csv.DictReader(f, delimiter='\t'):
                out[r['process']].add((lib, r['route'], r['species'], bool(r['papers'])))
    return out


def counted(rows, cl=True):
    """Whether rows of `other_libraries` state the process for the share: a paper, human or unstated species; with
    `cl` False, not counting a CL axiom (its paper is only its cell's definition's)."""
    return any(paper and sp in HUMAN_SPECIES and (cl or route != 'cl') for _, route, sp, paper in rows)


def gaf_lines(path):
    """Every GAF line, split, with at least 13 columns."""
    with gzip.open(path, 'rt', encoding='utf-8', errors='replace') as f:
        for line in f:
            if not line.startswith('!') and len(c := line.rstrip('\n').split('\t')) >= 13: yield c


def papers_of(ref):
    """PMIDs of a GAF reference column, without the PAINT paper."""
    return {int(r[5:]) for r in ref.split('|') if r.startswith('PMID:') and r[5:].isdigit()} - {PAINT}


def gaps(proc_list, stmts, terms, alt, down, reg, other, check=False):
    """Print the nine groups of docs/g2-processes-route.md (task G2.19a): each process not stated by a human
    experimental GO line on its exact term, put in the first group that reaches it, cheapest first."""
    import import_cl  # here, not at the top: import_cl imports this module
    procs = dict(proc_list)
    experimental = {k[2] for k, ev in stmts.items() if any(code in bl.EXPERIMENTAL for _, code in ev)}
    missing = set(procs) - experimental
    involved = {k[2] for k in stmts if k[1] == 'involved_in'}
    stated_any = {k[2] for k in stmts}
    desc = lambda g: bl.closure(g, down) - {g}
    human_other = set()  # 3: a human line with a paper under another code, protein or miRNA
    for c in gaf_lines(bl.fetch('gaf')):
        g = alt.get(c[4], c[4])
        if g in missing and c[6] not in bl.EXPERIMENTAL and 'NOT' not in c[3].split('|') and papers_of(c[5]) \
                and (c[0], c[11]) in bl.GENE_TYPES and c[12].split('|')[0] == 'taxon:9606': human_other.add(g)
    species = collections.defaultdict(set)  # GO id -> species codes with an experimental line citing a paper
    files = {n: import_cl.fetch(f'https://release.geneontology.org/{bl.GO_RELEASE}/annotations/gaf/{n}.gaf.gz', sha, check)
             for n, sha in SPECIES_GAFS.items()}
    files['MOUSE-mod'] = import_cl.fetch(import_cl.MOUSE_GAF_URL, import_cl.MOUSE_GAF_SHA256, check)
    for name, path in sorted(files.items()):
        for c in gaf_lines(path):
            g = alt.get(c[4], c[4])
            if g in missing and c[6] in bl.EXPERIMENTAL and 'NOT' not in c[3].split('|') and papers_of(c[5]):
                species[g].add(name.split('-')[0])
    with gzip.open(import_cl.fetch(import_cl.GOPLUS_URL, import_cl.GOPLUS_SHA256, check), 'rt', encoding='utf-8') as f:
        gp = json.load(f)['graphs'][0]
    cur = lambda iri: iri.rsplit('/', 1)[-1].replace('_', ':', 1)
    limit = collections.defaultdict(set)  # GO id -> (only in?, NCBITaxon number)
    for e in gp['edges']:
        p, sub, obj = e['pred'].rsplit('/', 1)[-1], cur(e['sub']), cur(e['obj'])
        if p in ('RO_0002162', 'RO_0002161') and sub.startswith('GO:') and obj.split(':')[1].isdigit():
            limit[sub].add((p == 'RO_0002162', int(obj.split(':')[1])))
    up = collections.defaultdict(set)
    for parent, kids in down.items():
        for k in kids: up[k].add(parent)
    not_human = {g for g in procs if any(only != (t in HUMAN_LINEAGE) for a in bl.closure(g, up)
                                         for only, t in limit.get(a, ()))}
    regs_of = lambda g: set().union(*(bl.closure(r, down) for r in reg.get(g, ())))
    cl_rows = lambda g, mouse: {r for r in other.get(g, ()) if r[0] == 'cells' and r[3] and (r[2] in MOUSE_SPECIES) == mouse}
    order = [
        ('1', 'a statement with a human or unstated-species paper in another library (cells, Reactome, GO-CAM)',
         {g for g in missing if counted(other.get(g, ()), cl=False)}),
        ('2', "a CL axiom, its paper the cell's definition's", {g for g in missing if counted(other.get(g, ()))}),
        ('3', 'a human GO line with a paper under another evidence code (TAS, NAS, ISS, IC)', human_other),
        ('4', 'a narrower process (is_a, part_of) has an involved_in statement', {g for g in missing if desc(g) & involved}),
        ('5', "a mouse experiment with a paper (MGI's or UniProt's mouse GAF), or a cell statement in a mouse context",
         {g for g in missing if 'MOUSE' in species[g] or cl_rows(g, True)}),
        ('6', 'an experiment with a paper in another vertebrate only (rat, zebrafish, chicken, cow, dog, ...)',
         {g for g in missing if species[g] & VERTEBRATES} - not_human),
        ('7', 'not human: a GO taxon limit, or experiments only in fly, worm, plant or slime mould',
         not_human | {g for g in missing if species[g]}),
        ('8', 'a regulation of it, or of a narrower process, is stated',
         {g for g in missing if any(regs_of(d) & stated_any for d in bl.closure(g, down))}),
    ]
    print(f'Processes not stated by a human experimental GO line on the exact term: {len(missing)} of {len(procs)}; '
          'each in the first group that reaches it')
    left, group = set(missing), {}
    for n, what, reach in order:
        got = reach & left
        left -= got
        group.update(dict.fromkeys(got, n))
        print(f'  group {n}: {len(got):3d}  {what}' + (f'; e.g. {", ".join(procs[g] for g in sorted(got)[:3])}' if got else ''))
    defined = collections.defaultdict(set)
    for ax in gp.get('logicalDefinitionAxioms', []):
        for r in ax.get('restrictions', []):
            if cur(r['fillerId']).startswith('CL:'): defined[cur(ax['definedClassId'])].add(cur(r['fillerId']))
    with open(DATA / 'cells.tsv', newline='', encoding='utf-8') as f: cells = {r['id'] for r in csv.DictReader(f, delimiter='\t')}
    def_pmid, cur_id = set(), None  # the obo reader drops a definition's references, so read them here
    with open(bl.fetch('go'), encoding='utf-8') as f:
        for line in f:
            if line.startswith('id: '): cur_id = line[4:].strip()
            elif line.startswith('def: ') and cur_id in left and 'PMID:' in line.rsplit('[', 1)[-1]: def_pmid.add(cur_id)
    print(f'  group 9: {len(left):3d}  nothing: no line in human or {len(files)} other GAFs with a paper and an experiment, '
          f'no rule; {len({g for g in left if defined[g] & cells})} have a GO logical definition naming a G2 cell'
          + f', {len(def_pmid)} a GO definition citing a paper'
          + f'; e.g. {", ".join(procs[g] for g in sorted(left)[:3])}')
    return group


HEADER = '''/-! # GO human immune annotations: {what}

Generated by `scripts/immunology/import_go.py` from GO release {release} (`HUMAN-uniprot.gaf.gz`, sha256 {sha}).
Do not edit.

{doc} -/
'''


def emit_entities(ents, sha):
    out = io.StringIO()
    out.write('import BioLean.Evidence\n\n')
    out.write(HEADER.format(what='entities', release=bl.GO_RELEASE, sha=sha[:12], doc=(
        f'The {len(ents)} terms the imported annotations name: gene products (UniProtKB proteins; RNAcentral miRNAs as '
        'chemicals, BioLean has no RNA kind), GO processes and the cell types, anatomy and GO components of their '
        'contexts. Gene products are labelled by their GAF symbol, terms by their released label.')))
    out.write('\nnamespace BioLean.Immune.GO\n\n')
    for c in sorted(ents):
        k, label = ents[c]
        out.write(f'def {lean_name(c)} : Entity .{k} := ⟨{lean_str(c)}, {lean_str(label)}⟩\n')
    out.write('\nend BioLean.Immune.GO\n')
    return out.getvalue()


def emit_helpers(used, sha):
    """The helpers every statement module uses: evidence per GO code, and one statement maker per relation and kind."""
    out = io.StringIO()
    out.write('import BioLean.Evidence\n\n')
    out.write(HEADER.format(what='helpers', release=bl.GO_RELEASE, sha=sha[:12], doc='''
One evidence maker per GO evidence code: the paper, its year, the kind and ECO id from
`data/evidence/evidence_codes.tsv` (`biolean.evidence.lookup`). One statement maker per GAF relation and subject kind,
so `Rel.accepts` is decided once per helper, not once per statement.'''.strip()))
    out.write(f'''
namespace BioLean.Immune.GO
open BioLean

def release : String := "GO release {bl.GO_RELEASE}"

''')
    for code in sorted(used['codes']):
        e = lookup(code)
        out.write(f'/-- GO {code}: {e.eco_label} ({e.eco_id}). -/\n'
                  f'def {code} (pmid year : Nat) : Evidence :=\n'
                  f'  {{ pmid, year, kind := {e.lean_kind}, eco := some {lean_str(e.eco_id)}, '
                  f'note := s!"GO {code}, {{release}}" }}\n\n')
    out.write('def stmt (c : Claim) (ev : List Evidence) : Statement :=\n'
              '  { id := s!"GO:{c}", text := toString c, claim := c, evidence := ev }\n\n'
              'abbrev E := Entity\n')
    for qual, typ in sorted(used['helpers']):
        rel, stem, _ = QUALS[qual]
        kind, suf = SUBJECT[typ]
        out.write(f'def {stem}{suf} (a : E .{kind}) (b : E .process) := stmt (.rel {rel} a b)\n')
    out.write('\n/-- One gene product and its imported statements. -/\n'
              'structure Gene where\n  curie : String\n  statements : List Statement\n\nend BioLean.Immune.GO\n')
    return out.getvalue()


def statement_line(key, ev, genes, years_):
    gene, qual, go, ctx = key
    _, stem, _ = QUALS[qual]
    obj = lean_name(go)
    if ctx: obj = f'({obj}.inCtx {{ {", ".join(f"{s} := {lean_name(f)}" for s, f in ctx)} }})'
    items = ', '.join(f'{code} {p} {years_[p]}' for p, code in sorted(ev))
    return f'{stem}{SUBJECT[genes[gene][1]][1]} {lean_name(gene)} {obj} [{items}]'


def emit_part(i, gene_ids, by_gene, genes, years_, sha):
    """Statement module `i` (a number, or 'Others' for the gene products outside the genes list) of `gene_ids`."""
    out = io.StringIO()
    out.write('import BioLean.Lib.Immune.GOEntities\nimport BioLean.Lib.Immune.GOHelpers\n\n')
    n = sum(len(by_gene[g]) for g in gene_ids)
    what = f'statements, part {i}' if isinstance(i, int) else 'statements of gene products outside the genes list'
    extra = '' if isinstance(i, int) else (' None of them has an experimental line, so none is on the G2 genes list; '
                                           'their lines cite a paper under another code (task G2.19b).')
    out.write(HEADER.format(what=what, release=bl.GO_RELEASE, sha=sha[:12], doc=(
        f'{len(gene_ids)} gene products and their {n} statements. Each is `gene product <relation> process`, the process '
        'refined by any cell, anatomy or component the annotation names, with one evidence item per paper and GO code.'
        + extra)))
    out.write('\nnamespace BioLean.Immune.GO\nopen BioLean\n\n')
    for g in gene_ids:
        out.write(f'/-- {genes[g][0]} -/\ndef gene_{lean_name(g)} : Gene := ⟨{lean_str(g)}, [\n  ')
        out.write(',\n  '.join(statement_line(k, by_gene[g][k], genes, years_) for k in sorted(by_gene[g])))
        out.write(']⟩\n\n')
    name = f'part{i}' if isinstance(i, int) else i.lower()
    out.write(f'def {name} : List Gene := [\n  ' + ',\n  '.join(f'gene_{lean_name(g)}' for g in gene_ids) + ']\n\n')
    out.write('end BioLean.Immune.GO\n')
    return out.getvalue()


def emit_index(nparts, counts, sha):
    out = io.StringIO()
    out.write(''.join(f'import BioLean.Lib.Immune.GOAnnotations{i}\n' for i in [*range(1, nparts + 1), 'Others']) + '\n')
    out.write(HEADER.format(what='index', release=bl.GO_RELEASE, sha=sha[:12], doc=f'''The {counts["genes"]} gene products of the G2 genes list (`data/immunology/genes.tsv`), {counts["others"]} more stated only by
lines of a non-experimental code with a paper (`others`, task G2.19b), and their {counts["statements"]} statements, from
{counts["lines"]} GAF lines ({counts["lines_exp"]} experimental) citing {counts["pmids"]} papers.

G2 genes share: {counts["genes_stated"]} of {counts["genes_list"]} gene products have a statement.
{counts["proc_stated"]} of the {counts["proc_list"]} immune processes are the process of at least one statement here (the
rest of the statements are about regulation terms, which GO links by `regulates`). G2 processes share:
{counts["proc_share"]} of {counts["proc_list"]}, counting also the processes the cells, Reactome and GO-CAM libraries state with a human or
unstated-species paper (task G2.19a; `import_go.py`). Counting only statements here with an experimental line:
{counts["proc_exp"]} processes.
{counts["single"]} of the {counts["statements"]} statements rest on a single paper.'''))
    out.write('\nnamespace BioLean.Immune.GO\nopen BioLean\n\n')
    out.write('/-- Every imported gene product, in the order of the G2 genes list. -/\ndef genes : List Gene :=\n  '
              + ' ++ '.join(f'part{i}' for i in range(1, nparts + 1)) + '\n\n')
    out.write('def statements : List Statement := (genes ++ others).flatMap (·.statements)\n\n')
    out.write(f'''/-! The counts the script printed, checked by the kernel. -/
theorem genes_length : genes.length = {counts["genes"]} := by decide +kernel
theorem others_length : others.length = {counts["others"]} := by decide +kernel
theorem with_statements : (genes.filter (!·.statements.isEmpty)).length = {counts["genes_stated"]} := by decide +kernel
theorem statements_length : statements.length = {counts["statements"]} := by decide +kernel

end BioLean.Immune.GO
''')
    return out.getvalue()


def main():
    ap = argparse.ArgumentParser(description=__doc__.split('\n')[0])
    ap.add_argument('--check', action='store_true')
    ap.add_argument('--gaps', action='store_true')
    args = ap.parse_args()
    check = args.check
    bl.URL['uberon'] = UBERON_URL
    def source(key):
        """The cached download of bl.URL[key]; --check stops rather than download it."""
        path = bl.CACHE / bl.hashlib.sha256(bl.URL[key].encode()).hexdigest()[:12] / bl.URL[key].rsplit('/', 1)[-1]
        if check and not path.exists(): sys.exit(f'{bl.URL[key]} is not cached; run without --check once')
        return bl.fetch(key)
    go_path, gaf_path, cl_path, uberon_path = (source(k) for k in ('go', 'gaf', 'cl', 'uberon'))
    if bl.sha256(uberon_path) != UBERON_SHA256: sys.exit(f'{uberon_path}: sha256 differs from the pinned uberon-basic.obo')
    sha = bl.sha256(gaf_path)
    pinned = {s['url']: s['sha256'] for e in json.loads((DATA / 'manifest.json').read_text()) for s in e['sources']}
    for key, p in (('go', go_path), ('gaf', gaf_path), ('cl', cl_path)):
        if bl.sha256(p) != pinned[bl.URL[key]]: sys.exit(f'{p}: sha256 differs from data/immunology/manifest.json')
    stmts, genes, terms, down, dropped, lines = read(go_path, gaf_path)
    years_ = years({p for ev in stmts.values() for p, _ in ev}, check or args.gaps)  # --gaps writes nothing
    labels = {t['id']: t['name'] for p in (cl_path, uberon_path) for t in bl.obo.terms(p) if t['id'][:3] in ('CL:', 'UBE')}

    with open(DATA / 'genes.tsv', newline='', encoding='utf-8') as f:
        gene_list = [r['id'] for r in csv.DictReader(f, delimiter='\t')]
    with open(DATA / 'processes.tsv', newline='', encoding='utf-8') as f:
        proc_list = [(r['id'], r['label']) for r in csv.DictReader(f, delimiter='\t')]
    exp = lambda ev: any(code in bl.EXPERIMENTAL for _, code in ev)
    if {k[0] for k, ev in stmts.items() if exp(ev)} != set(gene_list):
        sys.exit('the GAF gene products with an experimental line differ from data/immunology/genes.tsv')
    others = sorted(set(genes) - set(gene_list))  # G2.19b: gene products stated only by lines of another code

    by_gene = collections.defaultdict(dict)
    ents, used = {}, {'codes': set(), 'helpers': set()}
    for (gene, qual, go, ctx), ev in stmts.items():
        by_gene[gene][(gene, qual, go, ctx)] = ev
        ents[gene] = (SUBJECT[genes[gene][1]][0], genes[gene][0])
        ents[go] = ('process', terms[go]['name'])
        for s, f in ctx:
            label = terms[f]['name'] if s == 'component' else labels.get(f)
            if label is None: sys.exit(f'no label for {f} in the pinned CL or UBERON release')
            ents[f] = ({'cellType': 'cellType', 'anatomy': 'anatomy', 'component': 'component'}[s], label)
        used['codes'] |= {code for _, code in ev}
        used['helpers'].add((qual, genes[gene][1]))

    # per process and per gene: statements and distinct papers
    papers = lambda keys: len({p for k in keys for p, _ in stmts[k]})
    proc_keys, gene_keys = collections.defaultdict(list), collections.defaultdict(list)
    for k in stmts: proc_keys[k[2]].append(k); gene_keys[k[0]].append(k)
    rows = io.StringIO()
    w = csv.writer(rows, delimiter='\t', lineterminator='\n')
    other = other_libraries()
    # per process, the other libraries' routes that count it (G2.19a), as library:route
    routes = {p: sorted({f'{lib}:{route}' for lib, route, sp, paper in other.get(p, ()) if counted([(lib, route, sp, paper)])})
              for p, _ in proc_list}
    w.writerow(['list', 'id', 'label', 'statements', 'papers', 'other_libraries'])
    for pid, label in proc_list:
        w.writerow(['processes', pid, label, len(proc_keys[pid]), papers(proc_keys[pid]), ' '.join(routes[pid])])
    for g in gene_list: w.writerow(['genes', g, genes[g][0], len(gene_keys[g]), papers(gene_keys[g]), ''])
    for g in others: w.writerow(['other gene products', g, genes[g][0], len(gene_keys[g]), papers(gene_keys[g]), ''])

    counts = dict(genes=len(gene_list), genes_list=len(gene_list), others=len(others), statements=len(stmts),
                  lines=sum(lines.values()), lines_exp=lines[True],
                  proc_exp=sum(1 for p, _ in proc_list if any(exp(stmts[k]) for k in proc_keys[p])),
                  pmids=len({p for ev in stmts.values() for p, _ in ev}),
                  genes_stated=sum(1 for g in gene_list if gene_keys[g]), proc_list=len(proc_list),
                  proc_stated=sum(1 for p, _ in proc_list if proc_keys[p]),
                  proc_share=sum(1 for p, _ in proc_list if proc_keys[p] or routes[p]),
                  single=sum(1 for ev in stmts.values() if len({p for p, _ in ev}) == 1))
    size = -(-len(gene_list) // PARTS)
    chunks = [gene_list[i:i + size] for i in range(0, len(gene_list), size)]
    files = {OUT_TSV: rows.getvalue(), OUT_LEAN / 'GOEntities.lean': emit_entities(ents, sha),
             OUT_LEAN / 'GOHelpers.lean': emit_helpers(used, sha),
             OUT_LEAN / 'GOAnnotations.lean': emit_index(len(chunks), counts, sha)}
    for i, ids in [*enumerate(chunks, 1), ('Others', others)]:
        files[OUT_LEAN / f'GOAnnotations{i}.lean'] = emit_part(i, ids, by_gene, genes, years_, sha)
    if check:
        stale = [str(p.relative_to(ROOT)) for p, s in files.items() if not p.exists() or p.read_text() != s]
        if stale: sys.exit(f'stale, re-run the script: {stale}')
    elif not args.gaps:  # --gaps only reports
        OUT_LEAN.mkdir(parents=True, exist_ok=True)
        for p, s in files.items(): p.write_text(s)

    pct = lambda a, b: f'{a} of {b}, {100 * a / b:.1f} percent'
    one_paper = lambda keys_by: sum(1 for ks in keys_by.values() if ks and papers(ks) == 1)
    proc_in = {p: proc_keys[p] for p, _ in proc_list}
    print(f'GO release {bl.GO_RELEASE}: {counts["lines"]} GAF lines ({counts["lines_exp"]} experimental), '
          f'{counts["statements"]} statements, {counts["pmids"]} papers, {len(ents)} entities, {len(chunks) + 1} statement '
          f'modules; {len(others)} gene products outside the genes list (no experimental line)')
    print(f'G2 processes share (an immune process with a statement with a human or unstated-species paper, here or in the '
          f'cells, Reactome or GO-CAM libraries): {pct(counts["proc_share"], len(proc_list))}')
    exp_share = sum(1 for p, _ in proc_list if routes[p] or any(exp(stmts[k]) for k in proc_keys[p]))
    print(f'  beside it, with only experimental GO lines here (before G2.19b): {pct(exp_share, len(proc_list))}')
    print(f'  stated here (human GO annotation lines with a paper): {pct(counts["proc_stated"], len(proc_list))}; '
          f'with an experimental line: {counts["proc_exp"]}; evidence items by GO code: '
          + ', '.join(f'{c} {n}' for c, n in collections.Counter(code for ev in stmts.values() for _, code in ev).most_common()))
    only = lambda pred: sum(1 for p, _ in proc_list if not proc_keys[p] and pred(p))
    for lib in OTHER:
        print(f'  only in the {lib} library: {only(lambda p: any(r.startswith(lib + ":") for r in routes[p]))}')
    print(f'    of them only by a CL axiom with its cell\'s definition paper: {only(lambda p: routes[p] == ["cells:cl"])}')
    print(f'  beside it, not counted: only in a mouse context (G2.19c, waits for Dan): '
          f'{only(lambda p: not routes[p] and any(r[3] and r[2] in MOUSE_SPECIES for r in other.get(p, ())))}; '
          f'only with another species\' paper: '
          f'{only(lambda p: not routes[p] and any(r[3] and r[2] not in HUMAN_SPECIES + MOUSE_SPECIES for r in other.get(p, ())))}')
    # beside the headline: a process with an involved_in statement on a descendant by is_a or part_of follows by is_a
    # inheritance and RO's involved_in o part_of chain, but is not stated (the acts_upstream_of family has no such chain)
    involved = {k[2] for k in stmts if k[1] == 'involved_in'}
    derivable = sum(1 for p, _ in proc_list if proc_keys[p] or involved & bl.closure(p, down))
    print(f'  beside it, derivable from a statement about a descendant (is_a, part_of): {pct(derivable, len(proc_list))}')
    print(f'G2 genes share (a gene product with a statement): {pct(counts["genes_stated"], len(gene_list))}')
    print(f'single paper: {pct(counts["single"], counts["statements"])} statements; '
          f'{one_paper(proc_in)} of {counts["proc_stated"]} stated processes and '
          f'{one_paper(gene_keys)} of {counts["genes_stated"]} genes rest on one paper')
    print('statements by relation:', ', '.join(f'{QUALS[q][2]} {n}' for q, n in
                                                collections.Counter(k[1] for k in stmts).most_common()))
    print('with context:', ', '.join(f'{s} {n}' for s, n in collections.Counter(
        s for k in stmts for s, _ in k[3]).most_common()))
    print('extension parts dropped (once per alternative):', ', '.join(f'{r} {n}' for r, n in dropped.most_common()))
    if args.gaps:
        _, alt, _, reg = bl.ontology(go_path)
        gaps(proc_list, stmts, terms, alt, down, reg, other, check)


if __name__ == '__main__':
    main()
