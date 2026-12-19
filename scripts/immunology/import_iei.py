"""Import the 559 inborn errors of immunity of the G2 list (data/immunology/iei.tsv) into Lean as rows of gene, broken
step and immune symptom, and print the G2 inborn-errors share (task G2.9; plan docs/plan-2026-12-goals.md 2.3).

Sources (rule 4: imported, not hand-written):
  rows      the IUIS 2024 table (data/immunology/iei.tsv). It gives gene, disease, inheritance and OMIM ids, but no
            paper per row; its HPO columns are one term per IUIS table and subtable. The
            table as a whole is cited as the IUIS paper, Poli et al. 2025 (PMID 41608114).
  cells     the workbook's T-cell, B-cell and neutrophil count columns and explicit NK count descriptions in its
            other fields (G2.9e, extracted by build_lists.py). Each row links the available descriptions to the
            corresponding CL cell types and cites the IUIS paper. These entries are separate from the HPO and
            Orphanet symptoms used to score the row.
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
              modes        the IUIS row merges several inheritances (AD|AR), and each has exactly one candidate of
                           that inheritance alone: one disease per inheritance, all kept (task G2.9d)
              subtable     (task G2.9g) of those, exactly one has the IUIS subtable's own HPO term (the `hpo`
                           column, past Abnormality of the immune system), or a term under it, in HPO (any
                           evidence): it agrees with 12 of the 14 earlier Orphanet and model picks it replaces, and is
                           more specific for RAC2 and RFX5. A pick another row of the gene shares is dropped (IKZF2;
                           TRAF3's herpes simplex encephalitis row, whose disease IUIS's OMIM column gives its
                           haploinsufficiency row)
              modes        (task G2.9g, after the subtable) as `modes`, among the candidates sharing the most words
                           with the IUIS name: CLCN7's AD|AR osteopetrosis, not its AD hypopigmentation disease
              ambiguous    several, and neither picks one: no disease, so no symptoms
              none         no OMIM disease for the gene (or no single gene)
            A row left ambiguous, conflict or none is then matched through Orphanet (task G2.9c; Orphadata release
            of 2026-06-23, CC BY 4.0; its URLs are not versioned, so the sha256 pins fail once Orphanet replaces the
            files). Candidates are the Orphanet disorders the gene has a disease-causing germline mutation in
            (product 6) that are immune: in Orphanet's classification of rare immunological diseases (product 3,
            id 195), or with an immune phenotype in HPO's Orphanet annotations. Orphanet's inheritance (product 9)
            must not contradict IUIS's. Of several, one sharing the most words with the IUIS name is kept, else the
            one in the immune classification, else all if they map to the same OMIM diseases. Orphanet has no IUIS
            codes, so a pick is dropped when another IUIS row of the same gene gets the same (a GOF and a LOF row, say)
            or shares more words with its name.
              orphanet     the Orphanet disorder's OMIM mappings (exact, narrower or broader; product 1) that are
                           OMIM diseases of the gene whose inheritance does not contradict IUIS's, else (none such)
                           the Orphanet disorder itself
              model        (the fallback) a row still ambiguous or in conflict: a cheap model picked the disease
                           from the gene's OMIM diseases and Orphanet disorders, or none (iei_model_picks.tsv, by
                           scripts/immunology/pick_iei.py); in its 20-row check sample the reference picks
                           (iei_pick_reference.tsv) stand where they differ
              susceptibility  (task G2.9d, last) a row with no disease yet tries the gene's OMIM susceptibility
                           links (genes_to_disease.txt POLYGENIC: NCBI mim2gene_medgen's tag for an OMIM phenotype in
                           braces, "{Encephalopathy, acute, infection-induced}") by the same rules from `omim` to
                           `modes`, among those with an immune phenotype in HPO (any evidence). Many IUIS rows of
                           Table 6 are such susceptibilities (TLR3, UNC93B1, CD46, IL18BP).
                           A pick another row of the gene shares is dropped, as for Orphanet.
              mondo        (task G2.9g, last) a row with no disease yet takes MONDO's gene links instead of HPO's
                           (MONDO release v2026-12-01, `has material basis in germline mutation in` an HGNC gene):
                           the OMIM diseases equivalent to those MONDO diseases (xref MONDO:equivalentTo) with an
                           immune phenotype in HPO (any evidence), by the same rules from `gene` to `modes`, for a gene HPO's genes_to_disease.txt
                           links to no OMIM disease (PSMB10). A pick another row of the gene shares is dropped.
                           Most new IUIS genes (ATG4A, CRACR2A, ERN1, GINS4, IRAK1) have no MONDO disease either; the
                           MONDO diseases with no OMIM or Orphanet equivalent (TNFSF13, SH2B3, POLR3A) have no HPO
                           annotations, so no symptoms. Orphadata had no release newer than 2026-06-23 on 2026-12-12.
              uniprot      (G2.13c) an unresolved row has a reviewed, paper-backed match to a cited UniProt disease
                           note (iei_uniprot_matches.tsv). For a conflict this must be the gene's sole OMIM disease.
                           Keep the disease link, but withhold HPO and Orphanet symptoms when HPO's inheritance
                           conflicts with IUIS's: those annotations have not been checked for that IUIS row.
                           Such a row takes only symptoms a checked paper states of its own subtype (G2.13e,
                           iei_symptom_papers.tsv under `OMIM:nnn.AD` or `.AR`), in a Lean list of their own.
            The `orphanet` column of iei_stated.tsv records the Orphanet disorders of every row (for a row matched
            to OMIM, the gene's disorders that map exactly or narrower to its OMIM diseases), for symptoms (G2.9d).
  symptom   HPO annotations (phenotype.hpoa) of that disease: phenotype terms under Abnormality of the immune system
            (HP:0002715) or, since G2.9d, Abnormality of multiple cell lineages in the bone marrow (HP:0012145: bone
            marrow failure, which IUIS lists as Table 9 and which takes the white cell lineages with it), manual evidence (PCS, TAS) with a PMID reference, NOT annotations left out. Stated as
            `disease has phenotype (RO:0002200) term`, one evidence item per paper, kind and ECO id from the C4 table
            (PCS is ECO:0006017, TAS ECO:0000304, as HPO maps them). PMID years pinned in iei_pmid_years.tsv.
            A row with none takes Orphanet's own HPO annotations (product 4) of its Orphanet disorders instead (task
            G2.9d): immune terms as above, frequency not "Excluded (0%)". HPO's copy of these cites only Orphanet, but
            product 4 lists the papers each disorder's annotation set was curated from (`Source`, PMIDs only; book
            ids such as NBK1430 and PMIDs PubMed does not know are left out). The list is per disorder, not per term,
            so every paper is attached to every term (ECO:0000304, as G2.12 attaches a CL definition's papers).
            A row with neither takes the immune HPO terms a GeneReviews chapter states of its OMIM disease (task G2.9j):
            NCBI maps the disease to the chapter, a model checked each term HPO annotates without a paper (or the IUIS
            row gives) against the chapter's clinical sections, with a quote found word for word, and a stronger
            model rechecked it (scripts/immunology/genereviews.py, pinned in iei_genereviews.tsv). The chapter's PubMed
            id is the paper (ECO:0000304) and its last update the year; the quote is in the evidence note.
            A row with none of these takes one immune HPO term of its OMIM disease from a paper (task G2.9f): the
            G3.5 search and checker (scripts/evidence/link_evidence.py) read the papers HPO and UniProt cite for the
            disease, then Europe PMC; Haiku proposed and marked the quotes and Opus rechecked each one it passed
            (scripts/immunology/symptom_papers.py, pinned in iei_symptom_papers.tsv). The paper is the evidence:
            clinical study evidence (ECO:0000180) for a study of patients; ECO:0000304 (an author statement) for a
            review, or a cell or animal paper stating the patients' feature as background; the quote is in the note.
            A row no database gives a disease takes the IUIS row's own disease (task G2.9h; match `case_report`), a
            local id named by IUIS's disease and inheritance (`iuis_disease`), once a case report of it states an
            immune symptom: the same search and two checkers, seeded with the case reports, pinned in the same file.
  step      the gene's human experimental GO immune annotations, already in Lean from task G2.3: each row reuses the
            statements of `BioLean.Immune.GO.gene_UniProtKB_...` for the gene's protein(s) (HGNC UniProt ids); since
            task G2.19b those statements also carry the gene's immune lines of other codes that cite a paper (TAS, NAS).
            Nothing is redefined. A gene with no experimental immune GO annotation takes its other experimental GO
            process annotations instead (task G2.9b), read from the same GAF with G2.3's filter except the immune
            branch, and stated the same way (`import_go.contexts`, `import_go.statement_line`) as
            `BioLean.Immune.GO.other_UniProtKB_...` in IEISteps*.lean. Their terms and any evidence maker or statement
            maker G2.3 did not need go in IEIStepTerms.lean, in the GO namespace, so each term is one constant.
            Lines whose reference is not one PMID (GO_REF only) are left out. An RNA gene (task G2.13b) is its human
            RNAcentral id (HGNC); its lines come from the same GAF and from GO's RNAcentral file (UniProt-GOA
            goa_human_rna, which has TERC's), stated as G2.3 states a miRNA, a chemical.
            A gene with neither takes UniProt's Function note (task G2.13; UniProtKB reviewed entries, release in
            iei_uniprot.tsv): each text block that cites a PubMed paper with experimental evidence (ECO:0000269) is
            `protein enables (RO:0002327) function`, the function a local entity labelled with the note's text, one
            evidence item per such paper; a block citing none is left out.
            A protein with none of these takes the human reactions Reactome lists it in (task G2.13b; release 98,
            UniProt2ReactomeReactions.txt): Reactome's own curation (TAS) only, not a reaction inferred from another
            species (IEA), and only a reaction citing a paper (ReactionPMIDS.txt). Each is `protein participates in
            (RO:0000056) reaction`, one evidence item (ECO:0000304) per paper, in IEIReactome.lean. A gene with none
            of these has no step.
            UniProt's "Involvement in disease" notes of every row's proteins are recorded in iei_uniprot.tsv too (with
            their ECO:0000269 papers), and iei_stated.tsv counts those naming the row's OMIM disease (for G2.9h).
  cause     `gene is causal germline mutation in (RO:0004013) disease`, cited to the IUIS paper, its note naming
            the match above. A UniProt match also cites the paper that supports the reviewed mapping.

A row is stated with a paper when it has a step and a symptom, each with a PMID; that count is the G2 share.

Usage: uv run python scripts/immunology/import_iei.py [--check]
  --check   regenerate in memory and fail if the committed files differ; offline, it stops if a download is not cached
            or a UniProt note is not pinned in iei_uniprot.tsv.
"""
import argparse, collections, csv, functools, gzip, io, json, pathlib, re, sys, types, urllib.parse, urllib.request
import xml.etree.ElementTree as ET

ROOT = pathlib.Path(__file__).parents[2]
sys.path.insert(0, str(pathlib.Path(__file__).parent))
sys.path.insert(0, str(ROOT))
import build_lists as bl  # noqa: E402
import import_go  # noqa: E402
from biolean.evidence import lookup  # noqa: E402

DATA = ROOT / 'data' / 'immunology'
YEARS = DATA / 'iei_pmid_years.tsv'
PICKS = DATA / 'iei_model_picks.tsv'  # G2.9c fallback, written by pick_iei.py
PICK_REFERENCE = DATA / 'iei_pick_reference.tsv'  # its rule 5 check sample
OUT_TSV = DATA / 'iei_stated.tsv'
UNIPROT = DATA / 'iei_uniprot.tsv'  # G2.13: UniProt Function and disease notes, pinned as fetched
UNIPROT_MATCHES = DATA / 'iei_uniprot_matches.tsv'  # G2.13c: IUIS row correspondences checked against papers
GENEREVIEWS = DATA / 'iei_genereviews.tsv'  # G2.9j: GeneReviews checks, written by genereviews.py
PAPER_STEPS = DATA / 'iei_paper_steps.tsv'  # G2.13d: steps from papers, quotes Opus confirmed, written by paper_steps.py
SYMPTOM_PAPERS = DATA / 'iei_symptom_papers.tsv'  # G2.9f: checked quotes, written by symptom_papers.py
UNIPROT_REST = 'https://rest.uniprot.org/uniprotkb/stream'
UNIPROT_RELEASE = '2026_04'  # the release iei_uniprot.tsv was fetched from; a fetch from another one stops
UNIPROT_ECO = 'ECO:0000269'  # experimental evidence used in manual assertion: the only UniProt citation counted
OUT_LEAN = ROOT / 'BioLean' / 'Lib' / 'Immune'
PARTS = 2  # symptom modules
STEP_PART = 800  # statements per step module, about the size of one GO statement module
HPO_RELEASE = 'v2026-12-09'  # the release data/diseases/ uses
HPO_BASE = f'https://github.com/obophenotype/human-phenotype-ontology/releases/download/{HPO_RELEASE}/'
ORPHA_BASE = 'https://www.orphadata.com/data/xml/'
PINS = {
    'hpoa': (HPO_BASE + 'phenotype.hpoa', 'ea804e729c3560e095bfe88b475911006c4abc9150bd64eedb7a0cb0d84e9f74'),
    'g2d': (HPO_BASE + 'genes_to_disease.txt', '21aab8cb142944b7e1df61c08d4351c7ca5cdd9445f970a8a6c267a33100c12f'),
    'hp': (HPO_BASE + 'hp-base.obo', '30cd8b254d3bd7a957b13de732de96f15c0b9278470e7bf330b60b456f98b2ea'),
    # Orphadata, release of 2026-06-23 (JDBOR date in each file); products 1 (OMIM mappings), 6 (genes),
    # 9 (inheritance), 3 (classification 195, rare immunological diseases) and 4 (phenotypes)
    'orpha_xref': (ORPHA_BASE + 'en_product1.xml', 'df8d562a0c6011af36a74eb4000ce81ca7d723e8031010819fb71727c0962bbb'),
    'orpha_genes': (ORPHA_BASE + 'en_product6.xml', 'f1c039f78683beea7ca5b34d1c01c4ec98f80e8ca488eee69770074db1020e39'),
    'orpha_inherit': (ORPHA_BASE + 'en_product9_ages.xml',
                      '38fef7e9e398addb147e57df7bb523e5ef072e03c0208ae81b37a2fd200af1ab'),
    'orpha_immune': (ORPHA_BASE + 'en_product3_195.xml', 'c3d1a40af2ddd9943f19e7c5dc00389c8f1eb3932805f8729e2f05210ed23c24'),
    # product 4, phenotypes (HPO terms, frequency, and the disorder's source papers), for symptoms (G2.9d)
    'orpha_pheno': (ORPHA_BASE + 'en_product4.xml', '4f44e8a61201399911aa1ba44a293c0ccaa5ce11272c47d40862255cb72f6b32'),
    # MONDO, for its gene links (G2.9g)
    'mondo': ('https://github.com/monarch-initiative/mondo/releases/download/v2026-12-01/mondo.obo',
              '925a531c463303ea2c00e00ba9c9b36a9651ffcea288134f0bc5c40ee50d65b9'),
    'hgnc': ('https://storage.googleapis.com/public-download-files/hgnc/archive/archive/monthly/tsv/'
             'hgnc_complete_set_2026-12-01.tsv', '93072525b78fe9af096a1ce20faf94aaa2f82344ee45bf690bd7111cf8937d6f'),
    # the G2.3 sources (data/immunology/manifest.json; UBERON as import_go.py pins it), for the other GO steps
    'go': (bl.URL['go'], 'b08d45b268b8c24ccb2513dbbbc7d4df9f6521c099b413f79eb31e06e0fa3bcc'),
    'gaf': (bl.URL['gaf'], 'a0afba19dfb1f8fa996bc1bdcd61fd0c9bd4cf0d2bf2509d09ac86993c0e70a2'),
    'cl': (bl.URL['cl'], '983f2beffbca7c4a9e8b0f385752010aeec8f020dd6447656d7bd216de211aef'),
    'uberon': (import_go.UBERON_URL, import_go.UBERON_SHA256),
    # GO's human RNA annotations (RNAcentral; UniProt-GOA file 249, 2026-11-30): the RNA genes' steps (G2.13b). The GO
    # release's GAF has RMRP's lines but not TERC's
    'rna_gaf': ('http://ftp.ebi.ac.uk/pub/databases/GO/goa/old/HUMAN/goa_human_rna.gaf.249.gz',
                '1aed89593b12a2659825bf9c2039bdc52bd72e3bc2d894dbcdaf26122db72d7e'),
    # Reactome's proteins per reaction and papers per reaction, the release G2's reactions list uses (G2.13b)
    'reactome_up': (f'https://download.reactome.org/{bl.REACTOME_RELEASE}/UniProt2ReactomeReactions.txt',
                    'e9451ba2c3d61158d4c2382db971ecc5d7460cece52ece6275c1e540ffe805f0'),
    'reactome_pmids': (bl.URL['reactome_pmids'], '3b2169fc94cbe51b3eea84e28c11c37512ebd834c7bca97f18719f0027a5abf8'),
}
IUIS_PMID, IUIS_YEAR, IUIS_ECO = 41608114, 2025, 'ECO:0000304'  # Poli et al. 2025, J Hum Immun
IUIS_CELL_COLUMNS = {
    't_cell_count': 'CL:0000084',
    'b_cell_count': 'CL:0000236',
    'neutrophil_count': 'CL:0000775',
    **dict.fromkeys(bl.IEI_NK_COLUMNS, 'CL:0000623'),
}
IMMUNE_ROOT = 'HP:0002715'  # Abnormality of the immune system
# symptoms only (G2.9d): a failure of several bone marrow lineages (pancytopenia, aplastic anemia, bone marrow
# hypocellularity) takes the white cell lineages with it, which is why IUIS lists bone marrow failure (Table 9); HPO files
# it under blood alone. Disease matching keeps IMMUNE_ROOT.
MARROW_ROOT = 'HP:0012145'  # Abnormality of multiple cell lineages in the bone marrow
HPO_ECO = {'PCS': 'ECO:0006017', 'TAS': 'ECO:0000304'}  # HPO's evidence codes, as HPO maps them to ECO
ORPHA_ECO = 'ECO:0000304'  # Orphanet's annotation set, curated from the disorder's listed papers (G2.9d)
ORPHA_RELEASE = '2026-06-23'
GR_ECO = 'ECO:0000304'  # a GeneReviews chapter's statement, checked against its text (G2.9j)
# G2.9f: a paper on patients (the checker's study type `human`); any other (a review, or a cell or animal paper stating
# the patients' feature as background) is an author statement
SYMPTOM_PAPER_ECO = {'EP': 'ECO:0000180', 'EPR': 'ECO:0000304'}
HPO_INHERITANCE = {'HP:0000006': 'AD', 'HP:0000007': 'AR', 'HP:0001419': 'XL', 'HP:0001423': 'XL',
                   'HP:0001417': 'XL'}
MATCHES = ('omim', 'gene', 'name', 'immune', 'inheritance', 'modes', 'subtable', 'orphanet', 'model', 'susceptibility',
           'mondo', 'uniprot', 'case_report', 'ambiguous', 'conflict', 'none')
ORPHA_INHERITANCE = {'Autosomal dominant': 'AD', 'Autosomal recessive': 'AR', 'X-linked recessive': 'XL',
                     'X-linked dominant': 'XL'}
# words that do not tell one disease of a gene from another
STOP = {'deficiency', 'syndrome', 'type', 'with', 'due', 'and', 'the', 'defect', 'disease', 'immunodeficiency',
        'mutation', 'autosomal', 'dominant', 'recessive', 'without', 'susceptibility'}

lean_name, lean_str = import_go.lean_name, import_go.lean_str


CASE_DISEASE = 'BIOLEAN:iei.'  # G2.9h: an IUIS row's own disease, for a row no database gives one


def iuis_disease(row):
    """G2.9h: the local id and label of an IUIS row's own disease, from its name and inheritance (two rows of UNC93B1
    share a name)."""
    slug = lambda s: re.sub(r'[^A-Za-z0-9]+', '_', s).strip('_')
    inh = row['inheritance'] or 'unknown'
    return f'{CASE_DISEASE}{slug(row["disease"])}.{slug(inh)}', f'{row["disease"]} ({inh}; IUIS 2024)'


def is_rna(product): return product.startswith('RNAcentral:')


def inheritance_modes(row):
    return set(re.findall(r'XL|AD|AR', row['inheritance']))


def gaf_type(product):
    """The `import_go.SUBJECT` row a gene product is stated with: an RNA as G2.3 states a miRNA, a chemical (BioLean
    has no RNA kind)."""
    return 'miRNA' if is_rna(product) else 'protein'


def tsv(path):
    with open(path, newline='', encoding='utf-8') as f:
        return list(csv.DictReader((line for line in f if not line.startswith('#')), delimiter='\t'))


def immune_terms(hp_path):
    """HPO terms under Abnormality of the immune system by is_a, those a symptom may be (with MARROW_ROOT's), their
    labels, {alt id: primary id}, and `below(t)`: t and the terms under it."""
    kids, labels, alt = collections.defaultdict(set), {}, {}
    for t in bl.obo.terms(hp_path):
        labels[t['id']] = t['name']
        alt.update((a, t['id']) for a in t['alt_id'])
        for p in t.get('is_a', []): kids[p.split()[0]].add(t['id'])
    immune = bl.closure(IMMUNE_ROOT, kids)
    return immune, immune | bl.closure(MARROW_ROOT, kids), labels, alt, functools.cache(lambda t: bl.closure(t, kids))


def read_hpo(hpoa_path, immune, symptom_terms):
    """Disease names, inheritances, and immune symptoms {disease: {term: {(pmid, code)}}} (`symptom_terms`) from
    phenotype.hpoa; the OMIM and the Orphanet diseases with an immune phenotype (`immune`) by any evidence; every OMIM
    disease's phenotypes by any evidence."""
    names, inherit, symptoms, immune_any = {}, collections.defaultdict(set), collections.defaultdict(dict), set()
    phenotypes = collections.defaultdict(set)
    orpha_immune = set()
    skipped = collections.defaultdict(collections.Counter)  # per disease: immune annotations left out, by reason
    for r in tsv(hpoa_path):
        d = r['database_id']
        if d.startswith('ORPHA:') and r['aspect'] == 'P' and r['hpo_id'] in immune and r['qualifier'] != 'NOT':
            orpha_immune.add(d)
        if not d.startswith('OMIM:'): continue
        names[d] = r['disease_name']
        if r['aspect'] == 'I' and r['hpo_id'] in HPO_INHERITANCE: inherit[d].add(HPO_INHERITANCE[r['hpo_id']])
        if r['aspect'] == 'P' and r['qualifier'] != 'NOT': phenotypes[d].add(r['hpo_id'])
        if r['aspect'] != 'P' or r['hpo_id'] not in symptom_terms: continue
        if r['qualifier'] != 'NOT' and r['hpo_id'] in immune: immune_any.add(d)  # an immune disease, by any evidence
        # a reference may list several sources, "OMIM:1;PMID:2;PMID:3": keep the papers
        pmids = [int(ref[5:]) for ref in r['reference'].split(';') if ref.startswith('PMID:')]
        if r['qualifier'] == 'NOT': skipped[d]['NOT'] += 1
        elif r['evidence'] not in HPO_ECO: skipped[d][f'evidence {r["evidence"]}'] += 1
        elif not pmids: skipped[d][f'reference {r["reference"].split(":")[0]}'] += 1
        else:
            for pmid in pmids: symptoms[d].setdefault(r['hpo_id'], set()).add((pmid, r['evidence']))
    return names, inherit, symptoms, skipped, immune_any, orpha_immune, phenotypes


def read_orphanet(paths, hpo_immune, immune, hp_alt):
    """Orphadata: {symbol: [ORPHA ids the gene has a disease-causing germline mutation in]}, names, OMIM mappings
    {ORPHA: {OMIM: relation}}, inheritances, the immune disorders (classification 195 or an immune HPO phenotype),
    those in classification 195, and each disorder's immune phenotypes with its source papers (product 4)."""
    root = lambda k: ET.parse(paths[k]).getroot()
    genes = collections.defaultdict(list)
    for d in root('orpha_genes').iter('Disorder'):
        for a in d.iter('DisorderGeneAssociation'):
            if a.findtext('DisorderGeneAssociationType/Name').startswith('Disease-causing germline mutation'):
                genes[a.findtext('Gene/Symbol')].append(f'ORPHA:{d.findtext("OrphaCode")}')
    names, omim = {}, collections.defaultdict(dict)
    for d in root('orpha_xref').iter('Disorder'):
        if d.findtext('OrphaCode') is None: continue
        o = f'ORPHA:{d.findtext("OrphaCode")}'
        names[o] = d.findtext('Name')
        for x in d.iterfind('ExternalReferenceList/ExternalReference'):
            if x.findtext('Source') == 'OMIM':  # relation E, NTBT or BTNT (the first word of its name)
                omim[o][f'OMIM:{x.findtext("Reference")}'] = x.findtext('DisorderMappingRelation/Name').split()[0]
    inherit = {f'ORPHA:{d.findtext("OrphaCode")}': {ORPHA_INHERITANCE[n] for t in d.iter('TypeOfInheritance')
                                                   if (n := t.findtext('Name')) in ORPHA_INHERITANCE}
               for d in root('orpha_inherit').iter('Disorder')}
    classified = {f'ORPHA:{d.findtext("OrphaCode")}' for d in root('orpha_immune').iter('Disorder')}
    pheno = {}  # {ORPHA: ([immune HPO terms], [source PMIDs])}
    for s in root('orpha_pheno').iter('HPODisorderSetStatus'):
        d = s.find('Disorder')
        terms = sorted({t for a in d.iter('HPODisorderAssociation')
                        if not a.findtext('HPOFrequency/Name', '').startswith('Excluded')
                        and (t := hp_alt.get(a.findtext('HPO/HPOId'), a.findtext('HPO/HPOId'))) in immune})
        pmids = sorted({int(m[1]) for x in (s.findtext('Source') or '').split('_')
                        if (m := re.fullmatch(r'\s*(\d+)\s*\[PMID[\])]\s*', x))})
        if terms and pmids: pheno[f'ORPHA:{d.findtext("OrphaCode")}'] = (terms, pmids)
    return dict(genes=genes, names=names, omim=omim, inherit=inherit, immune=classified | hpo_immune,
                classified=classified, pheno=pheno)


def orphanet_match(row, symbol, orpha):
    """The Orphanet disorders a row is matched to (see the module docstring), before the same-gene check."""
    modes = inheritance_modes(row)
    fits = sorted({o for o in orpha['genes'].get(symbol, ()) if o in orpha['immune']
                   and (not modes or not orpha['inherit'].get(o) or orpha['inherit'][o] & modes)})
    if len(fits) <= 1: return fits
    score = {o: len(words(orpha['names'][o]) & words(row['disease'])) for o in fits}
    best = max(score.values())
    if best and sum(n == best for n in score.values()) == 1: return [o for o in fits if score[o] == best]
    classified = [o for o in fits if o in orpha['classified']]
    if len(classified) == 1: return classified
    maps = {frozenset(orpha['omim'][o]) for o in fits}
    return fits if len(maps) == 1 and next(iter(maps)) else []


def hgnc_symbols(path):
    """IUIS symbol -> (approved symbol, NCBI Gene id, gene products: UniProt ids, or for an RNA gene its human RNAcentral
    id): approved symbols first, then a unique previous symbol, then a unique alias."""
    rows = [r for r in tsv(path) if r['status'] == 'Approved']
    approved = {r['symbol']: r for r in rows}
    by = {k: collections.defaultdict(list) for k in ('prev_symbol', 'alias_symbol')}
    for r in rows:
        for k in by:
            for s in filter(None, r[k].split('|')): by[k][s].append(r)
    def resolve(sym):
        r = approved.get(sym) or next((v[0] for k in by if len(v := by[k].get(sym, [])) == 1), None)
        return r and (r['symbol'], r['entrez_id'] and f'NCBIGene:{r["entrez_id"]}',
                      [f'UniProtKB:{u}' for u in r['uniprot_ids'].split('|') if u]
                      + [f'RNAcentral:{u}_9606' for u in r['rna_central_id'].split('|') if u])
    return resolve


def other_steps(gaf_paths, go_terms, alt, wanted):
    """The experimental GO process annotations of the gene products `wanted` (proteins, and since G2.13b RNAs), any
    branch: {(gene, qualifier, GO id, context): {(pmid, code)}}, their GAF symbols, extension parts dropped, and lines
    left out (reference not one PMID). G2.3's filter (import_go.read) without the immune branch. A line in more than
    one GAF counts once."""
    stmts, symbols, dropped, no_pmid, seen = collections.defaultdict(set), {}, collections.Counter(), 0, set()
    for line in (x for p in gaf_paths for x in gzip.open(p, 'rt', encoding='utf-8')):
        if line.startswith('!'): continue
        c = line.rstrip('\n').split('\t')
        gene, qual, go, ref, code = f'{c[0]}:{c[1]}', c[3], alt.get(c[4], c[4]), c[5], c[6]
        if gene not in wanted or c[8] != 'P' or code not in bl.EXPERIMENTAL or 'NOT' in qual.split('|'): continue
        if (c[0], c[11]) != ('UniProtKB', 'protein') and c[0] != 'RNAcentral': continue
        if c[12].split('|')[0] != 'taxon:9606': continue
        ext = c[15] if len(c) > 15 else ''
        if (gene, qual, go, ref, code, ext) in seen: continue
        seen.add((gene, qual, go, ref, code, ext))
        if go_terms.get(go, {}).get('namespace') != 'biological_process': sys.exit(f'{go}: not a live GO process')
        if qual not in import_go.QUALS: sys.exit(f'unknown GAF qualifier {qual!r}')
        pmids = [r for r in ref.split('|') if r.startswith('PMID:')]
        if len(pmids) != 1:
            no_pmid += 1
            continue
        symbols.setdefault(gene, c[2])
        for ctx in import_go.contexts(ext, go_terms, dropped):
            stmts[(gene, qual, go, ctx)].add((int(pmids[0][5:]), code))
    return stmts, symbols, dropped, no_pmid


def words(name): return set(re.findall(r'[a-z0-9]+', name.lower())) - STOP


def fitting(cands, modes, inherit):
    """The OMIM diseases whose inheritance does not contradict the IUIS row's."""
    return [d for d in cands if not inherit[d] or not modes or inherit[d] & modes]


def match(row, symbol, gene_diseases, disease_genes, names, inherit, immune_any, phenotypes, below):
    """(match kind, OMIM diseases) for one IUIS row; the kinds are in the module docstring. `phenotypes` are each
    disease's HPO phenotypes (any evidence), `below(t)` the HPO terms under t."""
    cands = sorted(gene_diseases.get(symbol, ()))
    om = {f'OMIM:{o}' for o in row['omim'].split('|') if o}
    # an IUIS OMIM id counts if it is a disease of this gene, or a disease OMIM links to no gene (a deletion)
    direct = sorted(d for d in om if d in cands or (d in names and not disease_genes.get(d)))
    if direct: return 'omim', direct
    if not cands: return 'none', []
    modes = inheritance_modes(row)
    fits = fitting(cands, modes, inherit)
    if len(cands) == 1: return ('gene', fits) if fits else ('conflict', [])
    # several: the one sharing most words with the IUIS name, else the one HPO gives an immune phenotype
    score = {d: len(words(names[d]) & words(row['disease'])) for d in fits}
    best = max(score.values(), default=0)
    hit = [d for d, n in score.items() if n == best]
    if best and len(hit) == 1: return 'name', hit
    pool = [d for d in fits if d in immune_any]  # an inborn error of immunity has an immune phenotype
    if len(pool) == 1: return 'immune', pool
    strict = [d for d in pool if inherit[d] & modes]
    if len(strict) == 1: return 'inheritance', strict
    # a merged IUIS row (AD|AR): one candidate of each inheritance alone, one disease per inheritance
    per = {m: [d for d in fits if inherit[d] == {m}] for m in modes}
    if len(modes) > 1 and all(len(v) == 1 for v in per.values()): return 'modes', sorted(v[0] for v in per.values())
    # G2.9g: the candidate with the IUIS subtable's own HPO term, else `modes` among the best name matches
    own = {t for t in row['hpo'].split('|') if t and t != IMMUNE_ROOT}
    sub = [d for d in fits if own and any(phenotypes.get(d, set()) & below(t) for t in own)]
    if len(sub) == 1: return 'subtable', sub
    per = {m: [d for d in hit if inherit[d] == {m}] for m in modes}
    if best and len(modes) > 1 and all(len(v) == 1 for v in per.values()):
        return 'modes', sorted(v[0] for v in per.values())
    return 'ambiguous', []


def uniprot_notes(function_accs, disease_accs, check):
    """UniProt's notes, pinned in iei_uniprot.tsv: {(accession, 'function' | 'disease'): [(MIM id, text, [PMIDs])]},
    each PMID cited with ECO:0000269; an accession with no such note has an empty list. Accessions not yet pinned for a
    kind are fetched from the UniProt REST API (reviewed entries) and the file rewritten; with `check`, it stops instead."""
    have = collections.defaultdict(list)
    if UNIPROT.exists():
        for r in tsv(UNIPROT):
            notes = have[(r['accession'], r['note'])]
            if r['text']: notes.append((r['mim'], r['text'], [int(p) for p in r['pmids'].split('|') if p]))
    want = {(a, 'function') for a in function_accs} | {(a, 'disease') for a in disease_accs}
    missing = sorted({a for a, k in want - have.keys()})
    if missing and check: sys.exit(f'{len(missing)} UniProt entries not pinned in {UNIPROT.name}; run without --check')
    symbols = {}
    cited = lambda evs: sorted({int(x['id']) for x in evs or () if x.get('evidenceCode') == UNIPROT_ECO
                                and x.get('source') == 'PubMed'})
    clean = lambda t: ' '.join(t.split())
    for i in range(0, len(missing), 100):
        query = ' OR '.join(f'accession:{a}' for a in missing[i:i + 100])
        url = UNIPROT_REST + '?' + urllib.parse.urlencode(
            {'query': f'({query}) AND reviewed:true', 'format': 'json',
             'fields': 'accession,gene_primary,cc_function,cc_disease'})
        req = urllib.request.Request(url, headers={'User-Agent': 'biolean-iei-import'})
        with urllib.request.urlopen(req, timeout=300) as f:
            if f.headers.get('X-UniProt-Release') != UNIPROT_RELEASE:
                sys.exit(f'UniProt serves release {f.headers.get("X-UniProt-Release")}, not {UNIPROT_RELEASE}: '
                         'bump UNIPROT_RELEASE and delete iei_uniprot.tsv to refetch every note')
            entries = json.load(f)['results']
        for e in entries:
            a = e['primaryAccession']
            symbols[a] = next((g['geneName']['value'] for g in e.get('genes', []) if 'geneName' in g), '')
            for c in e.get('comments', []):
                if c['commentType'] == 'FUNCTION' and a in function_accs:  # only where one may be a step
                    have[(a, 'function')] += [('', clean(t['value']), cited(t.get('evidences'))) for t in c['texts']]
                elif c['commentType'] == 'DISEASE' and 'disease' in c:
                    d = c['disease']
                    mim = d.get('diseaseCrossReference', {})
                    have[(a, 'disease')].append((mim['id'] if mim.get('database') == 'MIM' else '',
                                                 clean(d['diseaseId']), cited(d.get('evidences'))))
        for a in missing[i:i + 100]:  # pinned as fetched, with no note if UniProt gives none (or no reviewed entry)
            if a in function_accs: have.setdefault((a, 'function'), [])
            have.setdefault((a, 'disease'), [])
    if missing:
        old = {r['accession']: r['symbol'] for r in tsv(UNIPROT)} if UNIPROT.exists() else {}
        with open(UNIPROT, 'w', newline='', encoding='utf-8') as f:
            f.write(f'# UniProtKB release {UNIPROT_RELEASE} (rest.uniprot.org, reviewed entries): Function and Involvement '
                    'in disease notes of the inborn-error proteins, PMIDs cited with ECO:0000269 only. A row with no '
                    'text: the entry has no such note. Written by scripts/immunology/import_iei.py (task G2.13).\n')
            w = csv.writer(f, delimiter='\t', lineterminator='\n')
            w.writerow(['accession', 'symbol', 'note', 'mim', 'pmids', 'text'])
            for (a, k) in sorted(have):
                sym = symbols.get(a) or old.get(a, '')
                for mim, text, pmids in have[(a, k)] or [('', '', [])]:
                    w.writerow([a, sym, k, mim, '|'.join(map(str, pmids)), text])
    return have


def apply_uniprot_matches(rows, by_gene, src, check):
    """Apply reviewed IUIS correspondences to cited UniProt disease notes after the other matchers. The notes of the
    reviewed rows' proteins are fetched first if not pinned, so deleting iei_uniprot.tsv to refetch still works."""
    reviewed = {r['id']: r for r in tsv(UNIPROT_MATCHES)}
    accs = {u.removeprefix('UniProtKB:') for _, r in rows if r['id'] in reviewed for u in r['products'] if not is_rna(u)}
    cited = collections.defaultdict(set)
    for (a, kind), notes in uniprot_notes(set(), accs, check).items():
        if kind == 'disease':
            cited['UniProtKB:' + a] |= {'OMIM:' + mim for mim, _, pmids in notes if mim and pmids}
    for _, row in rows:
        if row['match'] not in ('conflict', 'ambiguous') or row['id'] not in reviewed: continue
        pick = reviewed[row['id']]
        disease = pick['disease']
        candidates = src.gene_diseases[row['symbol']]
        modes = inheritance_modes(row)
        conflict = row['match'] == 'conflict'
        if (disease not in candidates or (conflict and candidates != {disease})
                or not (inheritance_modes(pick) & modes)
                or not any(disease in cited.get(product, ()) for product in row['products'])):
            sys.exit(f'{row["id"]}: reviewed UniProt match no longer agrees with its OMIM candidates, inheritance or notes')
        for sibling in by_gene[row['symbol']]:
            if disease in sibling['diseases'] and (not conflict or not inheritance_modes(sibling)
                                                    or modes & inheritance_modes(sibling)):
                sys.exit(f'{row["id"]}: reviewed UniProt disease already matched another row of the same gene')
        row['match'], row['diseases'] = 'uniprot', [disease]
        row['review_pmid'] = int(pick['pmid'])
        row['inheritance_conflict'] = conflict
        if conflict: row['subtype'] = pick['inheritance']  # its symptoms are the subtype's own (G2.13e)
        orpha = src.orpha
        row['orphanet'] = [] if conflict else sorted(o for o in orpha['genes'].get(row['symbol'], ())
                                                     if orpha['omim'][o].get(disease) in ('E', 'NTBT'))


UNIPROT_HEADER = '''/-! # Inborn errors of immunity: steps from UniProt's Function notes

Generated by `scripts/immunology/import_iei.py` from UniProtKB release {release} (`data/immunology/iei_uniprot.tsv`).
Do not edit.

{doc} -/
'''


def emit_uniprot_steps(by_acc, proteins, years_):
    """The UniProt Function steps (G2.13), in the GO namespace: `protein enables function`, the function a local
    entity labelled with the note's text block."""
    out = io.StringIO()
    out.write('import BioLean.Lib.Immune.IEIStepTerms\n\n')
    n = sum(len(v) for v in by_acc.values())
    e = lookup(UNIPROT_ECO)
    out.write(UNIPROT_HEADER.format(release=UNIPROT_RELEASE, doc=(
        f'{len(by_acc)} proteins of inborn-error genes with no experimental GO process annotation, and their {n} '
        'Function note text blocks that cite a paper with experimental evidence (task G2.13). Each is `protein enables '
        '(RO:0002327) function`, the function a local entity (`UniProtKB:<accession>#function<n>`) labelled with the '
        'text block as UniProt gives it, one evidence item per cited paper.')))
    out.write('\nnamespace BioLean.Immune.GO\nopen BioLean\n\n')
    out.write(f'def uniprotRelease : String := "UniProtKB {UNIPROT_RELEASE}"\n\n')
    out.write(f'/-- A paper UniProt cites for a Function note, {e.eco_label} ({e.eco_id}). -/\n'
              'def UP (pmid year : Nat) : Evidence :=\n'
              f'  {{ pmid, year, kind := {e.lean_kind}, eco := some {lean_str(e.eco_id)}, '
              'note := s!"UniProt Function note, {uniprotRelease}" }\n\n')
    out.write('/-- `protein` enables (RO:0002327) `function`. -/\n'
              'def enablesUP (a : E .protein) (b : E .function) := stmt (.rel ⟨.ro, 2327, false⟩ a b)\n\n')
    for a, sym in sorted(proteins.items()):
        out.write(f'def {lean_name("UniProtKB:" + a)} : Entity .protein := ⟨{lean_str("UniProtKB:" + a)}, {lean_str(sym)}⟩\n')
    out.write('\n')
    for a in sorted(by_acc):
        for i, (text, _) in enumerate(by_acc[a], 1):
            out.write(f'def {lean_name("UniProtKB:" + a)}_function{i} : Entity .function := '
                      f'⟨{lean_str(f"UniProtKB:{a}#function{i}")}, {lean_str(text)}⟩\n')
    out.write('\n')
    for a in sorted(by_acc):
        u = lean_name('UniProtKB:' + a)
        lines = [f'enablesUP {u} {u}_function{i} [' + ', '.join(f'UP {p} {years_[p]}' for p in pmids) + ']'
                 for i, (_, pmids) in enumerate(by_acc[a], 1)]
        out.write(f'def uniprot_{u} : Gene := ⟨{lean_str("UniProtKB:" + a)}, [\n  ' + ',\n  '.join(lines) + ']⟩\n\n')
    out.write('end BioLean.Immune.GO\n')
    return out.getvalue()


def reactome_steps(paths, accs):
    """The human reactions Reactome lists the proteins `accs` in, by Reactome's own curation (TAS; IEA is a reaction
    inferred from another species) and citing a paper: {UniProtKB curie: [(reaction id, name, [PMIDs])]}."""
    pmids = collections.defaultdict(set)
    for line in open(paths['reactome_pmids'], encoding='utf-8'):
        rx, pmid = line.rstrip('\n').split('\t')[:2]
        if pmid.isdigit(): pmids[rx].add(int(pmid))  # '-' for a few reactions: no paper
    out = collections.defaultdict(set)
    for line in open(paths['reactome_up'], encoding='utf-8'):
        a, rx, _, name, code, species = line.rstrip('\n').split('\t')
        if a in accs and species == 'Homo sapiens' and code == 'TAS' and pmids[rx]:
            out[f'UniProtKB:{a}'].add((rx, ' '.join(name.split()), tuple(sorted(pmids[rx]))))
    return {u: sorted(v) for u, v in out.items()}


REACTOME_ECO = 'ECO:0000304'  # Reactome's TAS: the reaction's literature references, as `ReactomeProbe.ref` states them


def emit_reactome_steps(by_acc, proteins, years_):
    """The Reactome steps (G2.13b), in the GO namespace: `protein participates in reaction`, the reaction a local
    process entity named by its Reactome id."""
    out = io.StringIO()
    out.write('import BioLean.Lib.Immune.IEIUniProt\n\n')
    rxns = {(rx, name) for v in by_acc.values() for rx, name, _ in v}
    e = lookup(REACTOME_ECO)
    out.write(REACTOME_HEADER.format(release=bl.REACTOME_RELEASE, doc=(
        f'{len(by_acc)} proteins of inborn-error genes with no experimental GO process annotation and no cited UniProt '
        f'Function note, and the {len(rxns)} human reactions Reactome curates them in (evidence TAS, not inferred from '
        'another species) that cite a paper (task G2.13b). Each is `protein participates in (RO:0000056) reaction`, '
        'the reaction a process entity named by its Reactome id, as `ReactomeProbe.rxn` names it, one evidence item '
        'per paper Reactome cites for the reaction.')))
    out.write('\nnamespace BioLean.Immune.GO\nopen BioLean\n\n')
    out.write(f'/-- A paper Reactome cites for a reaction, {e.eco_label} ({e.eco_id}). -/\n'
              'def RX (pmid year : Nat) : Evidence :=\n'
              f'  {{ pmid, year, kind := {e.lean_kind}, eco := some {lean_str(e.eco_id)}, '
              f'note := "Reactome literature reference, release {bl.REACTOME_RELEASE}" }}\n\n')
    out.write('/-- `protein` participates in (RO:0000056) `reaction`. -/\n'
              'def participatesRX (a : E .protein) (b : E .process) := stmt (.rel ⟨.ro, 56, false⟩ a b)\n\n')
    for u, sym in sorted(proteins.items()):
        out.write(f'def {lean_name(u)} : Entity .protein := ⟨{lean_str(u)}, {lean_str(sym)}⟩\n')
    out.write('\n')
    for rx, name in sorted(rxns):
        out.write(f'def {lean_name("Reactome:" + rx)} : Entity .process := ⟨{lean_str("Reactome:" + rx)}, {lean_str(name)}⟩\n')
    out.write('\n')
    for u in sorted(by_acc):
        lines = [f'participatesRX {lean_name(u)} {lean_name("Reactome:" + rx)} ['
                 + ', '.join(f'RX {p} {years_[p]}' for p in pmids) + ']' for rx, _, pmids in by_acc[u]]
        out.write(f'def reactome_{lean_name(u)} : Gene := ⟨{lean_str(u)}, [\n  ' + ',\n  '.join(lines) + ']⟩\n\n')
    out.write('end BioLean.Immune.GO\n')
    return out.getvalue()


# G2.13d: a quote from the paper, found word for word and checked; by the checker's study type, experimental evidence,
# or for a review (or other) the author's statement with a traceable reference
PAPER_ECO = {'PS': 'ECO:0000006', 'PSR': 'ECO:0000304'}
paper_helper = lambda study: 'PSR' if study in ('review', 'other') else 'PS'


def paper_steps():
    """The accepted paper steps (G2.13d): {gene product: {GO process: {pmid: (year, study type, quote)}}}."""
    if not PAPER_STEPS.exists(): return {}
    out = collections.defaultdict(lambda: collections.defaultdict(dict))
    for r in tsv(PAPER_STEPS):
        out[r['product']][r['go']][int(r['pmid'])] = (int(r['year']), r['study_type'], r['quote'])
    return {u: dict(v) for u, v in out.items()}


def emit_paper_steps(by_prod, products, terms):
    """The paper steps (G2.13d), in the GO namespace: `product involved in process`, as GO states its own."""
    out = io.StringIO()
    out.write('import BioLean.Lib.Immune.IEIReactome\n\n')
    n = sum(len(v) for v in by_prod.values())
    out.write(PAPER_HEADER.format(doc=(
        f'{len(by_prod)} gene products of inborn-error genes with no step from GO, UniProt or Reactome, and {n} GO '
        'processes each takes part in, stated as GO states its own (`involved in`, RO:0002331), one evidence item per '
        'paper (task G2.13d). The paper is the case report UniProt or HPO cites for the disease, or one a Europe PMC '
        'search found (`scripts/evidence/link_evidence.py`); its quote is found in the paper word for word, Haiku '
        'marked it sound and Opus confirmed it (`data/immunology/iei_paper_steps.tsv`).')))
    out.write('\nnamespace BioLean.Immune.GO\nopen BioLean\n\n')
    for helper, eco in PAPER_ECO.items():
        e = lookup(eco)
        out.write(f'/-- A paper whose quote says the step, {e.eco_label} ({e.eco_id}); the study type is the checker\'s. -/\n'
                  f'def {helper} (pmid year : Nat) (study quote : String) : Evidence :=\n'
                  f'  {{ pmid, year, kind := {e.lean_kind}, eco := some {lean_str(e.eco_id)},\n'
                  '    note := s!"Checked quote (G2.13d), {study} study: {quote}" }\n\n')
    for c, (k, label) in sorted(products.items()):
        out.write(f'def {lean_name(c)} : Entity .{k} := ⟨{lean_str(c)}, {lean_str(label)}⟩\n')
    for c, label in sorted(terms.items()):
        out.write(f'def {lean_name(c)} : Entity .process := ⟨{lean_str(c)}, {lean_str(label)}⟩\n')
    out.write('\n')
    for u in sorted(by_prod):
        helper = 'involvedIn' + import_go.SUBJECT[gaf_type(u)][1]
        lines = [f'{helper} {lean_name(u)} {lean_name(go)} ['
                 + ', '.join(f'{paper_helper(st)} {p} {y} {lean_str(st)} {lean_str(q)}' for p, (y, st, q) in sorted(ev.items())) + ']'
                 for go, ev in sorted(by_prod[u].items())]
        out.write(f'def paper_{lean_name(u)} : Gene := ⟨{lean_str(u)}, [\n  ' + ',\n  '.join(lines) + ']⟩\n\n')
    out.write('end BioLean.Immune.GO\n')
    return out.getvalue()


PAPER_HEADER = '''/-! # Inborn errors of immunity: steps from papers

Generated by `scripts/immunology/import_iei.py` from `data/immunology/iei_paper_steps.tsv`. Do not edit.

{doc} -/
'''


REACTOME_HEADER = '''/-! # Inborn errors of immunity: steps from Reactome's reactions

Generated by `scripts/immunology/import_iei.py` from Reactome release {release} (`UniProt2ReactomeReactions.txt`,
`ReactionPMIDS.txt`). Do not edit.

{doc} -/
'''


HEADER = '''/-! # Inborn errors of immunity: {what}

Generated by `scripts/immunology/import_iei.py` from the IUIS 2024 table (`data/immunology/iei.tsv`), HPO
{hpo} (`phenotype.hpoa`, `genes_to_disease.txt`, `hp-base.obo`) and Orphadata of 2026-06-23. Do not edit.

{doc} -/
'''


def header(what, doc): return HEADER.format(what=what, hpo=HPO_RELEASE, doc=doc)


def emit_entities(ents):
    out = io.StringIO()
    out.write('import BioLean.Evidence\n\n')
    out.write(header('entities and helpers', f'''The {len(ents)} genes (NCBI Gene), OMIM diseases, Orphanet disorders and HPO terms the rows name, labelled as
HPO and Orphanet release them. Evidence makers for the IUIS paper, for HPO's PCS and TAS codes and for Orphanet's
annotation sources (task G2.9d; kind and ECO id from the C4 table,
`data/evidence/evidence_codes.tsv`), and one statement maker per relation, so `Rel.accepts` is decided once.'''))
    out.write('\nnamespace BioLean.Immune.IEI\nopen BioLean\n\n')
    out.write(f'def hpoRelease : String := "HPO {HPO_RELEASE}"\n\n')
    e = lookup(IUIS_ECO)
    out.write(f'/-- The IUIS 2024 classification (Poli et al. 2025), {e.eco_label} ({e.eco_id}). -/\n'
              f'def iuisEvidence (note : String) : Evidence :=\n  {{ pmid := {IUIS_PMID}, year := {IUIS_YEAR}, '
              f'kind := {e.lean_kind}, eco := some {lean_str(e.eco_id)}, note }}\n\n'
              '/-- Evidence for the cause, with the method used to match the row to its disease. -/\n'
              'def iuis (how : String) : Evidence :=\n'
              '  iuisEvidence s!"IUIS 2024 table; disease matched by {how}"\n\n')
    out.write('/-- Paper supporting a reviewed match between a UniProt disease and an IUIS row. -/\n'
              'def reviewedUniProt (pmid year : Nat) : Evidence :=\n'
              f'  {{ pmid, year, kind := {e.lean_kind}, eco := some {lean_str(e.eco_id)},\n'
              '    note := "Paper supporting the reviewed UniProt disease match" }\n\n')
    for code, eco in HPO_ECO.items():
        e = lookup(eco)
        out.write(f'/-- HPO {code}: {e.eco_label} ({e.eco_id}). -/\n'
                  f'def {code} (pmid year : Nat) : Evidence :=\n'
                  f'  {{ pmid, year, kind := {e.lean_kind}, eco := some {lean_str(e.eco_id)}, '
                  f'note := s!"HPO {code}, {{hpoRelease}}" }}\n\n')
    e = lookup(ORPHA_ECO)
    out.write(f'/-- Orphanet\'s HPO annotations (product 4, {ORPHA_RELEASE}), {e.eco_label} ({e.eco_id}): one of the papers\n'
              'the disorder\'s annotation set was curated from; Orphanet lists them per disorder, not per term. -/\n'
              'def ORPHA (pmid year : Nat) : Evidence :=\n'
              f'  {{ pmid, year, kind := {e.lean_kind}, eco := some {lean_str(e.eco_id)},\n'
              f'    note := "Orphanet product 4, {ORPHA_RELEASE}; a source of the disorder\'s annotations, not cited per term" }}\n\n')
    e = lookup(GR_ECO)
    out.write(f'/-- A GeneReviews chapter (task G2.9j), {e.eco_label} ({e.eco_id}): its clinical sections state the\n'
              'feature of the disease; the quote is found in the text word for word, and two models checked it. The year\n'
              'is the chapter\'s last update. -/\n'
              'def GR (pmid year : Nat) (chapter quote : String) : Evidence :=\n'
              f'  {{ pmid, year, kind := {e.lean_kind}, eco := some {lean_str(e.eco_id)},\n'
              '    note := s!"GeneReviews {chapter}, clinical sections: {quote}" }\n\n')
    for code, what in (('EP', 'a study of patients'), ('EPR', 'a review, or a cell or animal paper stating it as background')):
        e = lookup(SYMPTOM_PAPER_ECO[code])
        out.write(f'/-- A quote from {what} (task G2.9f), {e.eco_label} ({e.eco_id}): found by the G3.5 search, in the\n'
                  'paper word for word, marked sound by Haiku and again by Opus. -/\n'
                  f'def {code} (pmid year : Nat) (quote : String) : Evidence :=\n'
                  f'  {{ pmid, year, kind := {e.lean_kind}, eco := some {lean_str(e.eco_id)},\n'
                  '    note := s!"Checked quote (G2.9f): {quote}" }\n\n')
    out.write('''def stmt (c : Claim) (ev : List Evidence) : Statement :=
  { id := s!"IEI:{c}", text := toString c, claim := c, evidence := ev }

abbrev E := Entity
/-- `gene` is causal germline mutation in (RO:0004013) `disease`. -/
def causes (a : E .gene) (b : E .disease) := stmt (.rel ⟨.ro, 4013, false⟩ a b)
/-- `disease` has phenotype (RO:0002200) `term`. -/
def hasPhenotype (a : E .disease) (b : E .phenotype) := stmt (.rel ⟨.ro, 2200, false⟩ a b)

/-- An IUIS table entry linked to its CL cell type. The description preserves the language of the source field,
including qualifiers, subsets and function notes. -/
structure CellCount where
  cell : E .cellType
  column : String
  description : String
  evidence : Evidence

def cellCount (cell : E .cellType) (column description : String) : CellCount :=
  ⟨cell, column, description, iuisEvidence s!"IUIS 2024 table; {column}"⟩

/-- One inborn error of immunity: the IUIS row, its gene, matched diseases, cause, broken steps,
immune symptoms and IUIS cell-count entries. -/
structure Row where
  id : String
  gene : Option (E .gene)
  diseases : List (E .disease)
  cause : List Statement
  steps : List Statement
  symptoms : List Statement
  cellCounts : List CellCount

def hasPaper (l : List Statement) : Bool := l.any (·.evidence.any (·.pmid != 0))

/-- The G2 bar for a row: a broken step and an immune symptom, each with a paper. -/
def Row.withPaper (r : Row) : Bool := hasPaper r.steps && hasPaper r.symptoms

''')
    for c in sorted(ents):
        k, label = ents[c]
        out.write(f'def {lean_name(c)} : E .{k} := ⟨{lean_str(c)}, {lean_str(label)}⟩\n')
    out.write('\nend BioLean.Immune.IEI\n')
    return out.getvalue()


def emit_symptoms(i, diseases, symptoms, years_, cited):
    out = io.StringIO()
    out.write('import BioLean.Lib.Immune.IEIEntities\n\n')
    n = sum(len(symptoms[d]) for d in diseases)
    out.write(header(f'symptoms, part {i}', f'{len(diseases)} diseases and their {n} immune symptoms: '
                     '`disease has phenotype term`, one evidence item per paper. An OMIM disease\'s are HPO\'s; an '
                     'Orphanet disorder\'s (task G2.9d) are Orphanet\'s own (Orphadata product 4), for rows HPO gives none; '
                     'for a row with neither, an OMIM disease\'s are those its GeneReviews chapter states (task G2.9j), '
                     'and for a row with none of these, one a paper states, quote checked by two models (task G2.9f).'))
    out.write('\nnamespace BioLean.Immune.IEI\nopen BioLean\n\n')
    for d in diseases:
        ev = lambda t, p, code: cited[d][t][p] if code in CITED else f'{code} {p} {years_[p]}'
        lines = [f'hasPhenotype {lean_name(subtype_disease(d))} {lean_name(t)} ['
                 + ', '.join(ev(t, p, code) for p, code in sorted(symptoms[d][t])) + ']'
                 for t in sorted(symptoms[d])]
        out.write(f'def symptoms_{lean_name(d)} : List Statement := [\n  ' + ',\n  '.join(lines) + ']\n\n')
    out.write('end BioLean.Immune.IEI\n')
    return out.getvalue()


STEP_HEADER = '''/-! # Inborn errors of immunity: {what}

Generated by `scripts/immunology/import_iei.py` from GO release {release} (`HUMAN-uniprot.gaf.gz`). Do not edit.

{doc} -/
'''


def emit_step_terms(codes, helpers, ents):
    """What the other GO steps need that G2.3's GO modules do not define, in the GO namespace."""
    out = io.StringIO()
    out.write('import BioLean.Lib.Immune.GOEntities\nimport BioLean.Lib.Immune.GOHelpers\n\n')
    out.write(STEP_HEADER.format(what='GO terms for the other steps', release=bl.GO_RELEASE, doc=(
        f'The {len(ents)} gene products, GO processes and context terms of the other steps (task G2.9b) that the G2.3 '
        'immune import does not define, and the evidence and statement makers it did not need, all in '
        '`BioLean.Immune.GO`, so each term is one constant. Labels as in `GOEntities.lean`.')))
    out.write('\nnamespace BioLean.Immune.GO\nopen BioLean\n\n')
    for code in sorted(codes):
        e = lookup(code)
        out.write(f'/-- GO {code}: {e.eco_label} ({e.eco_id}). -/\n'
                  f'def {code} (pmid year : Nat) : Evidence :=\n'
                  f'  {{ pmid, year, kind := {e.lean_kind}, eco := some {lean_str(e.eco_id)}, '
                  f'note := s!"GO {code}, {{release}}" }}\n\n')
    for qual, typ in sorted(helpers):
        (rel, stem, _), (kind, suf) = import_go.QUALS[qual], import_go.SUBJECT[typ]
        out.write(f'def {stem}{suf} (a : E .{kind}) (b : E .process) := stmt (.rel {rel} a b)\n')
    out.write('\n')
    for c in sorted(ents):
        k, label = ents[c]
        out.write(f'def {lean_name(c)} : Entity .{k} := ⟨{lean_str(c)}, {lean_str(label)}⟩\n')
    out.write('\nend BioLean.Immune.GO\n')
    return out.getvalue()


def emit_steps(i, gene_ids, by_gene, symbols, years_):
    out = io.StringIO()
    out.write('import BioLean.Lib.Immune.IEIStepTerms\n\n')
    n = sum(len(by_gene[g]) for g in gene_ids)
    out.write(STEP_HEADER.format(what=f'other steps, part {i}', release=bl.GO_RELEASE, doc=(
        f'{len(gene_ids)} gene products (proteins; RNAs since G2.13b) of inborn-error genes with no experimental '
        f'immune GO annotation, and their {n} '
        'experimental GO process statements (task G2.9b), stated as G2.3 states the immune ones.')))
    out.write('\nnamespace BioLean.Immune.GO\nopen BioLean\n\n')
    genes = {g: (symbols[g], gaf_type(g)) for g in gene_ids}
    for g in gene_ids:
        out.write(f'/-- {symbols[g]}: other experimental GO processes -/\n'
                  f'def other_{lean_name(g)} : Gene := ⟨{lean_str(g)}, [\n  ')
        out.write(',\n  '.join(import_go.statement_line(k, by_gene[g][k], genes, years_) for k in sorted(by_gene[g])))
        out.write(']⟩\n\n')
    out.write('end BioLean.Immune.GO\n')
    return out.getvalue()


def cell_counts(row):
    """The imported descriptions as (CL CURIE, source column, text)."""
    columns = bl.IEI_COUNT_COLUMNS | bl.IEI_NK_COLUMNS
    return [(cell, columns[key], text) for key, cell in IUIS_CELL_COLUMNS.items()
            for text in row[key].split('|') if text]


def emit_index(nparts, nsteps, rows, counts, years_):
    out = io.StringIO()
    out.write('import BioLean.Lib.Immune.CellEntities\n'
              'import BioLean.Lib.Immune.GOAnnotations\nimport BioLean.Lib.Immune.IEIPaperSteps\n'
              + ''.join(f'import BioLean.Lib.Immune.IEISteps{i}\n' for i in range(1, nsteps + 1))
              + ''.join(f'import BioLean.Lib.Immune.IEISymptoms{i}\n' for i in range(1, nparts + 1)) + '\n')
    out.write(header('rows', f'''The {counts["rows"]} inborn errors of the G2 list, one `Row` each, in the order of `data/immunology/iei.tsv`.
Steps reuse the GO immune statements of task G2.3 by name (`GO.gene_...`); a gene with none takes its other
experimental GO process statements (`GO.other_...`, task G2.9b); a gene with neither, the cited text of its UniProt
Function note (`GO.uniprot_...`, task G2.13); a protein with none of these, the reactions Reactome curates it in
(`GO.reactome_...`, task G2.13b); a product with none, GO processes a checked paper quote states (`GO.paper_...`, task G2.13d).
Symptoms are the HPO statements of the matched OMIM
disease; a row with none takes Orphanet's own annotations of its Orphanet disorders (task G2.9d), and a row with
neither the HPO terms its OMIM disease's GeneReviews chapter states (task G2.9j); a row with none of these, one
term a paper states, its quote checked by two models (task G2.9f); a row no database gives a disease, the IUIS
row's own disease (a `BIOLEAN:iei.` id) and one term its case reports state, checked the same way (task G2.9h).
Cell counts link entries from the IUIS workbook to the existing CL types (task G2.9e).

G2 inborn-errors share: {counts["stated"]} of {counts["rows"]} rows have a broken step and an immune symptom, each with a paper.
Beside it: {counts["steps"]} rows with a step ({counts["steps immune"]} from immune GO processes, {counts["steps other"]} from the gene's other
GO processes, {counts["steps uniprot"]} from UniProt, {counts["steps reactome"]} from Reactome, {counts["steps paper"]} from papers), {counts["symptoms"]} with a symptom ({counts["symptoms hpo"]} from HPO, {counts["symptoms orphanet"]} from Orphanet,
{counts["symptoms genereviews"]} from GeneReviews, {counts["symptoms papers"]} from checked papers).'''))
    out.write('\nnamespace BioLean.Immune.IEI\nopen BioLean\n\n')
    for name, r in rows:
        cause_ev = f'iuis "{r["match"]}"'
        if pmid := r.get('review_pmid'):
            cause_ev += f', reviewedUniProt {pmid} {years_[pmid]}'
        cells = [f'cellCount CL.{lean_name(cell)} {lean_str(column)} {lean_str(text)}'
                 for cell, column, text in cell_counts(r)]
        out.write(f'/-- {r["id"]} -/\ndef {name} : Row :=\n  {{ id := {lean_str(r["id"])}, gene := '
                  + (f'some {lean_name(r["ncbi"])}' if r['ncbi'] else 'none')
                  + ', diseases := [' + ', '.join(map(lean_name, r['diseases'])) + '],\n'
                  + '    cause := [' + ', '.join(f'causes {lean_name(r["ncbi"])} {lean_name(d)} [{cause_ev}]'
                                             for d in r['diseases'] if r['ncbi']) + '],\n'
                  + '    steps := ' + (' ++ '.join(f'GO.{pre}_{lean_name(u)}.statements' for pre, u in r['steps']) or '[]')
                  + ',\n    symptoms := ' + (' ++ '.join(f'symptoms_{lean_name(d)}' for d in r['symptoms_from']) or '[]')
                  + ',\n    cellCounts := [' + (('\n      ' + ',\n      '.join(cells)) if cells else '') + ']'
                  + ' }\n\n')
    out.write('/-- Every row, in the order of the G2 list. -/\ndef rows : List Row := [\n  '
              + ',\n  '.join(n for n, _ in rows) + ']\n\n')
    out.write(f'''/-! The counts the script printed, checked by the kernel. -/
theorem rows_length : rows.length = {counts["rows"]} := by decide +kernel
theorem with_steps : (rows.filter (hasPaper ·.steps)).length = {counts["steps"]} := by decide +kernel
theorem with_symptoms : (rows.filter (hasPaper ·.symptoms)).length = {counts["symptoms"]} := by decide +kernel
theorem with_paper : (rows.filter Row.withPaper).length = {counts["stated"]} := by decide +kernel
theorem with_cell_counts : (rows.filter (! ·.cellCounts.isEmpty)).length = {counts["rows with cell counts"]} := by decide +kernel
theorem cell_count_entries : (rows.flatMap Row.cellCounts).length = {counts["cell count entries"]} := by decide +kernel

end BioLean.Immune.IEI
''')
    return out.getvalue()


def sources(check):
    """Paths of the pinned downloads, fetched once into the cache; with `check`, offline."""
    paths = {}
    for key, (url, sha) in PINS.items():
        bl.URL[key] = url
        path = bl.CACHE / bl.hashlib.sha256(url.encode()).hexdigest()[:12] / url.rsplit('/', 1)[-1]
        if check and not path.exists(): sys.exit(f'{url} is not cached; run without --check once')
        paths[key] = bl.fetch(key)
        if bl.sha256(paths[key]) != sha: sys.exit(f'{paths[key]}: sha256 differs from the pin in this script')
    return paths


def disease_rows(paths, picks, check):
    """The IUIS rows with gene, match kind, diseases and Orphanet disorders (module docstring), and what was read to
    match them. `picks` are the model's picks for rows neither OMIM nor Orphanet matches (G2.9c, iei_model_picks.tsv)."""
    src = types.SimpleNamespace()
    src.immune, symptom_terms, src.hp_labels, hp_alt, below = immune_terms(paths['hp'])
    (src.names, src.inherit, src.symptoms, src.skipped, immune_any, orpha_immune,
     phenotypes) = read_hpo(paths['hpoa'], src.immune, symptom_terms)
    rule = lambda r, symbol, links, genes: match(r, symbol, links, genes, src.names, src.inherit, immune_any, phenotypes,
                                                 below)
    orpha = src.orpha = read_orphanet(paths, orpha_immune, symptom_terms, hp_alt)
    gene_diseases, disease_genes = collections.defaultdict(set), collections.defaultdict(set)
    gene_susceptible, susceptible_genes = collections.defaultdict(set), collections.defaultdict(set)  # G2.9d
    for r in tsv(paths['g2d']):
        # a germline OMIM disease HPO annotates (the cause stated is a germline mutation)
        if 'somatic' in src.names.get(r['disease_id'], 'somatic').lower(): continue
        if r['association_type'] == 'MENDELIAN':
            gene_diseases[r['gene_symbol']].add(r['disease_id'])
            disease_genes[r['disease_id']].add(r['gene_symbol'])
        elif r['association_type'] == 'POLYGENIC' and r['disease_id'] in immune_any:
            # mim2gene_medgen's tag for an OMIM susceptibility; immune ones only, as an inborn error of immunity has an
            # immune phenotype (APOL1's other is a kidney disease)
            gene_susceptible[r['gene_symbol']].add(r['disease_id'])
            susceptible_genes[r['disease_id']].add(r['gene_symbol'])
    src.gene_diseases = gene_diseases
    resolve = hgnc_symbols(paths['hgnc'])
    rows, counts = [], collections.Counter()
    for i, r in enumerate(tsv(DATA / 'iei.tsv'), 1):
        symbol, g, ups = (resolve(r['gene']) if r['gene'] else None) or (r['gene'], None, [])
        counts['symbol renamed'] += bool(r['gene'] and symbol != r['gene'])
        counts['symbol unresolved'] += bool(r['gene'] and not g)
        how, diseases = rule(r, symbol, gene_diseases, disease_genes)
        if diseases:  # the gene's Orphanet disorders that map exactly or narrower to the OMIM diseases
            orphas = sorted({o for o in orpha['genes'].get(symbol, ()) for d in diseases
                             if orpha['omim'][o].get(d) in ('E', 'NTBT')})
        else:
            orphas = orphanet_match(r, symbol, orpha) if r['gene'] else []
        rows.append((f'row{i:03}', {**r, 'symbol': symbol, 'match': how, 'diseases': diseases, 'ncbi': g,
                                    'products': sorted(ups), 'orphanet': orphas, 'by_orphanet': not diseases}))
    # Orphanet picks (G2.9c): the OMIM diseases they map to, unless another row of the same gene gets the same pick
    # or names it better
    by_gene = collections.defaultdict(list)
    for _, r in rows: by_gene[r['symbol']].append(r)
    # a subtable pick another row of the gene shares is dropped (G2.9g; both IKZF2 rows' subtables name the same disease)
    shared = [r for _, r in rows if r['match'] == 'subtable'
              and any(set(r['diseases']) & set(x['diseases']) for x in by_gene[r['symbol']] if x is not r)]
    for r in shared:
        r['match'], r['diseases'], r['by_orphanet'] = 'ambiguous', [], True
        r['orphanet'] = orphanet_match(r, r['symbol'], orpha)
    counts['subtable dropped, same gene'] = len(shared)
    for _, r in rows:
        if not (r['by_orphanet'] and r['orphanet']): continue
        modes = inheritance_modes(r)
        r['omim_via'] = sorted({d for o in r['orphanet'] for d in orpha['omim'][o]}
                               & set(fitting(sorted(gene_diseases.get(r['symbol'], ())), modes, inherit=src.inherit)))
    picked = lambda x: set(x['orphanet'] + x['diseases'] + x.get('omim_via', []))
    fit = lambda x, o: len(words(orpha['names'][o]) & words(x['disease']))
    shared = [r for _, r in rows if r['by_orphanet'] and r['orphanet']
              and any(picked(x) & picked(r) or any(fit(x, o) > fit(r, o) for o in r['orphanet'])
                      for x in by_gene[r['symbol']] if x is not r)]
    for r in shared: r['orphanet'] = []
    counts['orphanet dropped, same gene'] = len(shared)
    for _, r in rows:
        if r['orphanet'] and r['by_orphanet']:  # else an Orphanet disorder with no OMIM disease of the gene
            r['match'], r['diseases'] = 'orphanet', r['omim_via'] or list(r['orphanet'])
        elif r['id'] in picks and r['match'] in ('ambiguous', 'conflict'):
            pick, offered = picks[r['id']], {c for c, _, _ in candidates(r, src)}
            if not set(pick) <= offered: sys.exit(f'{r["id"]}: model pick {pick} not among its candidates; re-run pick_iei.py')
            omim = [c for c in pick if c.startswith('OMIM:')]
            r['orphanet'] = [c for c in pick if c.startswith('ORPHA:')]
            if pick: r['match'], r['diseases'] = 'model', omim or r['orphanet']
    def last(kind, links, genes):
        """A row with no disease tries other gene links by the same rules, unless another row of the gene gets the same."""
        tried = {}
        for _, r in rows:
            if r['diseases'] or not r['gene']: continue
            how, ds = rule(r, r['symbol'], links, genes)
            if ds: tried[r['id']] = ds
        for _, r in rows:
            ds = tried.get(r['id'])
            if not ds or any(set(ds) & set(x['diseases'] + tried.get(x['id'], [])) for x in by_gene[r['symbol']]
                             if x is not r):
                counts[f'{kind} dropped, same gene'] += bool(ds)
                continue
            r['match'], r['diseases'] = kind, ds
            r['orphanet'] = sorted({o for o in orpha['genes'].get(r['symbol'], ()) for d in ds
                                    if orpha['omim'][o].get(d) in ('E', 'NTBT')})
    # last (G2.9d): the gene's OMIM susceptibilities
    last('susceptibility', gene_susceptible,
         {d: disease_genes[d] | susceptible_genes[d] for d in set(disease_genes) | set(susceptible_genes)})
    # after that (G2.9g): MONDO's gene links, for a gene HPO links to no OMIM disease
    mondo = mondo_links(paths['mondo'], paths['hgnc'], src.names)
    # immune ones only, as for susceptibilities (APOL1's is a kidney disease)
    mondo = {g: ds & immune_any for g, ds in mondo.items() if g not in gene_diseases and ds & immune_any}
    mondo_genes = collections.defaultdict(set)
    for g, ds in mondo.items():
        for d in ds: mondo_genes[d].add(g)
    last('mondo', mondo, {d: disease_genes[d] | mondo_genes[d] for d in set(disease_genes) | set(mondo_genes)})
    apply_uniprot_matches(rows, by_gene, src, check)
    return rows, counts, src


def mondo_links(mondo_path, hgnc_path, names):
    """{HGNC symbol: OMIM diseases HPO annotates} from MONDO: a disease with `has material basis in germline mutation
    in` the gene, through its OMIM equivalents (xref with source MONDO:equivalentTo); somatic ones left out, as above."""
    symbol = {r['hgnc_id']: r['symbol'] for r in tsv(hgnc_path) if r['status'] == 'Approved'}
    links, genes, omim, live = collections.defaultdict(set), [], [], True
    def flush():
        for g in genes:
            if live and g in symbol:
                links[symbol[g]] |= {d for d in omim if 'somatic' not in names.get(d, 'somatic').lower()}
    for line in open(mondo_path, encoding='utf-8'):
        if line.startswith('['):
            flush()
            genes, omim, live = [], [], line.startswith('[Term]')
        elif line.startswith('is_obsolete: true'): live = False
        elif m := re.match(r'relationship: has_material_basis_in_germline_mutation_in http://identifiers.org/hgnc/(\d+)', line):
            genes.append(f'HGNC:{m[1]}')
        elif m := re.match(r'xref: (OMIM:\d+) .*source="MONDO:equivalentTo"', line): omim.append(m[1])
    flush()
    return {g: ds for g, ds in links.items() if ds}


def candidates(r, src):
    """What the model picks from for a row: the gene's OMIM diseases and Orphanet disorders (any association with a
    germline mutation), as (id, name, inheritance)."""
    orpha = src.orpha
    omim = [(d, src.names[d], '/'.join(sorted(src.inherit[d]))) for d in sorted(src.gene_diseases.get(r['symbol'], ()))]
    return omim + [(o, orpha['names'][o], '/'.join(sorted(orpha['inherit'].get(o, ()))))
                   for o in sorted(set(orpha['genes'].get(r['symbol'], ())))]


def genereviews():
    """The accepted GeneReviews checks (G2.9j): {OMIM disease: {HPO term: {pmid: (year, NBK id, quote)}}}, one entry
    per chapter that states the term."""
    if not GENEREVIEWS.exists(): return {}
    out = collections.defaultdict(lambda: collections.defaultdict(dict))
    with open(GENEREVIEWS, newline='', encoding='utf-8') as f:
        for r in csv.DictReader((l for l in f if not l.startswith('#')), delimiter='\t'):
            if r['verdict'] == 'accepted':
                out[r['omim']][r['hpo_id']][int(r['pmid'])] = (int(r['year']), r['nbk'], r['quote'])
    return {d: dict(v) for d, v in out.items()}


def symptom_papers():
    """The accepted G2.9f quotes: {OMIM disease: {HPO term: {pmid: (code, year, quote)}}}, code EP for a study of
    patients (the checker's study type `human`), else EPR. One quote per paper: the first in the file."""
    if not SYMPTOM_PAPERS.exists(): return {}
    out = collections.defaultdict(lambda: collections.defaultdict(dict))
    for r in tsv(SYMPTOM_PAPERS):
        if r['verdict'] == 'accepted':
            out[r['omim']][r['hpo_id']].setdefault(int(r['pmid']), ('EP' if r['study_type'] == 'human' else 'EPR', int(r['year']), r['quote']))
    return {d: dict(v) for d, v in out.items()}


def subtype_key(disease, inheritance):
    """G2.13e: the symptoms key of an inborn error whose OMIM disease HPO gives another inheritance (a reviewed
    conflict, G2.13c): its symptoms are only those a checked paper states of the IUIS row's own subtype, in their own
    Lean list (`symptoms_OMIM_615934_AR`), so HPO's for the disease stay out of the row and the row's out of HPO's."""
    return f'{disease}.{inheritance}'


def subtype_disease(key):
    """The disease of a symptoms key: an OMIM key's part before the subtype (a local id keeps its dots)."""
    return key.split('.')[0] if key.startswith('OMIM:') else key


CITED = ('GR', 'EP', 'EPR')  # symptom evidence that carries its own year and quote


def read_picks():
    """The model's picks (G2.9c), where the rule 5 reference sample differs, the reference's."""
    read = lambda path: {p['id']: [c for c in p['pick'].split('|') if c] for p in tsv(path)} if path.exists() else {}
    return read(PICKS) | read(PICK_REFERENCE)


def main():
    ap = argparse.ArgumentParser(description=__doc__.split('\n')[0])
    ap.add_argument('--check', action='store_true')
    check = ap.parse_args().check
    paths = sources(check)
    rows, counts, src = disease_rows(paths, read_picks(), check)
    names, symptoms, skipped, orpha, hp_labels = src.names, src.symptoms, src.skipped, src.orpha, src.hp_labels
    go_genes = {r['id'] for r in tsv(DATA / 'genes.tsv')}  # the gene products G2.3 put in Lean
    go_counts, gene_papers = {}, {}  # per GO gene product in Lean (G2.3): statements, distinct papers
    for p in OUT_LEAN.glob('GOAnnotations[0-9]*.lean'):
        for name, body in re.findall(r'^def gene_(\S+) : Gene := ⟨"[^"]+", \[\n  (.*?)\]⟩$', p.read_text(), re.M | re.S):
            go_counts[name] = len(body.split(',\n  '))
            gene_papers[name] = set(re.findall(r'\b[A-Z]{3} (\d+) \d{4}\b', body))

    # Orphanet's own annotations (product 4) for a row HPO gives no symptom with a paper (G2.9d)
    orpha_pmids = {p for _, r in rows if not any(symptoms.get(d) for d in r['diseases'])
                   for o in set(r['orphanet']) | {d for d in r['diseases'] if d.startswith('ORPHA:')}
                   for p in orpha['pheno'].get(o, ((), ()))[1]}
    known = import_go.years(orpha_pmids, check, YEARS, unknown_ok=True)  # a PMID PubMed does not know is left out
    ents, used, orpha_symptoms = {}, set(), {}
    gr, sp = genereviews(), symptom_papers()
    for _, r in rows:
        r['uniprot'] = ids = sorted(u for u in r['products'] if u in go_genes)
        if any(lean_name(u) not in go_counts for u in ids): sys.exit(f'{ids}: not in the GO Lean; run import_go.py')
        g, diseases = r['ncbi'], r['diseases']
        if g: ents[g] = ('gene', r['symbol'])
        r['symptoms_from'] = [] if r.get('inheritance_conflict') else [d for d in diseases if symptoms.get(d)]
        r['symptom_source'] = 'hpo' if r['symptoms_from'] else ''
        if not r['symptoms_from']:
            for o in sorted(set(r['orphanet']) | {d for d in diseases if d.startswith('ORPHA:')}):
                terms, pmids = orpha['pheno'].get(o, ((), ()))
                pmids = [p for p in pmids if known.get(p)]
                if not (terms and pmids): continue
                orpha_symptoms[o] = {t: {(p, 'ORPHA') for p in pmids} for t in terms}
                r['symptoms_from'].append(o)
                r['symptom_source'] = 'orphanet'
        if not r['symptoms_from'] and not r.get('inheritance_conflict'):  # GeneReviews (G2.9j), last
            r['symptoms_from'] = [d for d in diseases if d in gr and not symptoms.get(d)]
            r['symptom_source'] = 'genereviews' if r['symptoms_from'] else ''
        if not r['symptoms_from'] and not r.get('inheritance_conflict'):  # a checked paper (G2.9f), after all the rest
            r['symptoms_from'] = [d for d in diseases if d in sp and not symptoms.get(d) and d not in gr]
            r['symptom_source'] = 'papers' if r['symptoms_from'] else ''
        if r.get('inheritance_conflict'):  # G2.13e: a checked paper on the IUIS row's own subtype, kept apart from HPO's
            r['symptoms_from'] = [k for d in diseases if (k := subtype_key(d, r['subtype'])) in sp]
            r['symptom_source'] = 'papers' if r['symptoms_from'] else ''
        if not r['symptoms_from'] and not diseases and r['ncbi']:  # the IUIS row's own disease, from case reports (G2.9h)
            d, name = iuis_disease(r)
            if d in sp:
                names[d] = name
                r['match'], r['diseases'] = 'case_report', [d]
                r['symptoms_from'], r['symptom_source'] = [d], 'papers'
                diseases = r['diseases']
        for d in dict.fromkeys(diseases + [subtype_disease(k) for k in r['symptoms_from']]):
            ents[d] = ('disease', names[d] if d.startswith(('OMIM:', CASE_DISEASE)) else orpha['names'][d])
        used |= set(r['symptoms_from'])
    gr_used = {d: v for d, v in gr.items() if d in used}
    sp_used = {d: v for d, v in sp.items() if d in used and d not in gr}
    # keys differ: OMIM from HPO, ORPHA from Orphanet; a GeneReviews or G2.9f disease has no HPO symptom with a paper
    symptoms = {**symptoms, **orpha_symptoms, **{d: {t: {(p, 'GR') for p in ps} for t, ps in v.items()} for d, v in gr_used.items()},
                **{d: {t: {(p, c[0]) for p, c in ps.items()} for t, ps in v.items()} for d, v in sp_used.items()}}
    cited_ev = collections.defaultdict(lambda: collections.defaultdict(dict))  # Lean evidence of GR, EP and EPR items
    for d, v in gr_used.items():
        for t, ps in v.items():
            for p, (year, nbk, quote) in ps.items(): cited_ev[d][t][p] = f'GR {p} {year} {lean_str(nbk)} {lean_str(quote)}'
    for d, v in sp_used.items():
        for t, ps in v.items():
            for p, (code, year, quote) in ps.items(): cited_ev[d][t][p] = f'{code} {p} {year} {lean_str(quote)}'
    for d in used:
        for t in symptoms[d]: ents[t] = ('phenotype', hp_labels[t])

    # other steps (G2.9b): the proteins of genes with no immune GO annotation, all their experimental GO processes
    go_terms, go_alt, _, _ = bl.ontology(paths['go'])
    wanted = {u for _, r in rows if not r['uniprot'] for u in r['products']}
    other, symbols, dropped, no_pmid = other_steps([paths['gaf'], paths['rna_gaf']], go_terms, go_alt, wanted)
    symbols |= {u: r['symbol'] for _, r in rows for u in r['products'] if u in symbols and is_rna(u)}  # not a URS id
    ctx_labels = {t['id']: t['name'] for k in ('cl', 'uberon') for t in bl.obo.terms(paths[k]) if t['id'][:3] in ('CL:', 'UBE')}
    kept = collections.defaultdict(set)  # a cell or anatomy filler missing from the pinned release is dropped, as G2.3 drops parts
    for (gene, qual, go, ctx), ev in other.items():
        ctx_ = tuple((s_, f) for s_, f in ctx if s_ == 'component' or f in ctx_labels)
        dropped['occurs_in filler not in the pinned CL or UBERON'] += len(ctx) - len(ctx_)
        kept[(gene, qual, go, ctx_)] |= ev
    other = kept
    other_by = collections.defaultdict(dict)
    for k, ev in other.items(): other_by[k[0]][k] = ev
    for _, r in rows:
        r['steps'] = ([('gene', u) for u in r['uniprot']] or [('other', u) for u in r['products'] if u in other_by])
    # UniProt's Function notes (G2.13) for a gene with neither; disease notes of every row's proteins
    acc = lambda u: u.removeprefix('UniProtKB:')
    notes = uniprot_notes({acc(u) for _, r in rows if not r['steps'] for u in r['products'] if not is_rna(u)},
                          {acc(u) for _, r in rows for u in r['products'] if not is_rna(u)}, check)
    up_by = {}  # {UniProtKB curie: [(text, PMIDs)]}, the text blocks with an experimental citation
    for _, r in rows:
        if r['steps']: continue
        for u in r['products']:
            if is_rna(u): continue
            cited = [(text, pmids) for _, text, pmids in notes[(acc(u), 'function')] if pmids]
            if cited: up_by[u] = cited
        r['steps'] = [('uniprot', u) for u in r['products'] if u in up_by]
    # Reactome's reactions (G2.13b) for a protein with none of these
    rx_by = reactome_steps(paths, {acc(u) for _, r in rows if not r['steps'] for u in r['products'] if not is_rna(u)})
    for _, r in rows:
        if not r['steps']: r['steps'] = [('reactome', u) for u in r['products'] if u in rx_by]
    ps_by = paper_steps()  # papers whose quotes Opus confirmed (G2.13d) for a product with none of these
    for _, r in rows:
        if not r['steps']: r['steps'] = [('paper', u) for u in r['products'] if u in ps_by]
    ps_by = {u: v for u, v in ps_by.items() if any(s == ('paper', u) for _, r in rows for s in r['steps'])}
    up_symbols = {r['accession']: r['symbol'] for r in tsv(UNIPROT)}
    for _, r in rows:  # papers of UniProt disease notes naming the row's OMIM disease (G2.9h's case reports)
        mims = {d.removeprefix('OMIM:') for d in r['diseases'] if d.startswith('OMIM:')}
        r['uniprot_disease_papers'] = len({p for u in r['products'] if not is_rna(u) for mim, _, pmids in notes[(acc(u), 'disease')]
                                           if mim in mims for p in pmids})
    go_lean = lambda f: set(re.findall(r'^def (\S+) ', (OUT_LEAN / f).read_text(), re.M))
    have_ents, have_helpers = go_lean('GOEntities.lean'), go_lean('GOHelpers.lean')
    step_ents, codes, helpers = {}, set(), set()
    for (gene, qual, go, ctx), ev in other.items():
        step_ents[gene] = (import_go.SUBJECT[gaf_type(gene)][0], symbols[gene])
        step_ents[go] = ('process', go_terms[go]['name'])
        for slot_, f in ctx:
            step_ents[f] = (slot_, go_terms[f]['name'] if slot_ == 'component' else ctx_labels[f])
        codes |= {code for _, code in ev}
        helpers.add((qual, gaf_type(gene)))
    step_ents = {c: v for c, v in step_ents.items() if lean_name(c) not in have_ents}
    codes = {c for c in codes if c not in have_helpers}
    helpers = {(q, t) for q, t in helpers if import_go.QUALS[q][1] + import_go.SUBJECT[t][1] not in have_helpers}
    step_pmids = {p for ev in other.values() for p, _ in ev}
    up_pmids = {p for v in up_by.values() for _, pmids in v for p in pmids}
    defined = have_ents | {lean_name(c) for c in step_ents}  # GOEntities and IEIStepTerms
    up_proteins = {acc(u): up_symbols[acc(u)] for u in up_by if lean_name(u) not in defined}
    rx_pmids = {p for v in rx_by.values() for _, _, pmids in v for p in pmids}
    rx_proteins = {u: r['symbol'] for _, r in rows for u in r['products']
                   if u in rx_by and lean_name(u) not in defined | {lean_name('UniProtKB:' + a) for a in up_proteins}}
    defined |= {lean_name('UniProtKB:' + a) for a in up_proteins} | {lean_name(u) for u in rx_proteins}
    ps_products = {u: (import_go.SUBJECT[gaf_type(u)][0], r['symbol']) for _, r in rows for u in r['products']
                   if u in ps_by and lean_name(u) not in defined}
    ps_terms = {go: go_terms[go]['name'] for v in ps_by.values() for go in v if lean_name(go) not in defined}
    ps_pmids = {p for v in ps_by.values() for ev in v.values() for p in ev}

    # the Orphanet papers PubMed does not know stay pinned (year 0), so --check needs no lookup
    review_pmids = {r['review_pmid'] for _, r in rows if 'review_pmid' in r}
    pmids = sorted({p for d in used for ev in symptoms[d].values() for p, c in ev if c not in CITED}
                   | step_pmids | orpha_pmids | up_pmids | rx_pmids | review_pmids)
    years_ = import_go.years(pmids, check, YEARS)
    matched = {d for _, r in rows for d in r['diseases']}
    left_out = sum((skipped[d] for d in matched), collections.Counter())

    # per row: steps and symptoms, with distinct papers
    table = io.StringIO()
    w = csv.writer(table, delimiter='\t', lineterminator='\n')
    w.writerow(['id', 'gene', 'hgnc_symbol', 'match', 'diseases', 'orphanet', 'step_source', 'steps', 'step_papers',
                'symptom_source', 'symptoms', 'symptom_papers', 'stated', 'uniprot_disease_papers'])
    counts['rows'] = len(rows)
    for _, r in rows:
        cells = cell_counts(r)
        counts['rows with cell counts'] += bool(cells)
        counts['cell count entries'] += len(cells)
        if r['uniprot']:
            source = 'immune'
            steps = sum(go_counts[lean_name(u)] for u in r['uniprot'])
            step_papers = len(set().union(*(gene_papers[lean_name(u)] for u in r['uniprot'])))
        elif r['steps'] and r['steps'][0][0] == 'uniprot':
            source = 'uniprot'
            steps = sum(len(up_by[u]) for _, u in r['steps'])
            step_papers = len({p for _, u in r['steps'] for _, pmids in up_by[u] for p in pmids})
        elif r['steps'] and r['steps'][0][0] == 'paper':
            source = 'paper'
            steps = sum(len(ps_by[u]) for _, u in r['steps'])
            step_papers = len({p for _, u in r['steps'] for ev in ps_by[u].values() for p in ev})
        elif r['steps'] and r['steps'][0][0] == 'reactome':
            source = 'reactome'
            steps = sum(len(rx_by[u]) for _, u in r['steps'])
            step_papers = len({p for _, u in r['steps'] for _, _, pmids in rx_by[u] for p in pmids})
        else:
            source = 'other' if r['steps'] else ''
            steps = sum(len(other_by[u]) for _, u in r['steps'])
            step_papers = len({p for _, u in r['steps'] for ev in other_by[u].values() for p, _ in ev})
        counts[f'steps {source}'] += bool(step_papers)
        sym = [ev for d in r['symptoms_from'] for ev in symptoms[d].values()]
        sym_papers = len({p for ev in sym for p, _ in ev})
        stated = bool(step_papers and sym_papers)  # as `Row.withPaper` in Lean: a paper behind each
        counts['steps'] += bool(step_papers); counts['symptoms'] += bool(sym_papers); counts['stated'] += stated
        counts[f'symptoms {r["symptom_source"]}'] += bool(sym_papers)
        counts[f'match {r["match"]}'] += 1
        counts['orphanet ids'] += bool(r['orphanet'])
        counts['orphanet only'] += bool(r['diseases'] and r['diseases'][0].startswith('ORPHA:'))
        w.writerow([r['id'], r['gene'], r['symbol'] if r['ncbi'] else '', r['match'], '|'.join(r['diseases']),
                    '|'.join(r['orphanet']), source, steps, step_papers, r['symptom_source'] if sym_papers else '',
                    len(sym), sym_papers, 'yes' if stated else 'no', r['uniprot_disease_papers']])
        counts['uniprot disease'] += bool(r['uniprot_disease_papers'])

    order = sorted(used)
    size = -(-len(order) // PARTS)
    chunks = [order[i:i + size] for i in range(0, len(order), size)]
    # step modules of about STEP_PART statements, genes kept whole
    step_chunks = []
    for g in sorted(other_by):
        if not step_chunks or sum(len(other_by[x]) for x in step_chunks[-1]) >= STEP_PART: step_chunks.append([])
        step_chunks[-1].append(g)
    files = {OUT_TSV: table.getvalue(), YEARS: 'pmid\tyear\n' + ''.join(f'{p}\t{years_[p]}\n' for p in pmids),
             OUT_LEAN / 'IEIEntities.lean': emit_entities(ents),
             OUT_LEAN / 'IEIStepTerms.lean': emit_step_terms(codes, helpers, step_ents),
             OUT_LEAN / 'IEIUniProt.lean': emit_uniprot_steps({acc(u): v for u, v in up_by.items()}, up_proteins, years_),
             OUT_LEAN / 'IEIReactome.lean': emit_reactome_steps(rx_by, rx_proteins, years_),
             OUT_LEAN / 'IEIPaperSteps.lean': emit_paper_steps(ps_by, ps_products, ps_terms),
             OUT_LEAN / 'IEI.lean': emit_index(len(chunks), len(step_chunks), rows, counts, years_)}
    for i, ds in enumerate(chunks, 1):
        files[OUT_LEAN / f'IEISymptoms{i}.lean'] = emit_symptoms(i, ds, symptoms, years_, cited_ev)
    for i, gs in enumerate(step_chunks, 1):
        files[OUT_LEAN / f'IEISteps{i}.lean'] = emit_steps(i, gs, other_by, symbols, years_)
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
    print(f'G2.9c: {counts["match orphanet"]} rows matched through Orphanet ({counts["orphanet dropped, same gene"]} '
          f'Orphanet picks dropped: another row of the gene got the same or names it better), {counts["match model"]} by '
          f'the model; {counts["orphanet only"]} of these to an Orphanet disorder with no OMIM disease of the gene; '
          f'rows with an Orphanet id: {counts["orphanet ids"]}')
    print(f'rows with a broken step: {pct(counts["steps"], len(rows))}; from an immune GO statement (G2.3) '
          f'{counts["steps immune"]}, from the gene\'s other GO processes (G2.9b) {counts["steps other"]}, from '
          f'UniProt\'s Function note (G2.13) {counts["steps uniprot"]}, from Reactome\'s reactions (G2.13b) '
          f'{counts["steps reactome"]}, from papers (G2.13d) {counts["steps paper"]}')
    print(f'G2.13d: paper steps: {len(ps_by)} gene products, {sum(map(len, ps_by.values()))} processes, '
          f'{len(ps_pmids)} papers')
    print(f'G2.13b: Reactome {bl.REACTOME_RELEASE} steps: {len(rx_by)} proteins, '
          f'{len({rx for v in rx_by.values() for rx, _, _ in v})} reactions, {len(rx_pmids)} papers')
    print(f'G2.13: UniProt {UNIPROT_RELEASE} Function steps: {len(up_by)} proteins, '
          f'{sum(len(v) for v in up_by.values())} cited text blocks, {len(up_pmids)} papers; rows whose UniProt '
          f'disease note names the row\'s OMIM disease with a paper: {counts["uniprot disease"]} of {len(rows)} '
          f'({sum(any(d.startswith("OMIM:") for d in r["diseases"]) for _, r in rows)} rows have an OMIM disease)')
    print(f'other steps: {len(other_by)} proteins, {len(other)} statements, {len(step_pmids)} papers, '
          f'{len(step_chunks)} modules; GAF lines left out with no single PMID: {no_pmid}')
    print('other steps, extension parts dropped (once per alternative):', ', '.join(f'{r} {n}' for r, n in dropped.most_common()))
    print(f'G2.9d: {counts["match modes"]} rows matched one disease per inheritance, {counts["match susceptibility"]} '
          f'to an OMIM susceptibility ({counts["susceptibility dropped, same gene"]} dropped: another row of the gene '
          f'has it); {counts["symptoms orphanet"]} rows take their symptoms from Orphanet product 4')
    print(f'G2.9g: {counts["match subtable"]} rows matched by the IUIS subtable\'s HPO term '
          f'({counts["subtable dropped, same gene"]} dropped: another row of the gene has it), {counts["match mondo"]} through '
          f'MONDO\'s gene links ({counts["mondo dropped, same gene"]} dropped: another row of the gene has it)')
    print(f'rows with an immune symptom with a paper: {pct(counts["symptoms"], len(rows))} '
          f'(HPO {counts["symptoms hpo"]}, Orphanet {counts["symptoms orphanet"]}, '
          f'GeneReviews {counts["symptoms genereviews"]}, checked papers {counts["symptoms papers"]})')
    print(f'G2.9j: {counts["symptoms genereviews"]} rows take their symptoms from GeneReviews ({len(gr_used)} OMIM diseases, '
          f'{sum(map(len, gr_used.values()))} symptoms, {len({c[1] for x in gr_used.values() for ps in x.values() for c in ps.values()})} chapters)')
    print(f'G2.9f, h: {counts["symptoms papers"]} rows take a symptom from a checked paper ({len(sp_used)} diseases, '
          f'{sum(d.startswith(CASE_DISEASE) for d in sp_used)} of them the IUIS row\'s own from case reports, '
          f'{len({p for v in sp_used.values() for ps in v.values() for p in ps})} papers)')
    print(f'G2 inborn-errors share (step and symptom, each with a paper): {pct(counts["stated"], len(rows))}')
    print(f'IUIS count entries: {counts["cell count entries"]} in {counts["rows with cell counts"]} rows')
    print(f'immune annotations of the {len(matched)} matched diseases left out:',
          ', '.join(f'{k} {n}' for k, n in left_out.most_common()))


if __name__ == '__main__':
    main()
