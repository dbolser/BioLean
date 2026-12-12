"""Import the 559 inborn errors of immunity of the G2 list (data/immunology/iei.tsv) into Lean as rows of gene, broken
step and immune symptom, and print the G2 inborn-errors share (task G2.9; plan docs/plan-2026-12-goals.md 2.3).

Sources (rule 4: imported, not hand-written):
  rows      the IUIS 2024 table (data/immunology/iei.tsv). It gives gene, disease, inheritance and OMIM ids, but no
            paper per row and no per-disease symptoms: its HPO columns are one term per IUIS table and subtable. The
            table as a whole is cited as the IUIS paper, Poli et al. 2025 (PMID 41608114).
  gene      the IUIS symbol resolved by HGNC (approved, then a unique previous symbol, then a unique alias): the
            NCBI Gene id names the gene, HGNC's UniProt ids find its GO gene products.
  disease   OMIM, through the HPO release's genes_to_disease.txt (NCBI mim2gene_medgen, Mendelian links to diseases
            HPO annotates). The IUIS OMIM column mostly holds the gene's MIM number, so each row is matched:
              omim         an IUIS OMIM id is itself an OMIM disease (of this gene, or of no gene)
              gene         the gene has exactly one such disease, and its inheritance does not contradict IUIS's
              conflict     the gene has exactly one, and its inheritance contradicts IUIS's: no disease
            With several, those whose inheritance does not contradict IUIS's are candidates, tried in turn:
              name         one candidate shares the most words with the IUIS disease name
              immune       one candidate has an immune phenotype in HPO (any evidence)
              inheritance  of those with one, exactly one shares an inheritance with the IUIS row (HPO's own
                           inheritance annotations)
              ambiguous    several, and neither picks one: no disease, so no symptoms
              none         no OMIM disease for the gene (or no single gene)
  symptom   HPO annotations (phenotype.hpoa) of that disease: phenotype terms under Abnormality of the immune system
            (HP:0002715), manual evidence (PCS, TAS) with a PMID reference, NOT annotations left out. Stated as
            `disease has phenotype (RO:0002200) term`, one evidence item per paper, kind and ECO id from the C4 table
            (PCS is ECO:0006017, TAS ECO:0000304, as HPO maps them). PMID years pinned in iei_pmid_years.tsv.
  step      the gene's human experimental GO immune annotations, already in Lean from task G2.3: each row reuses the
            statements of `BioLean.Immune.GO.gene_UniProtKB_...` for the gene's protein(s) (HGNC UniProt ids).
            Nothing is redefined. A gene with no experimental immune GO annotation has no step.
  cause     `gene is causal germline mutation in (RO:0004013) disease`, cited to the IUIS paper, its note naming
            the match above.

A row is stated with a paper when it has a step and a symptom, each with a PMID; that count is the G2 share.

Usage: uv run python scripts/immunology/import_iei.py [--check]
  --check   regenerate in memory and fail if the committed files differ; offline, it stops if a download is not cached.
"""
import argparse, collections, csv, io, json, pathlib, re, sys

ROOT = pathlib.Path(__file__).parents[2]
sys.path.insert(0, str(pathlib.Path(__file__).parent))
sys.path.insert(0, str(ROOT))
import build_lists as bl  # noqa: E402
import import_go  # noqa: E402
from biolean.evidence import lookup  # noqa: E402

DATA = ROOT / 'data' / 'immunology'
YEARS = DATA / 'iei_pmid_years.tsv'
OUT_TSV = DATA / 'iei_stated.tsv'
OUT_LEAN = ROOT / 'BioLean' / 'Lib' / 'Immune'
PARTS = 2  # symptom modules
HPO_RELEASE = 'v2026-12-09'  # the release data/diseases/ uses
HPO_BASE = f'https://github.com/obophenotype/human-phenotype-ontology/releases/download/{HPO_RELEASE}/'
PINS = {
    'hpoa': (HPO_BASE + 'phenotype.hpoa', 'ea804e729c3560e095bfe88b475911006c4abc9150bd64eedb7a0cb0d84e9f74'),
    'g2d': (HPO_BASE + 'genes_to_disease.txt', '21aab8cb142944b7e1df61c08d4351c7ca5cdd9445f970a8a6c267a33100c12f'),
    'hp': (HPO_BASE + 'hp-base.obo', '30cd8b254d3bd7a957b13de732de96f15c0b9278470e7bf330b60b456f98b2ea'),
    'hgnc': ('https://storage.googleapis.com/public-download-files/hgnc/archive/archive/monthly/tsv/'
             'hgnc_complete_set_2026-12-01.tsv', '93072525b78fe9af096a1ce20faf94aaa2f82344ee45bf690bd7111cf8937d6f'),
}
IUIS_PMID, IUIS_YEAR, IUIS_ECO = 41608114, 2025, 'ECO:0000304'  # Poli et al. 2025, J Hum Immun
IMMUNE_ROOT = 'HP:0002715'  # Abnormality of the immune system
HPO_ECO = {'PCS': 'ECO:0006017', 'TAS': 'ECO:0000304'}  # HPO's evidence codes, as HPO maps them to ECO
HPO_INHERITANCE = {'HP:0000006': 'AD', 'HP:0000007': 'AR', 'HP:0001419': 'XL', 'HP:0001423': 'XL',
                   'HP:0001417': 'XL'}
MATCHES = ('omim', 'gene', 'name', 'immune', 'inheritance', 'ambiguous', 'conflict', 'none')
# words that do not tell one disease of a gene from another
STOP = {'deficiency', 'syndrome', 'type', 'with', 'due', 'and', 'the', 'defect', 'disease', 'immunodeficiency',
        'mutation', 'autosomal', 'dominant', 'recessive', 'without', 'susceptibility'}

lean_name, lean_str = import_go.lean_name, import_go.lean_str


def tsv(path):
    with open(path, newline='', encoding='utf-8') as f:
        return list(csv.DictReader((line for line in f if not line.startswith('#')), delimiter='\t'))


def immune_terms(hp_path):
    """HPO terms under Abnormality of the immune system by is_a, with their labels."""
    kids, labels = collections.defaultdict(set), {}
    for t in bl.obo.terms(hp_path):
        labels[t['id']] = t['name']
        for p in t.get('is_a', []): kids[p.split()[0]].add(t['id'])
    return bl.closure(IMMUNE_ROOT, kids), labels


def read_hpo(hpoa_path, immune):
    """Disease names, inheritances, and immune symptoms {disease: {term: {(pmid, code)}}} from phenotype.hpoa."""
    names, inherit, symptoms, immune_any = {}, collections.defaultdict(set), collections.defaultdict(dict), set()
    skipped = collections.defaultdict(collections.Counter)  # per disease: immune annotations left out, by reason
    for r in tsv(hpoa_path):
        d = r['database_id']
        if not d.startswith('OMIM:'): continue
        names[d] = r['disease_name']
        if r['aspect'] == 'I' and r['hpo_id'] in HPO_INHERITANCE: inherit[d].add(HPO_INHERITANCE[r['hpo_id']])
        if r['aspect'] != 'P' or r['hpo_id'] not in immune: continue
        if r['qualifier'] != 'NOT': immune_any.add(d)  # an immune disease, by any evidence
        # a reference may list several sources, "OMIM:1;PMID:2;PMID:3": keep the papers
        pmids = [int(ref[5:]) for ref in r['reference'].split(';') if ref.startswith('PMID:')]
        if r['qualifier'] == 'NOT': skipped[d]['NOT'] += 1
        elif r['evidence'] not in HPO_ECO: skipped[d][f'evidence {r["evidence"]}'] += 1
        elif not pmids: skipped[d][f'reference {r["reference"].split(":")[0]}'] += 1
        else:
            for pmid in pmids: symptoms[d].setdefault(r['hpo_id'], set()).add((pmid, r['evidence']))
    return names, inherit, symptoms, skipped, immune_any


def hgnc_symbols(path):
    """IUIS symbol -> (approved symbol, NCBI Gene id, UniProt ids): approved symbols first, then a unique previous
    symbol, then a unique alias."""
    rows = [r for r in tsv(path) if r['status'] == 'Approved']
    approved = {r['symbol']: r for r in rows}
    by = {k: collections.defaultdict(list) for k in ('prev_symbol', 'alias_symbol')}
    for r in rows:
        for k in by:
            for s in filter(None, r[k].split('|')): by[k][s].append(r)
    def resolve(sym):
        r = approved.get(sym) or next((v[0] for k in by if len(v := by[k].get(sym, [])) == 1), None)
        return r and (r['symbol'], r['entrez_id'] and f'NCBIGene:{r["entrez_id"]}',
                      [f'UniProtKB:{u}' for u in r['uniprot_ids'].split('|') if u])
    return resolve


def words(name): return set(re.findall(r'[a-z0-9]+', name.lower())) - STOP


def match(row, symbol, gene_diseases, disease_genes, names, inherit, immune_any):
    """(match kind, OMIM diseases) for one IUIS row; the kinds are in the module docstring."""
    cands = sorted(gene_diseases.get(symbol, ()))
    om = {f'OMIM:{o}' for o in row['omim'].split('|') if o}
    # an IUIS OMIM id counts if it is a disease of this gene, or a disease OMIM links to no gene (a deletion)
    direct = sorted(d for d in om if d in cands or (d in names and not disease_genes.get(d)))
    if direct: return 'omim', direct
    if not cands: return 'none', []
    modes = set(re.findall(r'XL|AD|AR', row['inheritance']))
    fits = [d for d in cands if not inherit[d] or not modes or inherit[d] & modes]  # inheritance does not contradict
    if len(cands) == 1: return ('gene', fits) if fits else ('conflict', [])
    # several: the one sharing most words with the IUIS name, else the one HPO gives an immune phenotype
    score = {d: len(words(names[d]) & words(row['disease'])) for d in fits}
    best = max(score.values(), default=0)
    hit = [d for d, n in score.items() if n == best]
    if best and len(hit) == 1: return 'name', hit
    pool = [d for d in fits if d in immune_any]  # an inborn error of immunity has an immune phenotype
    if len(pool) == 1: return 'immune', pool
    strict = [d for d in pool if inherit[d] & modes]
    return ('inheritance', strict) if len(strict) == 1 else ('ambiguous', [])


HEADER = '''/-! # Inborn errors of immunity: {what}

Generated by `scripts/immunology/import_iei.py` from the IUIS 2024 table (`data/immunology/iei.tsv`) and HPO
{hpo} (`phenotype.hpoa`, `genes_to_disease.txt`, `hp-base.obo`). Do not edit.

{doc} -/
'''


def header(what, doc): return HEADER.format(what=what, hpo=HPO_RELEASE, doc=doc)


def emit_entities(ents):
    out = io.StringIO()
    out.write('import BioLean.Evidence\n\n')
    out.write(header('entities and helpers', f'''The {len(ents)} genes (NCBI Gene), OMIM diseases and HPO terms the rows name, labelled as HPO releases them.
Evidence makers for the IUIS paper and for HPO's PCS and TAS codes (kind and ECO id from the C4 table,
`data/evidence/evidence_codes.tsv`), and one statement maker per relation, so `Rel.accepts` is decided once.'''))
    out.write('\nnamespace BioLean.Immune.IEI\nopen BioLean\n\n')
    out.write(f'def hpoRelease : String := "HPO {HPO_RELEASE}"\n\n')
    e = lookup(IUIS_ECO)
    out.write(f'/-- The IUIS 2024 classification (Poli et al. 2025), {e.eco_label} ({e.eco_id}); `how` says how the row\n'
              'was matched to its OMIM disease. -/\n'
              f'def iuis (how : String) : Evidence :=\n  {{ pmid := {IUIS_PMID}, year := {IUIS_YEAR}, kind := {e.lean_kind}, '
              f'eco := some {lean_str(e.eco_id)},\n    note := s!"IUIS 2024 table; OMIM disease matched by {{how}}" }}\n\n')
    for code, eco in HPO_ECO.items():
        e = lookup(eco)
        out.write(f'/-- HPO {code}: {e.eco_label} ({e.eco_id}). -/\n'
                  f'def {code} (pmid year : Nat) : Evidence :=\n'
                  f'  {{ pmid, year, kind := {e.lean_kind}, eco := some {lean_str(e.eco_id)}, '
                  f'note := s!"HPO {code}, {{hpoRelease}}" }}\n\n')
    out.write('''def stmt (c : Claim) (ev : List Evidence) : Statement :=
  { id := s!"IEI:{c}", text := toString c, claim := c, evidence := ev }

abbrev E := Entity
/-- `gene` is causal germline mutation in (RO:0004013) `disease`. -/
def causes (a : E .gene) (b : E .disease) := stmt (.rel ⟨.ro, 4013, false⟩ a b)
/-- `disease` has phenotype (RO:0002200) `term`. -/
def hasPhenotype (a : E .disease) (b : E .phenotype) := stmt (.rel ⟨.ro, 2200, false⟩ a b)

/-- One inborn error of immunity: the IUIS row, its gene, OMIM disease(s), the cause, the broken steps (the gene's
GO immune statements, reused from `BioLean.Immune.GO`) and the immune symptoms (HPO). -/
structure Row where
  id : String
  gene : Option (E .gene)
  diseases : List (E .disease)
  cause : List Statement
  steps : List Statement
  symptoms : List Statement

def hasPaper (l : List Statement) : Bool := l.any (·.evidence.any (·.pmid != 0))

/-- The G2 bar for a row: a broken step and an immune symptom, each with a paper. -/
def Row.withPaper (r : Row) : Bool := hasPaper r.steps && hasPaper r.symptoms

''')
    for c in sorted(ents):
        k, label = ents[c]
        out.write(f'def {lean_name(c)} : E .{k} := ⟨{lean_str(c)}, {lean_str(label)}⟩\n')
    out.write('\nend BioLean.Immune.IEI\n')
    return out.getvalue()


def emit_symptoms(i, diseases, symptoms, years_):
    out = io.StringIO()
    out.write('import BioLean.Lib.Immune.IEIEntities\n\n')
    n = sum(len(symptoms[d]) for d in diseases)
    out.write(header(f'symptoms, part {i}', f'{len(diseases)} OMIM diseases and their {n} immune symptoms: '
                     '`disease has phenotype term`, one evidence item per paper.'))
    out.write('\nnamespace BioLean.Immune.IEI\nopen BioLean\n\n')
    for d in diseases:
        lines = [f'hasPhenotype {lean_name(d)} {lean_name(t)} ['
                 + ', '.join(f'{code} {p} {years_[p]}' for p, code in sorted(symptoms[d][t])) + ']'
                 for t in sorted(symptoms[d])]
        out.write(f'def symptoms_{lean_name(d)} : List Statement := [\n  ' + ',\n  '.join(lines) + ']\n\n')
    out.write('end BioLean.Immune.IEI\n')
    return out.getvalue()


def emit_index(nparts, rows, counts):
    out = io.StringIO()
    out.write('import BioLean.Lib.Immune.GOAnnotations\n'
              + ''.join(f'import BioLean.Lib.Immune.IEISymptoms{i}\n' for i in range(1, nparts + 1)) + '\n')
    out.write(header('rows', f'''The {counts["rows"]} inborn errors of the G2 list, one `Row` each, in the order of `data/immunology/iei.tsv`.
Steps reuse the GO statements of task G2.3 by name; symptoms are the HPO statements of the matched OMIM disease.

G2 inborn-errors share: {counts["stated"]} of {counts["rows"]} rows have a broken step and an immune symptom, each with a paper.
Beside it: {counts["steps"]} rows with a step, {counts["symptoms"]} with a symptom.'''))
    out.write('\nnamespace BioLean.Immune.IEI\nopen BioLean\n\n')
    for name, r in rows:
        out.write(f'/-- {r["id"]} -/\ndef {name} : Row :=\n  {{ id := {lean_str(r["id"])}, gene := '
                  + (f'some {lean_name(r["ncbi"])}' if r['ncbi'] else 'none')
                  + ', diseases := [' + ', '.join(map(lean_name, r['diseases'])) + '],\n'
                  + '    cause := [' + ', '.join(f'causes {lean_name(r["ncbi"])} {lean_name(d)} [iuis "{r["match"]}"]'
                                             for d in r['diseases'] if r['ncbi']) + '],\n'
                  + '    steps := ' + (' ++ '.join(f'GO.gene_{lean_name(u)}.statements' for u in r['uniprot']) or '[]')
                  + ',\n    symptoms := ' + (' ++ '.join(f'symptoms_{lean_name(d)}' for d in r['diseases']
                                                        if d in r['with_symptoms']) or '[]') + ' }\n\n')
    out.write('/-- Every row, in the order of the G2 list. -/\ndef rows : List Row := [\n  '
              + ',\n  '.join(n for n, _ in rows) + ']\n\n')
    out.write(f'''/-! The counts the script printed, checked by the kernel. -/
theorem rows_length : rows.length = {counts["rows"]} := by decide +kernel
theorem with_steps : (rows.filter (hasPaper ·.steps)).length = {counts["steps"]} := by decide +kernel
theorem with_symptoms : (rows.filter (hasPaper ·.symptoms)).length = {counts["symptoms"]} := by decide +kernel
theorem with_paper : (rows.filter Row.withPaper).length = {counts["stated"]} := by decide +kernel

end BioLean.Immune.IEI
''')
    return out.getvalue()


def main():
    ap = argparse.ArgumentParser(description=__doc__.split('\n')[0])
    ap.add_argument('--check', action='store_true')
    check = ap.parse_args().check
    paths = {}
    for key, (url, sha) in PINS.items():
        bl.URL[key] = url
        path = bl.CACHE / bl.hashlib.sha256(url.encode()).hexdigest()[:12] / url.rsplit('/', 1)[-1]
        if check and not path.exists(): sys.exit(f'{url} is not cached; run without --check once')
        paths[key] = bl.fetch(key)
        if bl.sha256(paths[key]) != sha: sys.exit(f'{paths[key]}: sha256 differs from the pin in this script')

    immune, hp_labels = immune_terms(paths['hp'])
    names, inherit, symptoms, skipped, immune_any = read_hpo(paths['hpoa'], immune)
    gene_diseases, disease_genes = collections.defaultdict(set), collections.defaultdict(set)
    for r in tsv(paths['g2d']):
        # a germline OMIM disease HPO annotates (the cause stated is a germline mutation)
        if r['association_type'] == 'MENDELIAN' and 'somatic' not in names.get(r['disease_id'], 'somatic').lower():
            gene_diseases[r['gene_symbol']].add(r['disease_id'])
            disease_genes[r['disease_id']].add(r['gene_symbol'])
    resolve = hgnc_symbols(paths['hgnc'])
    go_genes = {r['id'] for r in tsv(DATA / 'genes.tsv')}  # the gene products G2.3 put in Lean
    go_counts, gene_papers = {}, {}  # per GO gene product in Lean (G2.3): statements, distinct papers
    for p in OUT_LEAN.glob('GOAnnotations[0-9]*.lean'):
        for name, body in re.findall(r'^def gene_(\S+) : Gene := ⟨"[^"]+", \[\n  (.*?)\]⟩$', p.read_text(), re.M | re.S):
            go_counts[name] = len(body.split(',\n  '))
            gene_papers[name] = set(re.findall(r'\b[A-Z]{3} (\d+) \d{4}\b', body))

    rows, ents, used, counts = [], {}, set(), collections.Counter()
    for i, r in enumerate(tsv(DATA / 'iei.tsv'), 1):
        symbol, g, ups = (resolve(r['gene']) if r['gene'] else None) or (r['gene'], None, [])
        counts['symbol renamed'] += bool(r['gene'] and symbol != r['gene'])
        counts['symbol unresolved'] += bool(r['gene'] and not g)
        how, diseases = match(r, symbol, gene_diseases, disease_genes, names, inherit, immune_any)
        ids = sorted(u for u in ups if u in go_genes)
        if any(lean_name(u) not in go_counts for u in ids): sys.exit(f'{ids}: not in the GO Lean; run import_go.py')
        if g: ents[g] = ('gene', symbol)
        for d in diseases:
            ents[d] = ('disease', names[d])
        rows.append((f'row{i:03}', {**r, 'symbol': symbol, 'match': how, 'diseases': diseases, 'ncbi': g, 'uniprot': ids,
                                    'with_symptoms': {d for d in diseases if symptoms.get(d)}}))
        used |= {d for d in diseases if symptoms.get(d)}
    for d in used:
        for t in symptoms[d]: ents[t] = ('phenotype', hp_labels[t])
    pmids = sorted({p for d in used for ev in symptoms[d].values() for p, _ in ev})
    years_ = import_go.years(pmids, check, YEARS)
    matched = {d for _, r in rows for d in r['diseases']}
    left_out = sum((skipped[d] for d in matched), collections.Counter())

    # per row: steps and symptoms, with distinct papers
    table = io.StringIO()
    w = csv.writer(table, delimiter='\t', lineterminator='\n')
    w.writerow(['id', 'gene', 'hgnc_symbol', 'match', 'diseases', 'steps', 'step_papers', 'symptoms', 'symptom_papers', 'stated'])
    counts['rows'] = len(rows)
    for _, r in rows:
        steps = sum(go_counts[lean_name(u)] for u in r['uniprot'])
        step_papers = len(set().union(*(gene_papers[lean_name(u)] for u in r['uniprot'])))
        sym = [ev for d in r['with_symptoms'] for ev in symptoms[d].values()]
        sym_papers = len({p for ev in sym for p, _ in ev})
        stated = bool(step_papers and sym_papers)  # as `Row.withPaper` in Lean: a paper behind each
        counts['steps'] += bool(step_papers); counts['symptoms'] += bool(sym_papers); counts['stated'] += stated
        counts[f'match {r["match"]}'] += 1
        w.writerow([r['id'], r['gene'], r['symbol'] if r['ncbi'] else '', r['match'], '|'.join(r['diseases']), steps, step_papers, len(sym), sym_papers,
                    'yes' if stated else 'no'])

    order = sorted(used)
    size = -(-len(order) // PARTS)
    chunks = [order[i:i + size] for i in range(0, len(order), size)]
    files = {OUT_TSV: table.getvalue(), YEARS: 'pmid\tyear\n' + ''.join(f'{p}\t{years_[p]}\n' for p in pmids), OUT_LEAN / 'IEIEntities.lean': emit_entities(ents),
             OUT_LEAN / 'IEI.lean': emit_index(len(chunks), rows, counts)}
    for i, ds in enumerate(chunks, 1):
        files[OUT_LEAN / f'IEISymptoms{i}.lean'] = emit_symptoms(i, ds, symptoms, years_)
    if check:
        stale = [str(p.relative_to(ROOT)) for p, s in files.items() if not p.exists() or p.read_text() != s]
        if stale: sys.exit(f'stale, re-run the script: {stale}')
    else:
        for p, s in files.items(): p.write_text(s)

    pct = lambda a, b: f'{a} of {b}, {100 * a / b:.1f} percent'
    n_sym = sum(len(symptoms[d]) for d in used)
    print(f'IUIS 2024: {len(rows)} rows; HPO {HPO_RELEASE}: {len(used)} OMIM diseases with {n_sym} immune symptoms, '
          f'{len({p for d in used for ev in symptoms[d].values() for p, _ in ev})} papers')
    print(f'IUIS symbols: {counts["symbol renamed"]} renamed by HGNC, {counts["symbol unresolved"]} not found')
    print('disease match:', ', '.join(f'{m} {counts[f"match {m}"]}' for m in MATCHES))
    print(f'rows with a broken step (GO immune statement, G2.3): {pct(counts["steps"], len(rows))}')
    print(f'rows with an immune symptom (HPO, PMID): {pct(counts["symptoms"], len(rows))}')
    print(f'G2 inborn-errors share (step and symptom, each with a paper): {pct(counts["stated"], len(rows))}')
    print(f'immune annotations of the {len(matched)} matched diseases left out:',
          ', '.join(f'{k} {n}' for k, n in left_out.most_common()))


if __name__ == '__main__':
    main()
