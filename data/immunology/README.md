# The five G2 immunology lists

The outside lists that goal G2 (human immunology) is measured against. G2's score is the lowest of
the five shares. Plan: `docs/plan-2026-12-goals.md` section 2.3. Generated; do not edit by hand.

Regenerate (about 15 seconds after the first download, about 50 MB cached in `~/.cache/biolean/immunology`):

    uv run python scripts/immunology/build_lists.py

`manifest.json` records, per list, the source URLs, release, sha256 of each downloaded file, the
download date and the row count. `tests/test_immunology_lists.py` checks the files against it.

| list | file | rows | one row is | source (pinned) |
|---|---|---:|---|---|
| cells | `cells.tsv` | 576 | leukocyte (CL:0000738) or a descendant by is_a or part_of | Cell Ontology release 2026-11-13 |
| processes | `processes.tsv` | 662 | immune system process (GO:0002376) or a descendant by is_a or part_of | GO release 2026-08-05 (ontology 2026-07-26) |
| genes | `genes.tsv` | 1,364 | a human gene product (1,326 proteins, 38 miRNAs) with an experimental GO annotation to an immune process | GO release 2026-08-05, human UniProt annotations |
| reactions | `reactions.tsv` | 1,917 | a reaction-like event under Immune System (R-HSA-168256) | Reactome release 98 |
| iei | `iei.tsv` | 559 | an inborn error of immunity: one disease, genetic defect and IUIS table | IUIS classification, 2024 update (table of July 2024) |

Notes on each list:

- **cells.** 575 descendants plus leukocyte itself, as the plan counted.
- **processes.** The plan counted 673 in OLS4 (a newer GO); this release gives 662 including the root.
  Regulation terms ("regulation of T cell activation") are not in this list: GO links them by
  `regulates`, not is_a or part_of.
- **genes.** Experimental means EXP, IDA, IPI, IMP, IGI, IEP and the high-throughput HTP, HDA, HMP,
  HGI, HEP; NOT annotations are dropped. "Immune process" here uses GO's regulates closure (is_a,
  part_of and the three regulates relations), which adds 937 regulation terms, because a gene that
  regulates an immune process is an immune gene. Column `core` is `yes` for the 859 gene products
  with an annotation inside the 662-term processes list itself. 51 protein complexes are left out.
  `n_pmids` counts the distinct papers behind the gene's immune annotations.
- **reactions.** 1,433 Reaction, 460 BlackBoxEvent, 22 Polymerisation, 2 Depolymerisation. `branches`
  names the top branches each sits under: R-HSA-168249 Innate (782), R-HSA-1280218 Adaptive (376),
  R-HSA-1280215 Cytokine Signaling (831); 71 sit under more than one. 119 reactions cite no PMID in
  Reactome's ReactionPMIDS file. Reactome's content service serves only the current release, so the
  script stops if the live release is not 98.
- **iei.** 582 table rows, one per disease, defect and inheritance, merged to 559 rows of disease,
  defect and IUIS table (the paper's count of disorders). The id ends in the table, e.g. `T4.4` is
  table 4, subtable 4; four disorders (RIPK1, TBK1, TLR7, UNC93B1) sit in two tables, one per
  inheritance. 498 distinct genes. `gene` is empty for 15 rows with no single gene (7 "Unknown",
  2 "Unknown / environment", 6 deletions or multi-gene defects). `omim` keeps six-digit ids only; 116
  rows have none. `hpo` joins the HPO ids IUIS gives. The last six fields hold cell-count descriptions,
  pipe-separated if merged workbook rows supply distinct entries. iuis.org refuses scripts; the file is fetched
  from IUIS's own storage, and its sha256 is pinned. No licence is stated in the file.

## The cells in Lean (G2.2)

`cells_stated.tsv` counts, per cell, the statements imported into `BioLean/Lib/Immune/Cells.lean` from
the Cell Ontology's own axioms on that cell: `lineage` (is_a, develops_from), `markers` (has, lacks,
high or low plasma membrane part; expresses) and `functions` (capable_of, participates_in; `go_functions` counts
those from GO annotations, below). Regenerate both, and print
the cells share, with

    uv run python scripts/immunology/import_cl.py

It reads the full `cl.obo` of the same release (sha256 pinned in the script; `cl-basic.obo` drops the
marker axioms). Stated on 2026-12-12: 576 of 576 cells with lineage, 349 with markers, 113 with
functions, 64 with all three. The plan's cells layer also needs a paper id or checked quote for
each, which CL axioms do not give.

Papers (task G2.12): a CL term's text definition (`def:` line) often cites papers as `PMID:` xrefs.
`def_pmids` in `cells_stated.tsv` lists them; each is added, as a second evidence item (ECO:0000304, kind
`review`), to every statement of that cell. `cells_pmid_years.tsv` pins their years (PubMed, fetched once;
`--check` is offline). 358 of 576 cells cite at least one paper (329 distinct papers). **Cells share: 52 of
576 (9.0 percent)** at G2.12; 64 after G2.14, below. A definition's paper supports the definition as a whole;
whether it supports each statement is not checked (task G2.7).

Functions (task G2.14), in the board's rule 4 order:

- **GO annotations.** Every line of the pinned human GAF (all of it, not only the immune lines) whose extension says
  the term `occurs_in` one of the 576 cells, and that cites a PMID, gives `cell capable_of term`
  (`BioLean/Lib/Immune/CellGOFunctions.lean`): 739 statements on 48 cells (24 had no CL function), 283 papers;
  evidence items by GO code IDA 618, IMP 330, IGI 112, IPI 72, ISS 41, TAS 28, IEP 13, others 5. 418 ISS lines cite
  only a GO_REF and are left out. `capable_of` is the class-level reading (a cell of the type did it); only the exact
  cell is used, never its parent or children. These statements keep their own papers, not the definition's.
- **CL `participates_in`** (RO:0000056): 23 axioms on 22 cells, now in `functions` (weaker than capable_of).

**Cells share: 64 of 576 (11.1 percent)** (`with_all_paper`), up from 52: GO annotations add 8 cells, participates_in
4. Cells with a function: 159 (was 113); with all three, paper or not: 87. The limits now: 185 cells with a definition
paper and a marker still have no function, and 23 with all three have no definition paper, so their lineage and
markers carry none (neutrophil, B cell, dendritic cell, granulocyte, alveolar macrophage, ...).

Definition papers given as PMCID or DOI (task G2.16): CL definitions also cite papers as `PMCID:` and `DOI:` xrefs.
The script turns each into a PMID once (PMCIDs with NCBI's PMC id converter, DOIs with Europe PMC, exact DOI match)
and pins the answer in `cells_def_refs.tsv` (empty `pmid`: no PubMed record, such as a preprint). 14 of 16 refs have
one; 17 cells gain a definition paper (375 of 576 in all), 5 of them with all three. **Cells share: 69 of 576 (12.0
percent).** The other 18 with all three cite only textbooks, GO curators or web pages in their definitions.

Functions for the other cells (task G2.17). Of the 185 cells with a definition paper and a marker but no function, rule
4 sources in order: CL states no `capable_of` or `capable_of_part_of` on any of them and its axioms cite no papers (0);
human GAF lines name 3 of them by `occurs_in` but cite only a GO_REF (0); GO-CAM 0; GO's own logical definitions
(`go-plus`) name 10, but 9 as "X cell differentiation" (how the cell arises, not what it does) and the tenth, basophil,
has one human annotation (basophil chemotaxis, VEGFA, PMID 17082651); IEDB's T cell assays use broad effector cells
(CD4-positive, CD8-positive, PBMC) and reach only basophil; HPA single cell gives expression with no paper; CellMarker
2.0 gives markers and states no data licence. **MGI's mouse GAF** (`MOUSE-mod.gaf.gz`, same GO release, sha256 pinned in
the script), read as the human GAF is, gives 917 statements on 69 cells, 466 papers (IMP 793, IDA 442, IGI 220, IPI
84, others 25), and 8 of the 185 gain a function: basophil, plasma cell, B-1a, B-2, follicular and germinal center B
cells, naive CD4-positive alpha-beta T cell, CD4-positive type I NK T cell. Each is stated for the cell in a mouse
context (`inMouse cell capable_of term`, the cell refined by `in_taxon` Mus musculus) with `taxon := mouse` on every
evidence item, so `Statement.taxonConsistent` holds (a `#guard` checks all of them). **Cells share: 77 of 576 (13.4
percent); without the mouse functions 69** (`with_all_paper_no_mouse`). Column `mouse_go_functions` of
`cells_stated.tsv` counts them per cell.

Functions from the definitions' own text (task G2.17b). For the 177 cells still without a function, `def_functions.py`
has Haiku read each CL text definition and name the GO biological process it says the cell performs (160 name none),
ground it in GO (exact name or exact synonym, else a pick from 15 candidates), and check it against the abstract of
each cited paper (Europe PMC) with a quote found there word for word; Opus rechecks every quote Haiku passes and names
the species the evidence is in. Answers
are pinned in `cell_def_functions.tsv` (one row per cell: verdict, phrase, GO term, paper, quote, both checkers'
reasons); `import_cl.py` reads only that file. 6 cells are accepted, each `cell capable_of process` with that one paper
(ECO:0000304, the quote in the note); 3 of them rest on mouse evidence and are stated in a mouse context, as the MGI
functions are. The 40-cell rule 5 sample is in `cell_def_functions_reference.tsv`.
**Cells share: 83 of 576 (14.4 percent); without the mouse functions 72.** Column `def_text_functions` of
`cells_stated.tsv` counts them.

Functions through GO's logical definitions (task G2.17c). go-plus (`go-plus.json.gz`, same GO release, sha256 pinned in
`import_cl.py`) defines 273 GO terms on a G2 cell. A human GAF line annotated to such a term itself, citing a PMID,
gives `cell capable_of process` (occurs in, results in movement of, process has causal agent, has participant: the cell
does it or it happens in the cell) or `cell participates_in process` (has primary input, acts on population of:
activation, costimulation, proliferation, homeostasis). Differentiation, development and commitment terms are left out
(243 lines): they make the cell. 90 statements on 28 cells, 422 papers. None of the cells of the share gains its first
function (the 2 that would, immature B cell and mature conventional dendritic cell, have only differentiation terms);
basophil gains its first human one (chemotaxis, activation). **Cells share: 83 of 576 (14.4 percent); without the mouse
functions 73.** Column `logdef_functions` of `cells_stated.tsv` counts them.

    uv run python scripts/immunology/def_functions.py run [--sample 20 --seed 1] [--pending calls.json]
    uv run python scripts/immunology/def_functions.py fill calls.json answers.json --model haiku [--model-used ...]
    uv run python scripts/immunology/def_functions.py agree

## GO annotations stated in Lean (task G2.3)

`scripts/immunology/import_go.py` turns the GAF lines behind the genes list, and since G2.19b the immune lines of
other codes that cite a paper, into Lean (`BioLean/Lib/Immune/GO*.lean`, in the default build) and writes
`go_stated.tsv`: per process of the 662 and per gene product, how many statements name it and how many distinct papers
they cite. `go_pmid_years.tsv` pins the publication year of each of the 2,395 papers (PubMed esummary, fetched once; the issue year, so a paper online
before print can carry the next year); `--check` regenerates offline and fails
if anything differs. Anatomy labels come from UBERON v2026-06-23 (`uberon-basic.obo`, sha256 pinned in the script).

- 5,032 GAF lines (3,598 experimental) become 3,999 statements `gene product <relation> process`: involved in 3,892,
  acts upstream of or within 66, acts upstream of 36, acts upstream of with positive effect 5. Lines that give the same claim share one
  statement; each paper and GO code is one evidence item with the ECO id and kind from `biolean.evidence.lookup`.
- Context: an `occurs_in` cell type (148 statements), anatomy (65) or GO component (10) in the annotation extension
  refines the process. Other extension parts are dropped (counted once per alternative: part_of a GO process 140,
  has_input 73, and 67 others, 9 of them a second filler for one slot); dropping a conjunct only weakens the claim.
- **Processes share: 311 of 662 (47.0 percent)** since G2.19b; 290 after G2.19a, 258 (39.0 percent) before. 290 have
  a statement here naming them (258 with an experimental line); 21 more are stated with a paper only by another
  library (32 before G2.19b). The cells, Reactome and GO-CAM importers each write the
  processes they state in one shape (`process, subject, route, relation, species, papers`): `cells_processes.tsv` (a
  cell capable of or participating in it, by route: CL axiom `cl`, GO annotation `go`, `gocam`, `logdef`, `deftext`,
  `search`, `quote`, `mouse_go`), `reactome_processes.tsv` (a pathway is_a it, with its reactions' papers) and
  `gocam_processes.tsv` (a gene product involved in it). A row counts when it has a paper and its species is human or
  unstated; `go_stated.tsv`'s column `other_libraries` names the routes that count. Of the 21, 11 rest only on a CL
  axiom, whose paper is its cell's definition's (as the cells share counts them, G2.12); 10 more are stated only in a
  mouse context and wait for Dan (G2.19c). Stated here or following from an involved_in statement here on a
  descendant by is_a or part_of: 366 (55.3 percent); the derived ones are not stated (G2.19d).
- **Other evidence codes (G2.19b):** a human line on the immune branch under a non-experimental code counts when it
  cites a PubMed id other than the PAINT paper (21873635): 1,434 lines (NAS 893, TAS 425, ISS 63, IC 53). They join
  the statements above with their own GO code, ECO id and kind; 377 gene products with no experimental line are stated
  on their own (`GOAnnotationsOthers.lean`, rows `other gene products` in `go_stated.tsv`) and stay off the genes
  list. They add 21 processes: **311 of 662 (47.0 percent)**; with experimental lines only, 290.
- `import_go.py --gaps` prints the nine groups of `docs/g2-processes-route.md`: what each process lacks, cheapest
  first. It reads 18 more GAFs of the same GO release (sha256 pinned in the script), MGI's and go-plus.
- **Genes share: 1,364 of 1,364.** This is true by construction: the genes list was built from these same lines. The
  plan's bar for a gene (function, process and place, each with evidence) is stricter and is not measured here.
- **One paper:** 3,564 of the 3,999 statements (89.1 percent) cite a single paper; 115 of the 290 stated processes and
  1,042 of the 1,364 gene products rest on one paper. Task C2 (one record must not establish a claim) moves these.

## Inborn errors of immunity in Lean (task G2.9)

`scripts/immunology/import_iei.py` turns each of the 559 IUIS rows into a Lean `Row` (`BioLean/Lib/Immune/IEI*.lean`,
in the default build) of gene, OMIM disease, broken step and immune symptom, and writes `iei_stated.tsv` (one line per
row: match, diseases, Orphanet disorders, step source, steps, symptoms, distinct papers, stated) and
`iei_pmid_years.tsv` (PubMed year per paper). `--check`
regenerates offline. Sources, all pinned by sha256 in the script:

- **Rows:** the IUIS table. Its HPO columns describe tables and subtables. The cause
  `gene is causal germline mutation in disease` cites the IUIS paper (PMID 41608114).
- **Cell counts (G2.9e):** `Row.cellCounts` links the T-cell, B-cell, neutrophil and NK descriptions to the existing
  `BioLean.Immune.CL` entities. Each entry carries the workbook column and cites PMID 41608114. T, B and neutrophil
  fields retain the workbook wording when it supplies a description. NK entries come from explicit count descriptions
  in `T cell count`, `Other affected cells` and `Associated features`. The import yields 1,110 entries in 461 rows,
  including NK counts in 45 rows. The inborn-errors and cells scores continue to use their existing evidence criteria.
- **Gene symbols:** HGNC monthly archive 2026-12-01 (approved, then a unique previous symbol, then a unique alias; 13
  IUIS symbols renamed, e.g. TNFRSF6 to FAS; 2 IUIS typos unresolved, NCKAPIL and PSEN). The NCBI Gene id names the
  gene; HGNC's UniProt ids find its GO gene products.
- **Disease:** OMIM, through HPO v2026-12-09 `genes_to_disease.txt` (Mendelian links to germline diseases HPO
  annotates). The IUIS OMIM column is mostly the gene's MIM number, so each row is matched: `omim` (an IUIS OMIM id is
  a disease of this gene or of no gene) 130, `gene` (one disease) 235; of several, `name` (one shares most name words)
  25, `immune` (one has an immune phenotype in HPO) 29, `inheritance` 2. Left by OMIM: `ambiguous` 52, `conflict`
  (the one disease has another inheritance, e.g. C1R and Ehlers-Danlos) 13, `none` 73. Inheritance alone is not
  trusted: it put the TBK1 encephalitis row under frontotemporal dementia.
- **Disease, second pass (task G2.9c):** Orphadata (release of 2026-06-23, CC BY 4.0; products 1, 3 id 195, 6 and 9;
  its URLs are not versioned, so the pins fail once Orphanet replaces the files). Of the gene's Orphanet disorders
  (disease-causing germline mutation) that are immune (Orphanet's immunology classification or an immune HPO
  phenotype) and whose inheritance does not contradict IUIS's, one is picked by name words, then by the
  classification; a pick another row of the same gene also gets, or names better, is dropped (GOF and LOF rows).
  `orphanet` 34 (22 of the 65 plus 12 `none` rows): the disorder's OMIM mappings among the gene's diseases, else the
  Orphanet disorder itself. Then the fallback, `model` 27: Haiku picks from the gene's OMIM diseases and Orphanet
  disorders, or none (`pick_iei.py`, `iei_model_picks.tsv`, 43 rows, $0.05). Rule 5 sample: 18 of 20 agree with
  Opus 5.5's blind reference picks (`iei_pick_reference.tsv`, which stands where they differ: CHUK, where Haiku chose
  fetal encasement syndrome, and CLCN7). Left: `ambiguous` 7, `conflict` 9, `none` 61. 19 rows rest on an Orphanet
  disorder with no OMIM disease of the gene; 294 rows have an Orphanet id in `iei_stated.tsv` (for G2.9d).
- **Disease, third pass (task G2.9d):** `modes` 2: a merged IUIS row (AD|AR) takes one disease per inheritance when
  each has exactly one (IFNGR1: Immunodeficiency 27A and 27B; TCF3 moves here from `orphanet`, same diseases). Last,
  `susceptibility` 10: a row with no disease tries the gene's OMIM susceptibilities with an immune phenotype
  (`genes_to_disease.txt` POLYGENIC, mim2gene_medgen's tag for an OMIM phenotype in braces), by the same rules:
  herpes simplex encephalitis for TLR3, TICAM1, UNC93B1, TBK1 and SNORA31; atypical haemolytic uraemic syndrome for
  C3 GOF and CD46; fulminant viral hepatitis for IL18BP; COPA syndrome. Left: `ambiguous` 5, `conflict` 8, `none` 53.
- **Disease, fourth pass (task G2.9g, by rule):** `subtable` 13: of several candidates, the one HPO gives the IUIS
  subtable's own HPO term (or a term under it). It runs before the Orphanet and model fallbacks and agrees with 12 of
  the 14 picks it replaces; RAC2's activated row gets Immunodeficiency 73B (was an Orphanet disorder with no
  symptom) and RFX5 gets MHC class II deficiency 3 (was Orphanet's MHC class II deficiency). A pick another row of the
  gene shares is dropped: both IKZF2 rows (the model's picks stand) and TRAF3's herpes simplex encephalitis row,
  whose disease (OMIM 614849, herpes simplex encephalitis in HPO) IUIS's own OMIM column gives its
  haploinsufficiency row (HPO puts autoimmunity on OMIM 621096). `modes` among the best name matches: CLCN7's AD|AR
  osteopetrosis. Last, `mondo` 2: MONDO v2026-12-01's gene links (`has material basis in germline mutation in`),
  through OMIM equivalents with an immune phenotype, for genes HPO's `genes_to_disease.txt` links to nothing: PSMB10's
  two rows. Rule 4, not useful: most new IUIS genes (ATG4A, CRACR2A, ERN1, GINS4, IRAK1) have no MONDO disease
  either; MONDO diseases with no OMIM equivalent (TNFSF13, SH2B3, POLR3A) have no HPO annotations; Orphadata had no
  release after 2026-06-23 on 2026-12-12. The 11 rows with no gene can match no step whatever their disease.
  Left: `ambiguous` 4, `conflict` 8, `none` 51.
- **Symptom:** HPO `phenotype.hpoa` annotations of the disease under Abnormality of the immune system (HP:0002715) or,
  since G2.9d, Abnormality of multiple cell lineages in the bone marrow (HP:0012145: pancytopenia, aplastic anaemia,
  bone marrow hypocellularity; IUIS's Table 9, bone marrow failure, which takes the white cell lineages with it; HPO
  files it under blood alone), manual evidence (PCS, TAS) with a PMID: `disease has phenotype term`, 3,478 statements
  on 417 diseases. Left out, of the 486 matched diseases' symptom annotations: automatic (IEA) 393, OMIM-only
  references 253. Disease matching keeps HP:0002715 alone.
- **Symptom, fallback (task G2.9d):** a row HPO gives no symptom with a paper takes Orphanet's own HPO annotations of
  its Orphanet disorders (Orphadata product 4, same release; frequency "Excluded (0%)" left out): 19 rows. HPO's copy
  of these cites Orphanet only (G2.9c), but product 4 lists, per disorder, the papers its annotation set was curated
  from (2,959 of 4,357 disorders; book ids such as NBK1430 and PMIDs PubMed does not know are left out). The list is
  per disorder, not per term, so every paper is attached to every term (evidence `ORPHA`, ECO:0000304), as G2.12
  attaches a CL definition's papers; whether each paper says each term is G2.7's question. `iei_stated.tsv`
  `symptom_source` marks the rows (hpo, orphanet).
- **Symptom, second fallback (task G2.9j):** a row with neither takes the immune HPO terms a GeneReviews chapter states
  of its OMIM disease. G2.9f's rows (an OMIM disease, no symptom with a paper) are 55; NCBI's map from OMIM to
  GeneReviews (`NBKid_shortname_OMIM.txt`, pinned) gives a chapter for 14 of them (13 diseases, 6 chapters); 6 more
  have a chapter only for their gene, on another disorder (not checked). Candidates are the disease's immune HPO
  annotations left out above (IEA, OMIM-only) and the IUIS row's own HPO terms below the immune root: 48 pairs.
  `scripts/immunology/genereviews.py` gives Haiku the chapter's summary, Clinical Description and phenotype
  correlation sections (NCBI's GeneReviews text archive, `gene_NBK1116.tar.gz`, pinned) and asks, term by term,
  whether the text states it of this disease, with a quote that must be in one paragraph word for word; Opus rechecks
  every found quote strictly. Through subagents (C13's route; no `claude -p`). 12 accepted on 8 diseases, 9 rows; Opus
  rejected 5 of 17 (a grading-table row offered as neutropenia, "MDS or AML" as leukemia, "persistent or intermittent"
  as persistent neutropenia). Evidence `GR`: the chapter's PubMed id, ECO:0000304, its last update as the year (PubMed
  dates every chapter 1993), the quote in the note. All 12 rest on statements about the chapter's whole disorder (Fanconi
  anemia, dyskeratosis congenita and telomere biology disorders, PTEN hamartoma tumour syndrome, C3 glomerulopathy,
  Shwachman-Diamond syndrome), which the chapters make for every genetic type they cover. Pinned in
  `iei_genereviews.tsv` (one row per disease and term: verdict, scope, quote, both checkers' reasons).
- **Symptom, third fallback (task G2.9f):** a row with none of these takes one immune HPO term of its OMIM disease from a
  paper. 44 rows (G2.9f's 46 less G2.13e's two inheritance conflicts). `scripts/immunology/symptom_papers.py` lists each
  row's candidate terms (as G2.9j) and its seed papers: the PMIDs HPO cites for any annotation of the disease and those
  its UniProt disease note cites (ECO:0000269), 119 in all. Opus subagents picked one term per row from the candidates
  and seed abstracts, or from the immune terms when none fitted (`iei_symptom_picks.tsv`, with the reason). Each pair
  is a link for the G3.5 search (`scripts/evidence/link_evidence.py`, `iei_symptom_links.json`): seeds first, Europe
  PMC when they give fewer than 2 sound papers; Haiku writes queries, proposes quotes and marks them; Opus rechecks
  every quote Haiku marks sound (`check --checker-model opus`); all through subagents (C13b's pending route). Marks in
  `symptom_papers/haiku` and `symptom_papers/opus`; the rechecked quotes pinned in `iei_symptom_papers.tsv`. Evidence
  `EP` (a study of patients, ECO:0000180) or `EPR` (an author statement, ECO:0000304: a review, or a cell or animal
  paper stating the patients' feature as background), one per paper, the year Europe PMC gives, the quote in the note.
- **Step:** reused, not redefined: the row's `steps` are `BioLean.Immune.GO.gene_UniProtKB_...statements`, the gene's
  experimental GO immune annotations from task G2.3 (262 rows; since G2.19b these statements also carry the gene's
  immune lines of other codes that cite a paper). A gene with none takes its other experimental GO
  process annotations (task G2.9b, 223 rows, 2 of them RNA genes since G2.13b): the same GAF and filter without the
  immune branch, stated the same way as `GO.other_UniProtKB_...` (`IEISteps*.lean`; 217 gene products, 1,146
  statements, 835 papers). Their new terms and
  makers are in `IEIStepTerms.lean` in the GO namespace, so each term is one constant. A step is "a GO process this
  gene acts in", not the one step the disease breaks; for the 221 it is not an immune process (ACTB: actin
  filament organisation).
- **Step, fallback (task G2.13):** a gene with no experimental GO process at all takes UniProt's Function note
  (UniProtKB 2026_04, reviewed entries, REST API; pinned as fetched in `iei_uniprot.tsv`): each text block that cites
  a PubMed paper with experimental evidence (ECO:0000269) is `protein enables (RO:0002327) function`, the function a
  local entity (`UniProtKB:<accession>#function<n>`) labelled with the block's text, one evidence item (`UP`) per paper
  (`IEIUniProt.lean`, GO namespace). A block citing only "by similarity" (ECO:0000250) or nothing is left out: RAG2,
  FANCA, FANCF, IL21R, TNFRSF9 and 14 more genes. 34 of the 59 step-less rows gain a step (33 proteins, 35 text
  blocks, 73 papers); 25 do not (20 rows of 19 genes with no cited Function note, and 5 RNA genes: RMRP, RNU4ATAC,
  RNU7-1, SNORA31, TERC).
  The step is "what UniProt says the protein does", free text, not a GO term.
- **Steps for the last 25 (task G2.13b), rule 4 first.** RNA genes: GO's RNAcentral annotations (UniProt-GOA
  `goa_human_rna.gaf.249`, 2026-11-30, pinned) give experimental processes for TERC (telomere maintenance via
  telomerase and 2 more; IDA, IMP) and RMRP (3, IDA), stated as `GO.other_RNAcentral_...` like a miRNA in G2.3 (a
  chemical). The GO release's own GAF has RMRP's lines but not TERC's. RNU4ATAC and SNORA31 have only automatic (IEA)
  lines; RNU7-1 has none. Proteins: a protein with no step of the kinds above takes the human reactions Reactome
  release 98 lists it in (`UniProt2ReactomeReactions.txt`), Reactome's own curation (TAS) only, never a reaction
  inferred from another species (IEA), and only those citing a paper (`ReactionPMIDS.txt`): `protein participates in
  (RO:0000056) reaction`, one evidence item (`RX`, ECO:0000304) per paper (`IEIReactome.lean`). 11 of the 19 proteins
  have such reactions (40 reactions, 108 papers): ALPI, FANCA, FANCF, IL21R, LPIN2, PSMB10, RAG2, RHBDF2, SRP19,
  TNFRSF9, VPS45. The other 8 (FAT4, GIMAP6, MAP1LC3B2, PAX1, SAMD9L, SASH3, SP110, ZBTB24) are in no Reactome reaction
  with a paper. A Reactome step is "a reaction the protein takes part in", not the one the disease breaks.
- **Steps from papers (task G2.13d).** The last 9 step-less rows with a symptom (FAT4, PAX1, SAMD9L, SASH3, SP110,
  ZBTB24, RNU4ATAC, RNU7-1, SNORA31) take one GO process each from papers, checked with the G3.5 checker
  (`scripts/evidence/link_evidence.py`, links in `data/evidence/iei_step_links.json`): the case reports UniProt's disease
  note (or HPO, for the RNA genes) cites are read first, then Europe PMC is searched. Haiku proposes and checks the
  quotes (`data/evidence/iei-steps/`), Opus rechecks every quote Haiku marks sound (`data/evidence/iei-steps-opus/`);
  `scripts/immunology/paper_steps.py` pins the quotes both passed in `iei_paper_steps.tsv` (28 quotes, 25 papers).
  Stated as GO states its own, `product involved in (RO:0002331) process` (`IEIPaperSteps.lean`, `GO.paper_...`), one
  evidence item per paper carrying the quote: `PS` (ECO:0000006) for a human, animal or cell study, `PSR`
  (ECO:0000304) for a review. Used only for a product with none of the step sources above.
- **UniProt disease notes (G2.13, G2.13c):** `iei_uniprot.tsv` holds the "Involvement in disease" notes for the
  rows' proteins (491), with MIM ids and ECO:0000269 papers. A cited note names the matched disease for 473 of the
  482 rows with an OMIM disease (`iei_stated.tsv` `uniprot_disease_papers`). For an unresolved row, `uniprot`
  requires a correspondence checked against a paper (`iei_uniprot_matches.tsv`), agreement with IUIS inheritance
  and a cited note naming the gene's OMIM disease. A conflict needs a sole OMIM candidate and contributes a disease
  link only. IL1R1 CRMO3 and recessive STING1 SAVI gain links. The ambiguous ZAP70 hypomorphic GOF row gains
  OMIM:617006 and five HPO phenotypes from the case report (PMID 26783323).

**Inborn-errors share: 466 of 559 (83.4 percent)** have a step and an immune symptom, each with a paper (checked by
the kernel, `IEI.with_paper`). Beside it: 540 rows with a step (19 without: 2 whose gene has none of the step
sources above and no symptom, GIMAP6 and MAP1LC3B2, 2 unresolved symbols, 15 with no single gene);
467 with a symptom (411 from HPO, 18 from Orphanet, 9 from GeneReviews, 29 from checked papers), 92 without. The symptom
layer still caps the share. Before G2.9f: 438 (G2.13d), 429 (G2.9j), 420 (G2.13c), 419 (G2.13b), 409 (G2.13), 381 (G2.9g),
379 (G2.9d), 344 (G2.9c), 314 (G2.9b), 176 (G2.9).

## A sixth list: signals between cells

Checked 2026-12-11. No source says which cell sends a signal and which cell answers; every source is
a list of ligand and receptor molecule pairs, and tools infer the cells from expression data.

- Reactome's Cytokine Signaling in Immune system (831 reaction-like events) is already inside the reactions list.
- CellPhoneDB v5.0.0 (2023-10-31): 2,911 curated interactions, 1,042 with a PMID; about 160 to 350
  cytokine and chemokine pairs. Pinnable; the data repository states no licence.
- OmniPath ligand-receptor (6,658 human pairs, 5,064 with references): a live server, no release
  to pin. CellChatDB: GPL-3.0, R data only. Guide to Pharmacology now needs an API key.
  ImmuneXpresso: offline, text-mined, no PMIDs.

Verdict: not worth a sixth headline list now. If wanted later, a narrow list of about 300 CellPhoneDB
cytokine and chemokine pairs with PMIDs, checked against `genes.tsv`, after its licence is confirmed.

## Reactome probe (task G2.6)

`reactome_probe_sample.tsv` is 100 of the 1,917 reactions, drawn with seed 20261212, each read in full from
Reactome release 98 and marked `full`, `loss` or `none`: can today's Lean core state it? `lost` names what is
dropped; `plain` is `yes` when UniProt and ChEBI ids alone suffice; the `gocam_*` columns say what Reactome's GO-CAM
export keeps of the same reaction. `reactome_probe_summary.json` holds the counts. Regenerate with

    uv run python scripts/immunology/probe_reactome.py           # about 10 minutes the first time, then cached
    uv run python scripts/immunology/probe_reactome.py --check   # offline, from the cache

Result: 27 in full, 73 with loss, 0 not at all; 95 cite a paper. Reasoning, the nine reactions written out in
`BioLean/Examples/ReactomeProbe.lean`, and the choice of import route: `docs/g2-reactome-probe.md`.

## Reactome reactions stated in Lean (task G2.8)

`scripts/immunology/import_reactome.py` imports all 1,917 reactions of `reactions.tsv` from Reactome's BioPAX file
(release 98, sha256 pinned) and `ReactionPMIDS.txt` into `BioLean/Lib/Immune/Reactome*.lean` (12 reaction modules of
at most 5,000 statements, 4 entity modules, terms, helpers and the index `Reactome.lean`; in the default build).

    uv run python scripts/immunology/import_reactome.py           # BioPAX 165 MB, about 2 minutes the first time
    uv run python scripts/immunology/import_reactome.py --check   # offline, from the cache and the pinned flags

- `reactome_stated.tsv`: per reaction, statements, papers and their source (own, or inferred from another
  species' reaction), verdict (full, loss, none) and what is lost.
- `reactome_service.json`: the content-service flags BioPAX drops (reaction compartment, candidate members,
  "required" regulation, inferred-from and its papers, polymer class), fetched once and pinned.
- `reactome_biopax_sample.tsv`: the probe's 100 rebuilt from BioPAX alone; per-column agreement is in
  `reactome_import_summary.json`.

**Reactions share: 1,894 of 1,917 (98.8 percent)** stated with a paper; 1,788 (93.3 percent) with the
reaction's own human papers only; 505 (26.3 percent) stated in full. `docs/g2-reactome-import.md`.

## GO-CAM models in Lean (task G2.5)

`scripts/immunology/import_gocam.py` lifts the asserted edges of human GO-CAM models to class-level Lean statements
(`BioLean/Lib/Immune/GOCAM*.lean`, in the default build) and writes `gocam_models.tsv` (one line per model: origin,
title, edges, PMID references, statements before merging, those with a paper) and `gocam_pmid_years.tsv`. Source: the
GO-CAM archive of GO release 2026-08-05 (`products/json/noctua-models-json.tgz`, 100 MB, sha256 pinned). `--check`
regenerates offline.

    uv run python scripts/immunology/import_gocam.py

- **Models:** 53,912 in the archive; 2,175 in production with taxon human; 1,165 of these name an item of the G2 lists
  (a cell, process or gene product): curated 1,071, Reactome-derived 73, SynGO 19, MGI 2.
- **Reactome-derived models cite no paper:** all 280 production human Reactome models (73 of those used) cite only
  `Reactome:` ids, so none of their 6,889 statements is kept; G2.8 imports Reactome from BioPAX instead. 10 of 1,708
  curated human models cite no PMID either.
- **Edges to statements** (the script's docstring has the rules): `P enables MF`, `P involved_in BP`, `P enables MF` in
  the context of its component, cell and anatomy (`Entity.inCtx`) or with its input or output (`Entity.refine`),
  `P has a +/- effect on the activity of Q`, `complex has_part P`. Each statement keeps each edge's evidence items: ECO
  class (kind from `biolean.evidence.lookup`), reference and model. 
- **Every statement cites a paper:** of 33,542 asserted edges, 20,107 are compiled with a paper, 8,382 have none (most
  of them Reactome's) and 5,053 are left out by relation (BP part_of BP 1,472, provides input for 480, enabled by a
  mouse gene 370, ...). 11,023 statements after merging, 3,178 papers, in 3 modules of at most 5,000; each module
  proves its count and that every statement has a nonzero PMID. One PMID PubMed does not know (248628414) is not a paper.
- **Pilot I5** (`GOCAMPilot.lean`, the T cell receptor signalling model `gomodel:685de18700002961` on its own): 63
  edges, 52 compiled, 1 with only a GO_REF, 10 part_of edges used as context; 40 statements.
- **Cells (task G2.17):** an activity or process that occurs_in a G2 cell, directly or through part_of, gives
  `cell capable_of term` (`import_cl.py` adds them, `gocam_functions` in `cells_stated.tsv`): 132 statements on 22
  cells. Only one cell gains a first function (resting double-positive thymocyte, no marker); none of the 173 cells
  with a definition paper and a marker but no function gains one. **Cells share stays 64 of 576.**

## HuBMAP ASCT+B markers (task G2.16c)

`scripts/immunology/import_asctb.py` reads HuBMAP's ASCT+B tables of the immune organs (CC BY 4.0; versions and sha256
pinned in the script) and writes `asctb_markers.tsv` (one row per cell, HGNC gene and table: marker type, the PMIDs the
rows cite, their species, refs with no PubMed record) and `asctb_refs.tsv` (each reference: PMID or empty, year, species
from MeSH). `import_cl.py` states each marker with a PMID as `cell expresses gene` (`BioLean/Lib/Immune/CellMarkers.lean`).

## Checked quotes for the cells with no definition paper (task G2.16b)

`scripts/immunology/cell_quotes.py links` writes `cell_quote_links.json`: for each cell with lineage, a marker and a
function in CL but no definition paper, one statement for the G3.5 evidence search in cell mode
(`scripts/evidence/link_evidence.py`, `"kind": "cell"`): its is_a parents, and where no marker or function has a paper,
its CL markers or functions (any one object will do), seeded with the papers already here (kin's definition papers, CL
comment PMIDs, HuBMAP row papers, GO function papers). Haiku's marks are in `data/evidence/immune_cells/`, Opus's recheck
of every quote Haiku marked sound in `data/evidence/immune_cells-opus/`. `cell_quotes.py pin` writes `cell_quotes.tsv`:
the quotes both mark sound, with the object, the paper and the species of the cells the quote is about. `import_cl.py`
states each as the cell's CL statement with that paper (`BioLean/Lib/Immune/CellQuotes.lean`); mouse quotes in a mouse
context.

Second round, reviews only (task G2.16d): `cell_quotes.py reviews` writes `cell_quote_review_links.json`, the is_a
statements the first round left without a stated quote, unseeded and with every Europe PMC query ANDed with
`PUB_TYPE:review` (the links file's `query_filter`), read at up to 48 papers a statement. Haiku's marks are in
`data/evidence/immune_cells-reviews/`, Opus's recheck in `data/evidence/immune_cells-reviews-opus/`; `pin` reads both
rounds.
