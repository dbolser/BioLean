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
  rows have none. `hpo` joins the HPO ids IUIS gives. iuis.org refuses scripts; the file is fetched
  from IUIS's own storage, and its sha256 is pinned. No licence is stated in the file.

## The cells in Lean (G2.2)

`cells_stated.tsv` counts, per cell, the statements imported into `BioLean/Lib/Immune/Cells.lean` from
the Cell Ontology's own axioms on that cell: `lineage` (is_a, develops_from), `markers` (has, lacks,
high or low plasma membrane part; expresses) and `functions` (capable_of). Regenerate both, and print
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
576 (9.0 percent)** have lineage, a marker and a function, each with a paper (`with_all_paper`, checked by
the kernel). Functions are the limit: only 87 of the 358 cells with a paper have one. A definition's paper
supports the definition as a whole; whether it supports each statement is not checked (task G2.7).

## GO annotations stated in Lean (task G2.3)

`scripts/immunology/import_go.py` turns the GAF lines behind the genes list into Lean
(`BioLean/Lib/Immune/GO*.lean`, in the default build) and writes `go_stated.tsv`: per process of the 662 and per gene
product of the 1,364, how many statements name it and how many distinct papers they cite. `go_pmid_years.tsv` pins the
publication year of each of the 1,784 papers (PubMed esummary, fetched once; the issue year, so a paper online
before print can carry the next year); `--check` regenerates offline and fails
if anything differs. Anatomy labels come from UBERON v2026-06-23 (`uberon-basic.obo`, sha256 pinned in the script).

- 3,598 GAF lines become 2,856 statements `gene product <relation> process`: involved in 2,756, acts upstream of or
  within 65, acts upstream of 30, acts upstream of with positive effect 5. Lines that give the same claim share one
  statement; each paper and GO code is one evidence item with the ECO id and kind from `biolean.evidence.lookup`.
- Context: an `occurs_in` cell type (139 statements), anatomy (59) or GO component (8) in the annotation extension
  refines the process. Other extension parts are dropped (counted once per alternative: part_of a GO process 120,
  has_input 69, and 64 others, 9 of them a second filler for one slot); dropping a conjunct only weakens the claim.
- **Processes share: 258 of 662 (39.0 percent)** have a statement naming them. Another 88 follow from an involved_in
  statement on a descendant by is_a or part_of (346, 52.3 percent), but are not stated.
- **Genes share: 1,364 of 1,364.** This is true by construction: the genes list was built from these same lines. The
  plan's bar for a gene (function, process and place, each with evidence) is stricter and is not measured here.
- **One paper:** 2,556 of the 2,856 statements (89.5 percent) cite a single paper; 108 of the 258 stated processes and
  857 of the 1,364 gene products rest on one paper. Task C2 (one record must not establish a claim) moves these.

## Inborn errors of immunity in Lean (task G2.9)

`scripts/immunology/import_iei.py` turns each of the 559 IUIS rows into a Lean `Row` (`BioLean/Lib/Immune/IEI*.lean`,
in the default build) of gene, OMIM disease, broken step and immune symptom, and writes `iei_stated.tsv` (one line per
row: match, step source, steps, symptoms, distinct papers, stated) and `iei_pmid_years.tsv` (1,395 papers, PubMed
year). `--check`
regenerates offline. Sources, all pinned by sha256 in the script:

- **Rows:** the IUIS table. It cites no paper per row and gives no symptoms per disease (its HPO columns are one term
  per IUIS table), so the cause `gene is causal germline mutation in disease` cites the IUIS paper (PMID 41608114).
- **Gene symbols:** HGNC monthly archive 2026-12-01 (approved, then a unique previous symbol, then a unique alias; 13
  IUIS symbols renamed, e.g. TNFRSF6 to FAS; 2 IUIS typos unresolved, NCKAPIL and PSEN). The NCBI Gene id names the
  gene; HGNC's UniProt ids find its GO gene products.
- **Disease:** OMIM, through HPO v2026-12-09 `genes_to_disease.txt` (Mendelian links to germline diseases HPO
  annotates). The IUIS OMIM column is mostly the gene's MIM number, so each row is matched: `omim` (an IUIS OMIM id is
  a disease of this gene or of no gene) 130, `gene` (one disease) 235; of several, `name` (one shares most name words)
  25, `immune` (one has an immune phenotype in HPO) 29, `inheritance` 2. Unmatched: `ambiguous` 52, `conflict` (the
  one disease has another inheritance, e.g. C1R and Ehlers-Danlos) 13, `none` 73. Inheritance alone is not trusted:
  it put the TBK1 encephalitis row under frontotemporal dementia.
- **Symptom:** HPO `phenotype.hpoa` annotations of the disease under Abnormality of the immune system (HP:0002715),
  manual evidence (PCS, TAS) with a PMID: `disease has phenotype term`, 2,874 statements on 343 diseases. Left out, of
  the 412 matched diseases' immune annotations: automatic (IEA) 343, OMIM-only references 208.
- **Step:** reused, not redefined: the row's `steps` are `BioLean.Immune.GO.gene_UniProtKB_...statements`, the gene's
  experimental GO immune annotations from task G2.3 (262 rows). A gene with none takes its other experimental GO
  process annotations (task G2.9b, 221 rows): the same GAF and filter without the immune branch, stated the same way
  as `GO.other_UniProtKB_...` (`IEISteps*.lean`; 215 proteins, 1,140 statements, 835 papers). Their new terms and
  makers are in `IEIStepTerms.lean` in the GO namespace, so each term is one constant. A step is "a GO process this
  gene acts in", not the one step the disease breaks; for the 221 it is not an immune process (ACTB: actin
  filament organisation).

**Inborn-errors share: 314 of 559 (56.2 percent)** have a step and an immune symptom, each with a paper (checked by
the kernel, `IEI.with_paper`): 176 with an immune step, 138 with another GO process step. Beside it: 483 rows with a
step (76 without: 59 whose gene has no experimental GO process annotation at all, 2 unresolved symbols, 15 with no
single gene); 351 with a symptom (138 rows have no OMIM disease; 70 have one with no immune HPO annotation citing a
paper). The symptom layer now caps the share. 56 of the 221 other-step rows rest their steps on one paper.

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
