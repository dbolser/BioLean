# Decision Programs & Stress Suites

Each program isolates one open design question in BioLean's formal system, defines concrete options, and evaluates a sourced stress set against the Lean core. Full formal rules and proposed extensions are documented in [`../formal-system.md`](../formal-system.md); current open rulings and tech-tree dependencies are browsable on the **[BioLean Dashboard](https://dbolser.github.io/BioLean/#decisions)**.

## Scope & Core Baseline

- **Programs 01–11b (1,075 stress cases):** Evaluated against the core prior to `2026-12-08` (`323 PASS`, `190 FAIL`, `444 SILENT`, `118 INEXPRESSIBLE`). Most `SILENT` cases come from Program 04 (seeded ontology/annotation errors where silence beats deriving a falsehood).
- **Post-2026-12-08 additions:** Pull request #1 added `Target.disease`, `Kind.variant`, and signed chaining through processes and phenotypes (`viaProcess`, `viaPhenotype`), resolving the chaining gaps noted in Programs 02b and 12; `PR #104` added `ProteinForm` (`D11`).
- **Program 11 & 11b (Attacks vs. Expiration Dates):** Rather than attaching arbitrary withdrawal dates to `Evidence` (rejected `2026-11-14`), Program 11 prototyped statement-on-statement attacks (`BioLean/Proto/Attack.lean`), scoring `94 PASS / 29 FAIL / 38 SILENT / 8 INEXPRESSIBLE` on 169 historical cases. Program 11b tested four attack-rule variants (`BioLean/Proto/AttackRules.lean`) without net improvement; because undercuts zero out support without adding disbelief, Slater's 1953 chemical intermediate remains unrefuted.
- **Program 12 (Disease Pathophysiology):** Executed on `2026-12-09` on Parkinson's disease (verifying 25/62 DisMech quotes and deriving multi-step chains in `BioLean/Stress/Parkinsons.lean`), directly launching the **Goal G3** disease formalization pipeline (`docs/g3-joins.md`).

## Verdict Key

| Verdict | Meaning |
|---|---|
| `PASS` | Core derives the expected biological conclusion |
| `FAIL` | Core derives an incorrect conclusion |
| `SILENT` | Core makes no derivation where one is expected |
| `INEXPR.` | Claim cannot be expressed in the core schema |

## Program Matrix

| Program | Question | PASS | FAIL | SILENT | INEXPR. | Key Finding |
|---|---|---:|---:|---:|---:|---|
| [01](01-universals-and-descent.md) | How do species instances generalise to universals? | 4* | 6* | 22* | — | False universals stem from dropped context and free narrowing, not `generalize`. |
| [01b](01b-descent-sketch.md) | Does common-descent inheritance hold up on real losses? | 19 | 7 | 43 | 16 | Works only if clade-specific loss defeats broader generalisation (non-monotone `01b-r`). |
| [02b](02b-feedback-loops.md) | What breaks when feedback loops meet textbook chains? | 15 | 15 | 14 | 12 | `Claim.homeostasis` names loops; unsigned chaining across regulators still needs loop-sign guards. |
| [03](03-rivals-and-hypotheses.md) | How should mutually exclusive rival hypotheses fuse? | 10 | 14 | 14 | 3 | Entering each paper once cuts `FAIL` from 14 to 1 with zero core changes (`Rivalry.lean`). |
| [04](04-annotation-errors.md) | How many bad ontology/GAF annotations do type guards catch? | 65 | 0 | 231 | 3 | Core stays silent rather than wrong; external GO taxon lints catch ~42 real errors cheaply. |
| [05](05-grade-terms.md) | How to represent paraphyletic grades (*prokaryote*, *protist*, *invertebrate*)? | 9 | 11 | 18 | 9 | GO union classes recover bacteria + archaea as data; *protist* and *invertebrate* have no ontology class. |
| [06](06-opposition.md) | Should `opposes` be a primitive relation? | 26 | 4 | 13 | 4 | No: sign-flipping on `opposes` is wrong in 20/35 cases; keep explicit signed effects. |
| [07](07-triviality-threshold.md) | Where to cut trivial forward-chained conclusions? | 41 | 29 | 17 | 4 | Resnik information-content threshold (~2.5) beats manual hub blocklists; awaits human sheet rating. |
| [08](08-schema-gaps.md) | How to express disjunctions, approximate numbers, and dual states? | 11 | 20 | 10 | 9 | Storing approximate textbook numbers as exact causes 20/22 failures; union entities cover most `"or"`s. |
| [09](09-chemiosmosis-real-record.md) | Does chemiosmosis beat Slater on the full 62-paper historical record? | 12 | 23 | 6 | 9 | Contested in 1965 holds, but 1960s counter-claims never expire under cumulative fusion. |
| [10a](10a-evidence-weights.md) | Are pseudo-count evidence weights well calibrated? | 19 | 22 | 5 | 5 | Excluding retracted papers at import is the single universally safe improvement. |
| [10b](10b-literature-at-scale.md) | Can curated databases be imported end-to-end? | 18 | 14 | 19 | 1 | Errors enter at grounding/import (5/43 citations misattributed), not in kernel deduction. |
| [10c](10c-rule-induction.md) | Should learned rules live inside or outside the Lean kernel? | 18 | 2 | 16 | 1 | Keep rule learners outside the kernel; emit candidate statements checked by Lean. |
| [11](11-attack-and-reinstatement.md) | Can sourced statement attacks replace expiration dates? | 60 | 29 | 38 | 42 | Prototype lifts `PASS` from 60 to 94 (of 169), but undercuts cannot generate disbelief. |
| [11b](11b-attack-rules.md) | Do four modified attack rules fix the remaining verdicts? | — | — | — | — | Re-tested Program 11's 169 cases (93–96 `PASS`); retraction-as-near-certain works best as a curation rule. |
| [12](12-disease-pathophysiology.md) | Can BioLean model a disease from genetics to clinical symptoms? | — | — | — | — | Yes: ran `2026-12-09` on Parkinson's (`BioLean/Stress/Parkinsons.lean`) and scaled to 22 G3 disease models. |

*\*Program 01 rows were analytical predictions subsequently executed in Program 01b.*

## Stress & Prototype Locations

| Program | Core Stress Module | Prototype Module | Data Directory |
|---|---|---|---|
| 01 / 01b | `BioLean/Examples/Transcription.lean`, `BioLean/Stress/Descent.lean` | Python sketch | `data/stress/01b/` |
| 02b | `BioLean/Stress/Feedback.lean` | `BioLean/Proto/Feedback.lean` | `data/stress/02b/` |
| 03 | `BioLean/Stress/Rivals.lean` | `BioLean/Proto/Multinomial.lean` | `data/stress/03/` |
| 04 | `BioLean/Stress/AnnotationErrors.lean` | inline | `data/stress/04/` |
| 05 | `BioLean/Stress/GradeTerms.lean` | `BioLean/Proto/TaxonUnion.lean` | `data/stress/05/` |
| 06 | `BioLean/Stress/Opposition.lean` | `BioLean/Proto/Opposes.lean` | `data/stress/06/` |
| 07 | Python evaluation (`data/stress/07/`) | — | `data/stress/07/` |
| 08 | `BioLean/Stress/SchemaGaps.lean` | `BioLean/Proto/SchemaGaps.lean` | `data/stress/08/` |
| 09 | `BioLean/Stress/ChemiosmosisReal.lean` | inline | `data/stress/09/` |
| 10a / 10b / 10c | `BioLean/Stress/{Weights,Literature,Induction}.lean` | `BioLean/Proto/Induction.lean` | `data/stress/10{a,b,c}/` |
| 11 / 11b | `BioLean/Stress/Attack/`, `BioLean/Stress/Attack2/` | `BioLean/Proto/{Attack,AttackRules}.lean` | `data/stress/11/`, `11b/` |
| 12 | `BioLean/Stress/Parkinsons.lean` | Scaled to `BioLean/Lib/Diseases/` | `data/stress/12/` |
