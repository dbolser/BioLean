## 2026-12-22 (bug-study-type-other: study type `other` gets its own evidence kind, `.other`, weighed 1/2 not 3/5)

- **The checker's study type `other` now renders as `EvidenceKind.other` (weight 1/2, the weakest primary design), not
  as `.review` (3/5).** `other` holds what the checker could not place: in silico and pharmacokinetic models, cell-free
  assays, case reports, guidelines and Delphi panels, trial designs, bibliometrics. None of these is a review, and most
  are weaker than one. A new kind, rather than an existing one, because none of the existing kinds is true of all of
  them (`.inVitro` is wrong for a case report, `.observational` for a cell-free assay).
- **114 evidence items in 43 rendered files change kind; nothing else in them changes.** All 87 files that
  `link_evidence.py` renders were rendered again from their marks and links, no model call; under the old mapping each
  of the 87 came out byte for byte as committed, so the new files differ from the old only by the mapping. Program 12's
  `Stress/Parkinsons/Statements.lean` (from `parkinsons_render.py`) changes one item.
- **100 statements lose some belief; 9 fall from established to unsupported**, each a 2-paper statement at or just
  above the 0.8 bar: colorectal fruquintinib to angiogenic remodelling and adenoma-carcinoma sequence to tenesmus, COPD
  mucus hypersecretion to cough, cystinosis lysosomal cystine to corneal crystals, hemophilia A simoctocog alfa,
  phenylketonuria PAH variant burden to low PAH level, RA nabumetone to arthralgia, type 2 diabetes nateglinide to
  insulin secretion, Parkinson's cabergoline to dopaminergic transmission (0.80 to 0.75). Parkinson's circuit to postural
  instability goes 5/6 to 9/11, still established; its chain from vesicle transport goes 0.195 to 0.191.
- **G3 does not move:** it counts sound quotes, not belief, so `docs/g3-figures.md` regenerates unchanged. Parkinson's
  verdict read-out goes from 75 established and 60 unsupported to 74 and 61.
- The 279 sound `other` quotes across all marks folders (57 in 16 folders when the bug was filed) are mixed enough that
  a finer split (model, cell-free, case report, guideline) would need the checker asked again.
