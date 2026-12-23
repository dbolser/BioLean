"""Build the five G2 immunology lists (data/immunology/*.tsv) from pinned releases, plus manifest.json.

Lists (plan: docs/plan-2026-12-goals.md section 2.3):
  cells      Cell Ontology: leukocyte (CL:0000738) and every is_a/part_of descendant.
  processes  GO: immune system process (GO:0002376) and every is_a/part_of descendant.
  genes      Human gene products (UniProtKB proteins, RNAcentral miRNAs) with at least one experimental, non-NOT GO
             annotation to immune system process or a descendant by is_a, part_of or (positively/negatively_)regulates,
             which is GO's own "regulates closure" for annotations. Complexes (ComplexPortal) are left out: not genes.
             Column `core` says whether any such annotation hits the processes list itself (no regulates step).
  reactions  Reactome: every reaction-like event (Reaction, BlackBoxEvent, Polymerisation, Depolymerisation) under
             Immune System (R-HSA-168256), human, with the number of PMIDs Reactome cites for it.
  iei        Inborn errors of immunity: the IUIS 2024 classification table (July 2024, the table behind Poli et al.
             2025, J Hum Immunity), one row per disease, genetic defect and IUIS (sub)table; inheritances are joined. `gene` is the
             defect when it names one gene (an alias in brackets or "GOF" may follow), else empty (e.g. "Large (3Mb)
             deletion of 22q11.2", "CFHR1 CFHR2. CFHR3 CFHR4 CFHR5"). `omim` keeps only six-digit ids.
             iuis.org blocks scripts, so the file's sha256 is pinned and checked.

Every source is pinned. Reactome's content service only serves the current release, so the script refuses to run
when it is not REACTOME_RELEASE (bump the pin and re-check the counts instead).
Downloads are cached in $XDG_CACHE_HOME/biolean/immunology (default ~/.cache/...). Standard library only.
Usage: uv run python scripts/immunology/build_lists.py [--out data/immunology]
"""
import argparse, collections, csv, datetime, gzip, hashlib, json, os, pathlib, re, sys, urllib.request, zipfile
import xml.etree.ElementTree as ET

sys.path.insert(0, str(pathlib.Path(__file__).parents[1] / 'ontology'))
import obo  # noqa: E402

GO_RELEASE = '2026-08-05'
CL_RELEASE = 'v2026-11-13'
REACTOME_RELEASE = '98'
URL = {
    'cl': f'https://github.com/obophenotype/cell-ontology/releases/download/{CL_RELEASE}/cl-basic.obo',
    'go': f'https://release.geneontology.org/{GO_RELEASE}/ontology/go-basic.obo',
    'gaf': f'https://release.geneontology.org/{GO_RELEASE}/annotations/gaf/HUMAN-uniprot.gaf.gz',
    'reactome_version': 'https://reactome.org/ContentService/data/database/version',
    'reactome_tree': 'https://reactome.org/ContentService/data/eventsHierarchy/9606',
    'reactome_pmids': f'https://download.reactome.org/{REACTOME_RELEASE}/ReactionPMIDS.txt',
    'iuis': 'https://wp-iuis.s3.eu-west-1.amazonaws.com/app/uploads/2024/10/30094653/IUIS-IEI-list-for-web-site-July-2024V2.xlsx',
}
IUIS_SHA256 = '6e56ea25ef7601d72951289cda77293230f8f9add05d6a502ba126ffe35ad82b'
CELL_ROOT, PROCESS_ROOT, REACTOME_ROOT = 'CL:0000738', 'GO:0002376', 'R-HSA-168256'
EXPERIMENTAL = {'EXP', 'IDA', 'IPI', 'IMP', 'IGI', 'IEP', 'HTP', 'HDA', 'HMP', 'HGI', 'HEP'}
REACTION_TYPES = {'Reaction', 'BlackBoxEvent', 'Polymerisation', 'Depolymerisation'}
GENE_TYPES = {('UniProtKB', 'protein'), ('RNAcentral', 'miRNA')}
CACHE = pathlib.Path(os.environ.get('XDG_CACHE_HOME', pathlib.Path.home() / '.cache')) / 'biolean' / 'immunology'


def get(url):
    req = urllib.request.Request(url, headers={'User-Agent': 'biolean-immunology-lists'})  # Reactome refuses urllib's
    with urllib.request.urlopen(req, timeout=300) as r: return r.read()


def cache_path(key, name=None):
    """Where `fetch` keeps URL[key]: keyed by the full URL, so a bumped release never reuses another release's bytes."""
    return CACHE / hashlib.sha256(URL[key].encode()).hexdigest()[:12] / (name or URL[key].rsplit('/', 1)[-1])


def fetch(key, name=None):
    """Path of the cached download of URL[key]; download it first if missing. `name` overrides the file name."""
    path = cache_path(key, name)
    if not path.exists():
        path.parent.mkdir(parents=True, exist_ok=True)
        print(f'downloading {URL[key]}', file=sys.stderr)
        tmp = path.with_suffix(path.suffix + '.part'); tmp.write_bytes(get(URL[key])); tmp.rename(path)
    return path


def downloaded(path): return datetime.date.fromtimestamp(path.stat().st_mtime).isoformat()


def sha256(path): return hashlib.sha256(path.read_bytes()).hexdigest()


def closure(root, children):
    """`root` and everything reachable from it through `children` (a dict of sets)."""
    seen, stack = {root}, [root]
    while stack:
        for c in children.get(stack.pop(), ()):
            if c not in seen: seen.add(c); stack.append(c)
    return seen


def ontology(path):
    """Live terms, alt_id map, and child maps (is_a + part_of; regulates) of an OBO file."""
    terms = {t['id']: t for t in obo.terms(path) if not t['obsolete']}
    alt = {a: t['id'] for t in terms.values() for a in t['alt_id']}
    down, reg = collections.defaultdict(set), collections.defaultdict(set)
    for t in terms.values():
        for p in t['is_a'] + t['part_of']: down[p].add(t['id'])
        for p in t['regulates']: reg[p].add(t['id'])
    return terms, alt, down, reg


def term_list(path, root):
    terms, _, down, _ = ontology(path)
    ids = closure(root, down) & terms.keys()
    return [{'id': i, 'label': terms[i]['name']} for i in sorted(ids)]


def gene_list(go_path, gaf_path):
    terms, alt, down, reg = ontology(go_path)
    core = closure(PROCESS_ROOT, down)
    both = {k: down[k] | reg[k] for k in down.keys() | reg.keys()}
    full = closure(PROCESS_ROOT, both) & terms.keys()
    genes = {}
    with gzip.open(gaf_path, 'rt', encoding='utf-8') as f:
        for line in f:
            if line.startswith('!'): continue
            c = line.rstrip('\n').split('\t')
            db, acc, symbol, qual, go, ref, code, typ, taxon = c[0], c[1], c[2], c[3], c[4], c[5], c[6], c[11], c[12]
            go = alt.get(go, go)
            if code not in EXPERIMENTAL or 'NOT' in qual.split('|') or go not in full: continue
            if (db, typ) not in GENE_TYPES or taxon.split('|')[0] != 'taxon:9606': continue
            g = genes.setdefault(f'{db}:{acc}', {'symbol': symbol, 'type': typ, 'terms': set(), 'refs': set(),
                                                 'codes': set(), 'core': False})
            g['terms'].add(go); g['codes'].add(code); g['core'] |= go in core
            g['refs'].update(r for r in ref.split('|') if r.startswith('PMID:'))
    return [{'id': k, 'symbol': g['symbol'], 'type': g['type'], 'core': 'yes' if g['core'] else 'no',
             'n_terms': len(g['terms']), 'n_pmids': len(g['refs']), 'evidence': ','.join(sorted(g['codes']))}
            for k, g in sorted(genes.items())]


def reaction_list(tree_path, pmid_path):
    tree = json.loads(tree_path.read_text())
    top = next(n for n in tree if n['stId'] == REACTOME_ROOT)
    pmids = collections.defaultdict(set)
    for line in pmid_path.read_text().splitlines():
        rid, _, pmid = line.partition('\t')
        if rid.startswith('R-HSA-'): pmids[rid].add(pmid)
    found = {}  # stId -> (type, name, set of branches: children of the root)

    def walk(node, branch):
        for c in node.get('children', []):
            b = branch or c['stId']
            if c['type'] in REACTION_TYPES:
                found.setdefault(c['stId'], (c['type'], c['name'], set()))[2].add(b)
            walk(c, b)
    walk(top, None)
    return [{'id': k, 'type': t, 'name': n, 'branches': '|'.join(sorted(b)), 'n_pmids': len(pmids[k])}
            for k, (t, n, b) in sorted(found.items())]


def xlsx_rows(path):
    """Rows of the first sheet of an .xlsx file as lists of stripped strings (standard library only)."""
    ns = {'m': 'http://schemas.openxmlformats.org/spreadsheetml/2006/main'}
    col = lambda ref: sum((ord(ch) - 64) * 26 ** i for i, ch in enumerate(reversed(re.match(r'[A-Z]+', ref)[0]))) - 1
    with zipfile.ZipFile(path) as z:
        shared = [''.join(t.text or '' for t in si.iter(f'{{{ns["m"]}}}t'))
                  for si in ET.fromstring(z.read('xl/sharedStrings.xml')).findall('m:si', ns)]
        sheet = ET.fromstring(z.read('xl/worksheets/sheet1.xml'))
    for row in sheet.iter(f'{{{ns["m"]}}}row'):
        cells = {}
        for c in row.findall('m:c', ns):
            v = c.find('m:v', ns)
            text = c.find('m:is/m:t', ns)
            val = shared[int(v.text)] if c.get('t') == 's' and v is not None else (
                text.text if text is not None else (v.text if v is not None else ''))
            cells[col(c.get('r'))] = ' '.join((val or '').split())
        yield [cells.get(i, '') for i in range(max(cells, default=-1) + 1)]


IEI_COUNT_COLUMNS = {
    't_cell_count': 'T cell count',
    'b_cell_count': 'B cell count',
    'neutrophil_count': 'Neutrophil count',
}
IEI_NK_COLUMNS = {
    'nk_t_cell_count': 'T cell count',
    'nk_other_affected_cells': 'Other affected cells',
    'nk_associated_features': 'Associated features',
}
IEI_NO_COUNTS = {'', 'na', 'not assessed', 'not reported', 'most patients died early, no data'}
# NK has no dedicated column. Match explicit abundance descriptions, including shared counts.
IEI_NK_COUNTS = re.compile(
    r'\b(?:(?:normal to low|low to normal|low or normal|very low|low|decreased|nl|normal|variable) '
    r'NK(?: cell (?:numbers|counts)| cells?| counts?)?(?=$|[.,;]| with poor function)'
    r'|normal (?:T, NK cell numbers|numbers (?:of )?T(?:,| and) NK cells?)'
    r'|NK (?:cell numbers normal|cells normal|(?:cell )?lymphopenia)'
    r'|low monocytes, DC, NK'
    r'|increased MAIT, Tfh cells, NK cells)\b', re.I)


def iei_list(path):
    if sha256(path) != IUIS_SHA256: sys.exit(f'{path}: sha256 differs from the pinned IUIS table')
    rows = iter(xlsx_rows(path))
    head = next(rows)
    columns = ('Disease', 'Genetic defect', 'Inheritance', 'OMIM', 'Major category', 'Subcategory')
    at = {h: head.index(h) for h in (*columns, *IEI_COUNT_COLUMNS.values(), *IEI_NK_COLUMNS.values())}
    hpo = [i for i, h in enumerate(head) if h.startswith('HPO')]
    cell_fields = (*IEI_COUNT_COLUMNS, *IEI_NK_COLUMNS)
    found = {}
    for r in rows:
        r += [''] * (len(head) - len(r))
        disease, defect = r[at['Disease']], r[at['Genetic defect']]
        if not disease: continue
        cat, sub = r[at['Major category']], r[at['Subcategory']]
        tag = 'T' + '.'.join(m[1] for m in (re.match(r'Table (\d+)', cat), re.match(r'Subtable (\d+)', sub)) if m)
        # tag "T4.3" is IUIS table 4, subtable 3
        symbol = re.sub(r' (\([A-Z0-9]+\)|GOF)$', '', defect)  # "CD40 (TNFRSF5)" and "PIK3CD GOF" name one gene
        e = found.setdefault((defect, disease, cat, sub), {
            'id': f'{defect} / {disease} / {tag}', 'disease': disease,
            'gene': symbol if re.fullmatch(r'[A-Z][A-Z0-9-]*[A-Z0-9]|C\d+orf\d+', symbol) else '', 'defect': defect,
            'inheritance': set(), 'omim': set(), 'category': cat, 'subcategory': sub, 'hpo': set(),
            **{key: set() for key in cell_fields}})
        e['inheritance'].add(r[at['Inheritance']])
        e['omim'].update(re.findall(r'(?<!\d)\d{6}(?!\d)', r[at['OMIM']]))
        e['hpo'].update(h for i in hpo for h in re.findall(r'HP:\d{7}', r[i]))
        for key, col in IEI_COUNT_COLUMNS.items():
            value = r[at[col]]
            if value.casefold() not in IEI_NO_COUNTS:
                e[key].add(value)
        for key, col in IEI_NK_COLUMNS.items():
            e[key].update(m[0] for m in IEI_NK_COUNTS.finditer(r[at[col]]))
    join = lambda xs: '|'.join(sorted(x for x in xs if x))
    return [{**e, **{key: join(e[key]) for key in ('inheritance', 'omim', 'hpo', *cell_fields)}}
            for _, e in sorted(found.items())]


def write_tsv(path, rows):
    with open(path, 'w', newline='', encoding='utf-8') as f:
        w = csv.DictWriter(f, fieldnames=list(rows[0]), delimiter='\t', lineterminator='\n')
        w.writeheader(); w.writerows(rows)


def main():
    ap = argparse.ArgumentParser(description=__doc__.split('\n')[0])
    ap.add_argument('--out', default='data/immunology')
    out = pathlib.Path(ap.parse_args().out); out.mkdir(parents=True, exist_ok=True)

    live = get(URL['reactome_version']).decode().strip()
    if live != REACTOME_RELEASE:
        sys.exit(f'Reactome serves release {live}, pinned {REACTOME_RELEASE}: bump REACTOME_RELEASE and re-check counts')
    cl, go, gaf = fetch('cl'), fetch('go'), fetch('gaf')
    iuis = fetch('iuis')
    tree, pmids = fetch('reactome_tree', f'eventsHierarchy-9606-r{REACTOME_RELEASE}.json'), fetch('reactome_pmids')

    lists = [
        ('cells', 'an immune cell type', term_list(cl, CELL_ROOT), [URL['cl']], f'CL {obo.version(cl)}', [cl]),
        ('processes', 'an immune process', term_list(go, PROCESS_ROOT), [URL['go']], f'GO {obo.version(go)}', [go]),
        ('genes', 'a human gene product with experimental immune GO annotation', gene_list(go, gaf),
         [URL['go'], URL['gaf']], f'GO {obo.version(go)}, GO release {GO_RELEASE}', [go, gaf]),
        ('reactions', 'a Reactome reaction-like event under Immune System', reaction_list(tree, pmids),
         [URL['reactome_tree'], URL['reactome_pmids']], f'Reactome release {REACTOME_RELEASE}', [tree, pmids]),
        ('iei', 'an inborn error of immunity (disease and genetic defect)', iei_list(iuis), [URL['iuis']],
         'IUIS IEI classification, 2024 update (table of July 2024, file V2 of 2024-10-30)', [iuis]),
    ]
    manifest = []
    for name, unit, rows, urls, version, paths in lists:
        write_tsv(out / f'{name}.tsv', rows)
        manifest.append({'list': name, 'file': f'{name}.tsv', 'unit': unit, 'rows': len(rows), 'version': version,
                         'sources': [{'url': u, 'sha256': sha256(p)} for u, p in zip(urls, paths)],
                         'downloaded': sorted({downloaded(p) for p in paths})})
        print(f'{name}: {len(rows)}')
    (out / 'manifest.json').write_text(json.dumps(manifest, indent=1) + '\n')


if __name__ == '__main__':
    main()
