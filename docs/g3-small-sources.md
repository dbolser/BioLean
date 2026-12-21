# Small diseases: which can have all four checklists (G3.40)

G3 counts a small disease only when all four outside checklists are imported (symptoms, genes, treatments, steps)
and its lowest share is at least 90 percent. Of the 100 small diseases, 21 have checklists. This page says why the
other 79 have none, and what could replace them.

Data: `data/diseases/small_sources.tsv` (every small disease) and `data/diseases/small_swap_pool.tsv` (diseases
that could replace them), both written by `uv run python scripts/diseases/small_sources.py`. The script runs
`build_disease_data.py`'s four imports for each disease with nothing written.

## Why 79 have no checklist

`build_disease_data.py` writes a small disease's checklists only when ChEMBL has an approved drug for it (G3.12b).
None of the 79 has one, so none has a checklist. The other three sources are mostly there:

| source | of the 79 |
|---|---|
| symptoms (HPO annotations; DisMech phenotypes where HPO has none) | 79 (77 HPO, 2 DisMech) |
| genes (GenCC or ClinGen Definitive or Strong; else Open Targets at 0.7) | 71 (70 Mendelian, 1 Open Targets) |
| steps (a DisMech file named for the disease) | 67 |
| treatments (ChEMBL approved indication) | 0 |

60 of the 79 have the other three. 7 of the 79 already have a compiled DisMech skeleton (Netherton,
cartilage-hair hypoplasia, Schimke, Chediak-Higashi, Sotos, Smith-Lemli-Opitz, Mowat-Wilson); they cannot count
for want of a treatment checklist.

Missing more than treatments:

- no gene (7, all inborn errors of immunity): selective IgM deficiency, Good syndrome, immunodeficiency 61,
  common variable immunodeficiency 4, mannose-binding lectin deficiency, A20 haploinsufficiency, AIOLOS
  haploinsufficiency.
- no DisMech file (11): hyper-IgE syndrome 1 (STAT3), STAT1 gain of function, Bruton agammaglobulinemia,
  Aicardi-Goutières 1, 7 and 9, trichohepatoenteric syndrome 1, ectodermal dysplasia with immunodeficiency 1,
  Hermansky-Pudlak 2, hereditary HLH, red-green colour blindness.
- no gene and no DisMech file: lactose intolerance.

### Other treatment routes tried, none usable

- ChEMBL indications on a MONDO subtype's MeSH ids: none for any of the 79.
- ChEMBL indications whose `efo_id` is the disease's own MONDO id or an Orphanet id of it or a subtype: none.
- Drugs filed on a MONDO parent (up to two levels up): these are broad classes, for example bivalirudin and diltiazem
  for every "syndromic disease", alpha-1 proteinase inhibitor for every "hereditary disease". Not usable as a rule.
- ChEMBL does hold a few real drugs for these diseases, filed too high: leniolisib (approved for activated PI3K-delta
  syndrome) on "primary immunodeficiency diseases" (MONDO:0003778, every inborn error of immunity), and emapalumab
  (approved for primary HLH) on hemophagocytic syndrome (MONDO:0015540, the parent of hereditary HLH). A hand row
  could add these; a rule could not.

Most of the 79 are rare syndromes with no approved drug: their honest treatment list is empty.

## What could replace them (D3)

D3 swapped 8 diseases that can never have all four for the next single-gene diseases with a DisMech file whose four
checklists are all imported. Applying that rule to the 79: of 1,535 single-gene diseases off the lists with a
DisMech file named for them, 21 have an approved drug, and all 21 have all four checklists
(`small_swap_pool.tsv`). None is under MONDO's inborn-error-of-immunity class (MONDO:0003778, which the small list
draws its 50 from), but four are inborn errors of immunity as IUIS counts them: severe combined immunodeficiency
(a grouping), familial Mediterranean fever, mevalonate kinase deficiency and, in the wider scan below, hereditary
angioedema. Several are single-gene only by a GenCC quirk
(osteoporosis on WNT11, cerebral palsy on FBXO31, severe combined immunodeficiency on NUDCD3, mucopolysaccharidosis
on ARSK, congenital hypothyroidism on SLC26A7, osteopetrosis on RASGRP2).

Widening the rule to diseases with a DisMech file and no single Mendelian gene (none, or several) adds 92 more with
all four (a scan of 1,703, not kept as data). Most are common diseases whose genes come from Open Targets
(psoriasis, gout, heart failure, COVID-19); about 15 are rare inherited diseases that would suit the small list
(erythropoietic protoporphyria, homocystinuria, urea cycle disorder, propionic acidemia, Niemann-Pick type C,
hereditary angioedema, congenital adrenal hyperplasia, junctional epidermolysis bullosa, Leber hereditary optic
neuropathy, malignant hyperthermia, familial partial lipodystrophy, autosomal dominant polycystic kidney disease,
hypertrophic cardiomyopathy, Wilms tumour, Lennox-Gastaut syndrome).

So D3's rule can replace at most 21 of the 79 (about 36 with the rare multi-gene diseases); the rest would need
common diseases, or a rule change for diseases with no approved drug. Either way at most 4 of the 48 inborn errors of immunity
without a checklist can be replaced by another inborn error of immunity.

## Choices (Blocked on Dan, G3.40-d)

- (a) Swap under D3 as written: replace the 79 with pool diseases. At most 21 single-gene ones (about 36 with the
  rare multi-gene ones); the IEI share of the list falls from 50 to about 6.
- (b) Change the bar for a small disease that ChEMBL gives no approved drug: mark its treatments checklist "none
  approved" and take the lowest share over the other three. 60 of the 79 could then count. Two hand rows would
  add the real drugs ChEMBL files too high (leniolisib for activated PI3K-delta syndrome, emapalumab for hereditary
  HLH, which has no DisMech file).
- (c) Both: (b) for the list, and swap under D3 only the 19 that lack a gene or a DisMech file (they cannot reach
  three of four either way) for the best 19 of the pool.

Recommendation: (c). It keeps most of the inborn errors of immunity that G2 shares (17 of the 19 it swaps are IEIs, so the
list keeps 33 of 50, about 37 with the 4 immune replacements, against about 6 under (a)), it says what is true of rare
diseases (no approved drug), and it swaps only diseases that cannot count under any rule. The risk in (b) is
ChEMBL missing a drug that is approved; the two found by hand show it happens, so a "none approved" checklist
should name the ChEMBL release it was read from.

No checklist or skeleton was imported in G3.40: no small disease without a checklist has all four sources, so the
first batch the task asked for is empty until one of these is chosen.

## Note on the sources

The survey reads the GenCC and ClinGen exports as downloaded on 2026-12-21, not the 2026-12-13 exports the
pinned lists were built from (neither source keeps old exports). The 21 checklists already on disk agree with it.
