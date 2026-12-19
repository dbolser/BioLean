"""G2.9: every IUIS inborn error is a Lean row; steps reuse the G2.3 GO statements, or (G2.9b) the gene's other
experimental GO process statements; symptoms carry HPO papers; the summary the script printed agrees with the Lean it
generated."""
import csv, json, pathlib, re, subprocess, sys

import pytest

from biolean.evidence import lookup

ROOT = pathlib.Path(__file__).parents[1]
DATA = ROOT / 'data' / 'immunology'
LEAN = ROOT / 'BioLean' / 'Lib' / 'Immune'
SCRIPT = ROOT / 'scripts' / 'immunology' / 'import_iei.py'
ROW = re.compile(r'^def (row\d{3}) : Row :=\n  \{ id := "(.*)", gene := (.*), diseases := \[(.*)\],\n'
                 r'    cause := \[(.*)\],\n    steps := (.*),\n    symptoms := (.*),\n'
                 r'    cellCounts := \[([^\n]*(?:\n      [^\n]*)*)\] \}$', re.M)


def tsv(name):
    with open(DATA / name, newline='', encoding='utf-8') as f:
        return list(csv.DictReader(f, delimiter='\t'))


def rows():
    return ROW.findall((LEAN / 'IEI.lean').read_text())


def test_every_iuis_row_is_a_lean_row_in_list_order():
    ids = [r['id'] for r in tsv('iei.tsv')]
    assert [r[1] for r in rows()] == ids
    listed = re.search(r'^def rows : List Row := \[\n(.*?)\]$', (LEAN / 'IEI.lean').read_text(), re.M | re.S)[1]
    assert re.findall(r'row\d{3}', listed) == [r[0] for r in rows()]
    assert [r['id'] for r in tsv('iei_stated.tsv')] == ids


def defs(glob):
    return [m for p in LEAN.glob(glob) for m in re.findall(r'^def (\S+) ', p.read_text(), re.M)]


def test_steps_reuse_the_go_statements():
    go, other = set(defs('GOAnnotations[0-9]*.lean')), set(defs('IEISteps[0-9]*.lean'))
    up = {d for d in defs('IEIUniProt.lean') if d.startswith('uniprot_')}
    rx = {d for d in defs('IEIReactome.lean') if d.startswith('reactome_')}
    ps = {d for d in defs('IEIPaperSteps.lean') if d.startswith('paper_')}
    for r in rows():  # steps are one kind of GO gene products' statements and nothing else
        assert re.fullmatch(r'\[\]|GO\.(gene|other|uniprot|reactome|paper)_\S+\.statements( \+\+ GO\.\1_\S+\.statements)*',
                            r[5]), r[5]
    used = {g for r in rows() for g in re.findall(r'GO\.((?:gene|other|uniprot|reactome|paper)_\S+)\.statements', r[5])}
    assert used & go and used & other and used & up and used & rx and used <= go | other | up | rx | ps
    # an other step only for a gene with no immune statement; a UniProt step (G2.13) only for a gene with neither
    strip = lambda s, pre: {g.removeprefix(pre) for g in s}
    assert not strip(other, 'other_') & strip(go, 'gene_')
    assert not strip(up, 'uniprot_') & (strip(go, 'gene_') | strip(other, 'other_'))
    # a Reactome step (G2.13b) only for a protein with none of the three
    assert not strip(rx, 'reactome_') & (strip(go, 'gene_') | strip(other, 'other_') | strip(up, 'uniprot_'))
    # a paper step (G2.13d) only for a product with none of the four
    assert not strip(ps, 'paper_') & (strip(go, 'gene_') | strip(other, 'other_') | strip(up, 'uniprot_')
                                     | strip(rx, 'reactome_'))
    # nothing of GO's or CL's is redefined here, and the step terms add to the GO namespace, never repeat it
    assert not re.search(r'^def (GO|CL|UniProtKB)_', (LEAN / 'IEIEntities.lean').read_text(), re.M)
    shared = (defs('GOEntities.lean') + defs('GOHelpers.lean') + defs('IEIStepTerms.lean') + defs('IEIUniProt.lean')
              + defs('IEIReactome.lean') + defs('IEIPaperSteps.lean'))
    assert len(shared) == len(set(shared))


def test_summary_tsv_matches_the_lean():
    stated = tsv('iei_stated.tsv')
    lean = rows()
    for s, (_, _, gene, diseases, _, steps, symptoms, _) in zip(stated, lean):
        assert (steps != '[]') == (int(s['step_papers']) > 0), s['id']
        assert s['step_source'] == ('immune' if 'GO.gene_' in steps else 'other' if 'GO.other_' in steps
                                    else 'uniprot' if 'GO.uniprot_' in steps
                                    else 'reactome' if 'GO.reactome_' in steps
                                    else 'paper' if 'GO.paper_' in steps else ''), s['id']
        assert (symptoms != '[]') == (int(s['symptom_papers']) > 0), s['id']
        assert (diseases.split(', ') if diseases else []) == [re.sub(r'\W', '_', d) for d in s['diseases'].split('|') if d]
        assert (s['stated'] == 'yes') == (steps != '[]' and symptoms != '[]')
    index = (LEAN / 'IEI.lean').read_text()
    pinned = dict(re.findall(r'theorem (\w+) : .* = (\d+) := by decide', index))
    assert int(pinned['rows_length']) == len(stated)
    assert int(pinned['with_steps']) == sum(int(s['step_papers']) > 0 for s in stated)
    assert int(pinned['with_symptoms']) == sum(int(s['symptom_papers']) > 0 for s in stated)
    assert int(pinned['with_paper']) == sum(s['stated'] == 'yes' for s in stated)


def test_iuis_cell_counts_link_each_source_entry_to_its_cl_type():
    columns = [
        ('t_cell_count', '0000084', 'T cell count'),
        ('b_cell_count', '0000236', 'B cell count'),
        ('neutrophil_count', '0000775', 'Neutrophil count'),
        ('nk_t_cell_count', '0000623', 'T cell count'),
        ('nk_other_affected_cells', '0000623', 'Other affected cells'),
        ('nk_associated_features', '0000623', 'Associated features'),
    ]
    quoted = r'"(?:[^"\\]|\\.)*"'
    entry = re.compile(rf'cellCount CL\.CL_(\d+) ({quoted}) ({quoted})')
    source_rows = tsv('iei.tsv')
    for source, (_, row_id, *_, body) in zip(source_rows, rows(), strict=True):
        expected = [(cl, column, text) for key, cl, column in columns for text in source[key].split('|') if text]
        assert [(cl, json.loads(col), json.loads(text)) for cl, col, text in entry.findall(body)] == expected, row_id
    by_defect = {row['defect']: row for row in source_rows}
    assert by_defect['IL2RG']['nk_other_affected_cells'] == 'Low NK'
    assert by_defect['CRACR2A']['nk_t_cell_count'] == 'Normal NK cell numbers'
    assert not any(by_defect['FCGR3A'][key] for key, cl, _ in columns if cl == '0000623')
    helpers = (LEAN / 'IEIEntities.lean').read_text()
    assert 'pmid := 41608114, year := 2025' in helpers
    assert 'iuisEvidence s!"IUIS 2024 table; {column}"' in helpers


def test_iuis_cell_counts_rebuild_from_the_pinned_workbook():
    sys.path.insert(0, str(SCRIPT.parent))
    import build_lists as bl
    url = bl.URL['iuis']
    workbook = bl.CACHE / bl.hashlib.sha256(url.encode()).hexdigest()[:12] / url.rsplit('/', 1)[-1]
    if not workbook.exists():
        pytest.skip('IUIS workbook not cached')
    assert bl.iei_list(workbook) == tsv('iei.tsv')


def test_symptom_evidence_uses_the_c4_table_and_pinned_years():
    ents = (LEAN / 'IEIEntities.lean').read_text()
    makers = re.findall(r'def (\w+) \(pmid year : Nat\) : Evidence :=\n  \{ pmid, year, kind := \.(\w+), '
                        r'eco := some "(ECO:\d{7})"', ents)
    assert {m[0] for m in makers} == {'PCS', 'TAS', 'ORPHA', 'reviewedUniProt'}
    for _, kind, eco in makers: assert lookup(eco).kind == kind
    years = {r['pmid']: r['year'] for r in tsv('iei_pmid_years.tsv')}
    items = [m for p in LEAN.glob('IEISymptoms*.lean')
             for m in re.findall(r'\b(PCS|TAS|ORPHA) (\d+) (\d{4})\b', p.read_text())]
    assert items and all(years[pmid] == year for _, pmid, year in items)
    assert {code for code, _, _ in items} == {'PCS', 'TAS', 'ORPHA'}


def test_g29d_symptom_sources():
    """G2.9d: HPO first; Orphanet's own annotations (ORPHA evidence, on an Orphanet disorder) only for a row HPO gives
    no symptom with a paper; OMIM susceptibilities and merged inheritances only where nothing else matched."""
    stated = tsv('iei_stated.tsv')
    for s, (_, _, _, _, _, _, symptoms, _) in zip(stated, rows()):
        assert s['symptom_source'] == ('' if s['symptom_papers'] == '0' else s['symptom_source']), s['id']
        if s['symptom_source'] == 'orphanet':
            assert re.fullmatch(r'symptoms_ORPHA_\d+( \+\+ symptoms_ORPHA_\d+)*', symptoms), s['id']
        elif s['symptom_source'] in ('hpo', 'genereviews', 'papers'):  # G2.9j, G2.9f: test_genereviews.py, test_symptom_papers.py
            # G2.9h: a case_report row's disease is the IUIS row's own, a local id
            # G2.13e: an inheritance conflict's list is its subtype's own (OMIM_259680_AD)
            d = r'BIOLEAN_iei_\w+' if s['match'] == 'case_report' else r'OMIM_\d+(_A[DR])?'
            assert re.fullmatch(rf'symptoms_{d}( \+\+ symptoms_{d})*', symptoms), s['id']
        else: assert symptoms == '[]', s['id']
        assert (s['match'] == 'case_report') == s['diseases'].startswith('BIOLEAN:iei.'), s['id']
        if s['match'] == 'case_report': assert s['symptom_source'] == 'papers' and '|' not in s['diseases'], s['id']
    sources = {s['symptom_source'] for s in stated}
    assert sources == {'', 'hpo', 'orphanet', 'genereviews', 'papers'}
    for p in LEAN.glob('IEISymptoms*.lean'):  # ORPHA evidence on Orphanet disorders only, HPO's on OMIM diseases only
        for subject, items in re.findall(r'^  hasPhenotype (\S+) \S+ \[(.*)\]', p.read_text(), re.M):
            codes = set(re.findall(r'\b(PCS|TAS|ORPHA) \d+', items))
            assert codes == {'ORPHA'} if subject.startswith('ORPHA_') else codes <= {'PCS', 'TAS'}, subject
    by_match = {m: [s for s in stated if s['match'] == m] for m in ('modes', 'susceptibility')}
    assert all(len(s['diseases'].split('|')) >= 2 for s in by_match['modes'])
    assert all(s['diseases'].startswith('OMIM:') for s in by_match['susceptibility'])


def test_other_step_evidence_is_experimental_with_pinned_years():
    years = {r['pmid']: r['year'] for r in tsv('iei_pmid_years.tsv')}
    codes = 'EXP|IDA|IPI|IMP|IGI|IEP|HTP|HDA|HMP|HGI|HEP'
    items = [m for p in LEAN.glob('IEISteps[0-9]*.lean') for m in re.findall(rf'\b({codes}) (\d+) (\d{{4}})\b', p.read_text())]
    assert items and all(years[pmid] == year for _, pmid, year in items)
    for p in LEAN.glob('IEISteps[0-9]*.lean'):  # every statement carries at least one such item
        lines = re.findall(r'^  \w+[PR] (?:UniProtKB|RNAcentral)_.*$', p.read_text(), re.M)
        assert lines
        for line in lines: assert re.search(rf'\[({codes}) \d+ \d{{4}}', line), line
    # G2.13b: RNA genes' steps (RNAcentral, stated as chemicals as G2.3 states miRNAs)
    assert re.search(r'^def other_RNAcentral_\S+ : Gene', (LEAN / 'IEISteps1.lean').read_text(), re.M)


def test_reactome_steps_cite_reactome_papers_with_pinned_years():
    """G2.13b: each Reactome step is `protein participates in reaction` with the reaction's papers, as Reactome's
    traceable author statements (TAS, ECO:0000304)."""
    text = (LEAN / 'IEIReactome.lean').read_text()
    kind, eco = re.search(r'def RX \(pmid year : Nat\) : Evidence :=\n  \{ pmid, year, kind := \.(\w+), '
                          r'eco := some "(ECO:\d{7})"', text).groups()
    assert eco == 'ECO:0000304' and lookup(eco).kind == kind
    years = {r['pmid']: r['year'] for r in tsv('iei_pmid_years.tsv')}
    lines = re.findall(r'^  participatesRX UniProtKB_\w+ Reactome_R_HSA_\d+ \[(.*)\]', text, re.M)
    assert lines
    for items in lines:
        pairs = re.findall(r'RX (\d+) (\d{4})', items)
        assert pairs and all(years[p] == y for p, y in pairs), items


def test_paper_steps_are_opus_confirmed_quotes():
    """G2.13d: each paper step's evidence is a pinned quote that Haiku marked sound and Opus confirmed: experimental
    evidence (ECO:0000006), or for a review the author's traceable statement (ECO:0000304)."""
    text = (LEAN / 'IEIPaperSteps.lean').read_text()
    makers = dict((h, (k, e)) for h, k, e in re.findall(
        r'def (PSR?) \(pmid year : Nat\) \(study quote : String\) : Evidence :=\n  \{ pmid, year, '
        r'kind := \.(\w+), eco := some "(ECO:\d{7})"', text))
    assert {h: e for h, (_, e) in makers.items()} == {'PS': 'ECO:0000006', 'PSR': 'ECO:0000304'}
    assert all(lookup(e).kind == k for k, e in makers.values())
    pinned = {(r['product'], r['go'], r['pmid']) for r in tsv('iei_paper_steps.tsv')}
    assert pinned and all(r['haiku_sound'] == r['opus_sound'] == 'yes' for r in tsv('iei_paper_steps.tsv'))
    stated = set()
    for gene, body in re.findall(r'^def paper_(\S+) : Gene := ⟨"[^"]+", \[\n  (.*?)\]⟩$', text, re.M | re.S):
        for go, items in re.findall(r'involvedIn[PR] \S+ (GO_\d{7}) \[(.*)\]', body):
            stated |= {(gene, go, p) for p in re.findall(r'PSR? (\d+) \d{4}', items)}
    assert stated == {(u.replace(':', '_'), g.replace(':', '_'), p) for u, g, p in pinned}


def test_generated_files_are_current():
    """Regenerates from the cached downloads; skipped when they are not cached."""
    sys.path.insert(0, str(SCRIPT.parent))
    import import_iei
    bl = import_iei.bl
    for url, _ in import_iei.PINS.values():
        if not (bl.CACHE / bl.hashlib.sha256(url.encode()).hexdigest()[:12] / url.rsplit('/', 1)[-1]).exists():
            pytest.skip(f'{url} not cached; run scripts/immunology/import_iei.py once')
    subprocess.run([sys.executable, str(SCRIPT), '--check'], check=True, capture_output=True)


def test_g29c_orphanet_and_model_picks():
    """G2.9c: Orphanet ids are well formed; every model-matched row has a pick among OMIM and Orphanet ids, and the
    rule 5 reference sample is 20 rows the model also picked for."""
    stated = tsv('iei_stated.tsv')
    picks = {r['id']: r for r in tsv_comments('iei_model_picks.tsv')}
    reference = {r['id']: r for r in tsv_comments('iei_pick_reference.tsv')}
    assert len(reference) == 20 and set(reference) <= set(picks) <= {s['id'] for s in stated}
    for s in stated:
        assert all(re.fullmatch(r'ORPHA:\d+', o) for o in filter(None, s['orphanet'].split('|'))), s['id']
        assert all(re.fullmatch(r'(OMIM|ORPHA):\d+|BIOLEAN:iei\.\w+\.\w+', d) for d in filter(None, s['diseases'].split('|'))), s['id']
        if s['match'] == 'model':
            pick = (reference.get(s['id']) or picks[s['id']])['pick'].split('|')
            assert set(filter(None, s['diseases'].split('|'))) <= set(pick), s['id']
        if s['diseases'].startswith('ORPHA:'): assert s['match'] in ('orphanet', 'model'), s['id']


def tsv_comments(name):
    with open(DATA / name, newline='', encoding='utf-8') as f:
        return list(csv.DictReader((line for line in f if not line.startswith('#')), delimiter='\t'))


def test_g29g_subtable_and_name_modes_rules():
    """G2.9g: of several candidates, the one with the IUIS subtable's own HPO term (or a term under it) is picked; else,
    for a merged AD|AR row, one best-named candidate per inheritance."""
    sys.path.insert(0, str(SCRIPT.parent))
    import import_iei
    below = lambda t: {t, t + '.child'}
    names = {'OMIM:1': 'Osteopetrosis 2', 'OMIM:2': 'Osteopetrosis 4', 'OMIM:3': 'Hypopigmentation'}
    inherit = {'OMIM:1': {'AD'}, 'OMIM:2': {'AR'}, 'OMIM:3': {'AD'}}
    genes = {'G': set(names)}
    row = dict(omim='', inheritance='AD|AR', disease='G deficiency associated osteopetrosis', hpo='HP:0002715')
    args = (genes, {}, names, inherit, set(), {})
    assert import_iei.match(row, 'G', *args, below) == ('modes', ['OMIM:1', 'OMIM:2'])
    row = {**row, 'hpo': 'HP:0002715|HP:X', 'disease': 'G deficiency'}
    phen = {'OMIM:3': {'HP:X.child'}}
    assert import_iei.match(row, 'G', genes, {}, names, inherit, set(), phen, below) == ('subtable', ['OMIM:3'])


def test_g29g_mondo_rows_are_immune_genes_hpo_does_not_link():
    """G2.9g: MONDO's gene links match only rows whose gene HPO's genes_to_disease links to no OMIM disease."""
    mondo = [s for s in tsv('iei_stated.tsv') if s['match'] == 'mondo']
    assert {s['hgnc_symbol'] for s in mondo} == {'PSMB10'}
    assert all(s['symptoms'] != '0' for s in mondo)


def test_g213_uniprot_steps_cite_experimental_papers():
    """G2.13: a UniProt Function step is `protein enables function`, the function labelled with a text block of the
    pinned note, and every one carries at least one ECO:0000269 paper (UP) with its pinned year; a block citing none
    is not a step."""
    years = {r['pmid']: r['year'] for r in tsv('iei_pmid_years.tsv')}
    lean = (LEAN / 'IEIUniProt.lean').read_text()
    assert lookup('ECO:0000269').kind == re.search(r'def UP .*\n  \{ pmid, year, kind := \.(\w+)', lean)[1]
    notes = {(r['accession'], r['text']): r['pmids'] for r in tsv_comments('iei_uniprot.tsv') if r['note'] == 'function'}
    unescape = lambda t: t.replace('\\"', '"').replace('\\\\', '\\')
    labels = {n: (a, unescape(t)) for n, a, t in re.findall(
        r'^def (UniProtKB_\w+_function\d+) : Entity \.function := ⟨"UniProtKB:(\w+)#function\d+", "(.*)"⟩$', lean, re.M)}
    lines = re.findall(r'^  enablesUP UniProtKB_\w+ (UniProtKB_\w+_function\d+) \[(.*)\]', lean, re.M)
    assert lines and len(lines) == len(labels)
    for name, items in lines:
        cited = re.findall(r'UP (\d+) (\d{4})', items)
        assert cited and all(years[p] == y for p, y in cited), name
        assert sorted(p for p, _ in cited) == sorted(notes[labels[name]].split('|')), name
    stated = tsv('iei_stated.tsv')
    assert all(int(s['uniprot_disease_papers']) >= 0 for s in stated)
    assert sum(s['step_source'] == 'uniprot' for s in stated) == 34


def test_g213c_uniprot_disease_matches_and_symptom_scope():
    reviewed = {r['id']: r for r in tsv_comments('iei_uniprot_matches.tsv')}
    stated = {s['id']: s for s in tsv('iei_stated.tsv')}
    assert {r['id'] for r in stated.values() if r['match'] == 'uniprot'} == reviewed.keys()
    lean = {r[1]: r for r in rows()}
    years = {r['pmid']: r['year'] for r in tsv('iei_pmid_years.tsv')}
    for rid, review in reviewed.items():
        row = stated[rid]
        assert row['diseases'] == review['disease']
        assert int(row['uniprot_disease_papers']) > 0
        pmid = review['pmid']
        assert f'reviewedUniProt {pmid} {years[pmid]}' in lean[rid][4]
        # ZAP70 takes HPO's; IL1R1 takes only papers on its own subtype (G2.13e, test_symptom_papers.py); STING1 none yet
        assert (row['symptom_source'], row['symptom_papers']) == {'ZAP70': ('hpo', '1'), 'IL1R1': ('papers', '3')}.get(
            row['gene'], ('', '0'))
    # PMVK, PSMD12 and RHBDF2 conflicted too; since G2.9h their disease is the IUIS row's own, from case reports
    assert {r['gene'] for r in stated.values() if r['match'] == 'conflict'} == {'OAS1', 'OAS2', 'RNASEL'}
    assert {'PMVK', 'PSMD12', 'RHBDF2'} <= {r['gene'] for r in stated.values() if r['match'] == 'case_report'}
