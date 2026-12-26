# STATUS

Where BioLean stands, what we have learned, and what is open. Updated at milestones, not per
commit. History of findings and decisions: [changelog.d/](changelog.d/), one file per finding (`uv run scripts/dev/changelog.py` prints them as one; [CHANGELOG.md](CHANGELOG.md) says how). Direction: [ROADMAP.md](ROADMAP.md).

Last updated 2026-12-24 (G1 at 98.3%, G2 at 49.0% with 3 of 5 lists >= 90%, G3 at 5 small diseases >= 90% and all 30 checklisted diseases modeled; live charts and milestones in [docs/progress.md](docs/progress.md), [docs/g3-figures.md](docs/g3-figures.md), and [dbolser.github.io/BioLean](https://dbolser.github.io/BioLean/)). The findings list below was last revised 2026-11-01.

## What exists

| piece | state | where |
|---|---|---|
| Lean core: opinions over ℚ, fuse, chain, proved laws | built; `lake build` builds all four libraries (3,224 jobs, 2026-12-09) | `BioLean/Belief.lean` |
| Claim shape: signed effect, mediatedBy, six targets (disease added 2026-12-08), twelve entity kinds (variant added 2026-12-08) | built | `BioLean/Claim.lean`, `Ontology.lean` |
| Relational claims `Claim.rel` / `Claim.notRel` over RO, typed by RO domain and range | built (M1) | `BioLean/Rel.lean`, `Claim.lean` |
| RO imported as data: 642 relations, 164 property chains (126 enabled, 38 blocked after hand-check), 124 inverses, 45 transitive; release pinned | generated from ro.owl | `BioLean/RO.lean`, `scripts/ro/`, `docs/ro-chain-check.md` |
| Ontology is_a imported as data: ancestor closure of the 7,352 used CURIEs from the ten imported ontologies (GO, UBERON, CL, ChEBI, PATO, MONDO, HP, SO, PR, NCBITaxon; of 17,867 used), 13,758 terms and 19,735 edges, rebuilt on the same pinned releases in G1.13s and again in G1.13v (3,588 and 4,897 before, from program 01's 1,534 used), with program 01b's 68 case taxa added in 01b-E17 (13,591 and 19,568 before; STATUS had said 13,589 and 19,566); NCBITaxon via OLS4 (735 taxa from its 2026-11-09 release, the rest 2026-07-12); search tree split into 16 subtree definitions for the compiler; 11 retired used terms | generated | `BioLean/Ontology/IsA.lean`, `scripts/ontology/import_isa.py`, `Tests/IsA.lean` |
| Derivation rules `relChain` (RO chains, transitivity, is_a laws), `relInv`, `notRelSub/Obj`, `clash` | built | `BioLean/Derivation.lean` |
| Textbook example: produces, occurs_in lift, part_of transitivity, is_a inheritance, inherited negation | built, theorems check | `BioLean/Examples/Textbook.lean` |
| The textbook as Lean, round 2 (Sonnet, structured): 1,594 emitted, 1,591 compile | generated, in the default build since 2026-10-31 | `BioLean/Lib/TextbookClaimsR2/`, `docs/textbook-lean-check.md` |
| A-level claims written per row (G1.4, G1.4b, G1.9a to g, G1.13j, k, f, h, G1.4c, n, o, p, t, u): AQA section 3.1, the plain rows of 3.2 to 3.8 and every pinned heading row (121 rows, 780 facts; facts for 3.6 and 3.8 and 1,350 claims to them in G1.13f, h), 4,945 statements (6 equations: 2 since G1.9i, 4 since G1.9i-a; 5 revisions since G1.9l; 1 rivalry since G1.9l-a; 3 for 3.3.1-1 F4 since G1.9i-c) on 2,850 terms (2,159 local; the rank chain on local taxa since G1.9j-a), no evidence attached; G1 = 296 of 301 AQA knowledge rows said whole (98.3 percent since G1.9i-j, which hedged 14 comparisons at both ends; 297, 98.7, since G1.9l-a; 296, 98.3, since G1.9l; 295 before, 98.0, since G1.9i-a; 294 before that, 97.7; 291 after G1.13s re-judged 15 rows, back to 295 after G1.13t, u, 294 after G1.13v) | generated, compile; default target `ALevel` | `BioLean/Lib/ALevel/`, `data/alevel/written/`, `scripts/alevel/emit_written.py`, `docs/g1-judge.md` |
| RO pinning tests | built, pass | `BioLean/Tests/RO.lean` |
| Context (M2): entity refinement, `Ctx`/`inCtx`, transport between sibling taxa, protocol on Evidence; S1-S5 pass | built | `BioLean/Context.lean`, `Taxa.lean`, `Examples/Context.lean`, `Tests/Context.lean` |
| Argument layer (M2): `hypothesis` kind, `noEffect`, `opinionAt` by year, `Rivalry`; chemiosmotic timeline as theorems | built | `BioLean/Rivalry.lean`, `Examples/Chemiosmosis.lean` |
| Argument layer: hypothesis kind, noEffect, opinionAt, Rivalry; chemiosmotic history as theorems | built | `BioLean/Rivalry.lean`, `Examples/Chemiosmosis.lean` |
| Revision (G1.9l): a `Statement` of the current view plus the claim it replaced (`old`, `oldEvidence`); `rivalry` makes the two rivals and `settledBy year` reads whether the record bears the revision out; beside the core, no new `Claim` constructor. 5 A-level revisions (lock and key to induced fit; protein, not DNA, as the genetic material), read back as "scientists once held that ..."; written rivals (G1.9l-a) are emitted as a `Rivalry`, read back as "rival hypotheses, of which at most one is true" (1: DNA against protein) | built 2026-12-19; the A-level revisions carry no evidence | `BioLean/Revision.lean`, `Tests/Revision.lean`, `docs/g1-judge.md` |
| Generalise (M4): coverage over real NCBITaxon, bracketing and clade fraction; transcription case | built | `BioLean/Coverage.lean`, `Examples/Transcription.lean` |
| Ontology is_a closure for every used CURIE, ten ontologies, as a Lean search tree | generated | `BioLean/Ontology/IsA.lean`, `scripts/ontology/` |
| Round 3 textbook claims (quantity, context, life stage, weakenings): 480 compile, 1 rejected (`r3_skip.tsv`), after 70 round-2 records with context were promoted and 9 false-as-written statements corrected (`data/textbook/false_as_written.tsv`) | generated | `BioLean/Lib/TextbookClaimsR3/` |
| Closure guards (feedback, parthood, shared cause), refinement edges, named loops; 0 clashes (centrosome fixed by context); 1,401 asserted, 2,223 derived | built | `scripts/search/closure.py`, `docs/closure-search.md` |
| Quantity (M3): counts, cardinalities, intervals, yields, some/most; 6 arithmetic rules; 7 theorems | built | `BioLean/Examples/Quantity.lean` |
| Equation between quantities (G1.9i): `Claim.equation q f`, with `Formula` a named quantity, a sum or a difference; signed effects read out by `Claim.equationEffects`; NPP = GPP - R and N = I - (F + R) stated whole | built 2026-12-17; no product or quotient, no derivation rule yet | `BioLean/Claim.lean`, `Tests/Equation.lean`, `docs/g1-judge.md` |
| Closure search over the textbook; 60 derived facts certified | built | `scripts/search/`, `BioLean/Examples/Closure.lean`, `docs/closure-search.md` |
| Protein form (D11): accession, residue range, PSI-MOD residues with positions; one canonical curie; no new relation or rule | built, tested; the Reactome import states every protein as a form (G2.8f: 1,399 of 1,917 reactions in full, 505 before) | `BioLean/ProteinForm.lean`, `Tests/ProteinForm.lean`, `biolean/protein_form.py` |
| Statements with PMID evidence, swappable reliability table | built | `BioLean/Evidence.lean` |
| Feedback loop as a claim, `Claim.homeostasis` (decision 2) | built; textbook sentences not yet annotated | `BioLean/Claim.lean`, `Examples/Homeostasis.lean` |
| Decision programs: 16 programs, 1,075 stress cases on the core before 2026-12-08 (323 right, 190 wrong, 444 silent, 118 inexpressible), prototypes of 58 extensions, none adopted. Program 11 (attacks in place of an end year) and 11b (four attack rules, no gain) ran; program 12 (Parkinson's): quote check run (25 of 62 DisMech quotes sound), chain stated and derived in `BioLean/Stress/Parkinsons.lean` (belief 0.19, unsupported) | built, with programs 11 and 11b's studies in the opt-in `Attack2` target | `docs/programs/`, `BioLean/Stress/`, `BioLean/Proto/`, `data/stress/`, `docs/formal-system.md` |
| Human immunology library (G2): 5 cited benchmarks in `BioLean/Lib/Immune/` — experimental GO immune genes 1,364 of 1,364 (100.0%), Reactome immune reactions 1,894 of 1,917 cited (98.8%; 1,779 = 92.8% stated in full), IUIS inborn errors of immunity 510 of 559 (91.2%), GO immune processes 387 of 662 (58.5%), and Cell Ontology immune cells 282 of 576 (49.0%, 227 human/non-mouse; sets G2 headline) | built, kernel-checked count theorems | `BioLean/Lib/Immune/`, `scripts/immunology/`, `docs/g2-cells-route.md` |
| Disease skeletons & causal models (G3): 31 DisMech disease skeletons imported; all 30 checklisted diseases with a gene list now have active verified-quote Lean models (9 of 10 large at 2-paper bar, 21 of 21 checklisted small at 1-paper bar). 5 small models at >= 90% (Sickle cell 96.4%, Malaria 93.3%, Atypical HUS 90.5%, Cystic fibrosis 90.5%, Cystinosis 90.2%, with Duchenne MD at 89.5%); lead large models: Rheumatoid arthritis 76.4%, Parkinson's 69.2% (steps 92.1%), Alzheimer's 68.6% (treatments 100%), Multiple sclerosis 53.3% (symptoms 95.5%) | built, in default & `Diseases` builds; live counts in `docs/g3-figures.md` | `BioLean/Lib/Diseases/`, `BioLean/Stress/Parkinsons/`, `scripts/coverage/g3.py`, `docs/g3-figures.md`, `docs/g3-joins.md` |
| Derivation (lit, viaActivity, viaAmount, both; viaProcess and viaPhenotype since 2026-12-08, used by program 12), axioms, verdicts, `Established`; read-outs beside the opinion (links, weakest link, strongest against; 2026-12-09) | built, `decide +kernel` | `BioLean/Derivation.lean` |
| Demo: semaglutide reduces feeding, 12 statements, 66 verified quotes | built, theorems check | `BioLean/Examples/Ozempic.lean` |
| Python pipeline: corpus → Claude extraction → grounding → Lean | runs; 15 of 22 abstracts extracted | `biolean/` |
| Formalism survey: 11 papers in 6 formalisms | done | `docs/formalisms/` |
| Case studies: chemiosmotic timeline, NMN context, transcription generalisation | sketches in Python | `docs/case-studies.md`, `scripts/case_studies/` |
| Textbook milestone: 4,695 claims from 7 OpenStax chapters, binned and verified | done, data committed | `docs/textbook-milestone.md`, `data/textbook/claims/` |
| Proposed Context extension (Context.lean, inContext, noEffect, gradient, hypothesis kind) | superseded: context by refinement, `noEffect` and `hypothesis` merged; `gradient` not | `docs/formalisms/biolean.md` §5 |

## What we have learned

1. **Shape in the kernel, strength outside it works.** Lean certifies the arithmetic, never the
   0.85. The reliability table is a table of pseudo-counts (an RCT at 0.85 is 11 observations),
   which is the honest way to argue about it.
2. **Cumulative fusion never forgets.** The chemiosmotic claim stays "unsupported" in 1994 because
   1960s refutations keep voting. Needs rivals with mutual exclusion, or supersession.
3. **Context must live inside the claim.** Otherwise mouse and human evidence fuse silently. Four of
   six surveyed formalisms make that mistake.
4. **No formalism has dose, duration, age or strain.** Not GO-CAM, INDRA, Biolink, BEL, nanopub,
   nor us. There is no identifier for C57BL/6N anywhere.
5. **Only nanopub + SEPIO represents an argument** (hypothesis vs finding, supporting vs disputing
   evidence, contradicts, supersedes). Borrow that layer.
6. **Ontologies name everything and state almost nothing.** 93 percent of textbook entity mentions
   ground; 15 percent of structural claims are axioms; GO's photosynthesis term has no has_input,
   has_output or occurs_in. Canon is in definition text, not logic.
7. **Signed effects are a dialect.** 8.8 percent of textbook claims fit the current schema, 21
   percent with Context. Six RO relations (is_a, part_of/has_part, located_in/occurs_in,
   capable_of, has_input/has_output, sequence) plus quantity cover most of the rest.
8. **The chain core is right but starved.** 52 textbook sentences are theorems of others; 24 are
   blocked only because structural claims are not constructors. Proofs sharpened two sentences
   (codon degeneracy, tortoiseshell cats) and exposed 8 holes, which are hypotheses in ILP terms.
9. **RO already contains the derivation rules we invented.** `ro.owl` has 711 object properties
   (642 RO/BFO), 164 property-chain axioms, 124 inverse pairs and 45 transitive properties. `occurs_in ∘ part_of ⊑ occurs_in` is the
   rule the derivation study called `occursInLift`. These are machine-readable and importable.
   RO's first-order-logic (CLIF) annotations are sparse (3 in the release) and unchecked; BFO 2020's
   full CLIF axiomatisation is the checked one.
10. **RO has errors, and the import found them.** The hand-check of 164 chains gave 44 sound, 76
    sound with caveat, 25 suspicious, 19 wrong. Seven are faithful imports of bad RO axioms:
    `starts_with ∘ ends_with ⊑ immediately_preceded_by` makes a process preceded by its own part;
    `located_in ∘ inverse(located_in) ⊑ spatially_coextensive_with` makes two things in one room
    coextensive; three chains on `indirectly negatively regulates` give neg ∘ neg = neg, contradicting
    RO's own neg ∘ neg = pos. 38 chains are blocked by default (`RO.chainsBlocked`). Fixing the seven changes nothing else
    under a reasoner (`docs/ro-fix-regression.md`); issues posted as obo-relations #897 to #900 (`docs/ro-issues.md`).
11. **Re-annotation, not heuristics, and Sonnet, not Haiku.** Measured expressibility after M1 is
    34 percent emitted and compiled (1,591 of 4,695), 41 percent counting context-needing and
    unsupported-ontology claims. Haiku's round gave 17 percent with a noisy parser; the construct-name
    heuristic said 63. Structured output compiles at 99.8 percent, so the compile rate now measures
    the biology and the schema.
12. **OAK beats Gilda as the local grounder.** 80 percent agreement with agents where both answer
    (Gilda 45), covers the OBO ontologies offline; neither handles paraphrase or plurals, so agents
    stay for the ~1,100 long-tail mentions.
12a. **Gilda is a checker, not a grounder, for us.** It covers GO, ChEBI, UniProt, MeSH, HGNC; not
    UBERON, CL, NCBITaxon, MONDO. 691 of 802 disagreements with the agents were namespace-only; on
    same-namespace disagreements it picks the literal label where agents picked a context-specific
    child. Use it to catch hallucinated GO/ChEBI ids.
13. **Rules valid for individuals are not valid for class-level claims.** The closure search derived
    "DNA is_a messenger RNA" and "salivary glands overlap ganglia" through inverse and is_a rules
    that hold for instances. Our claims are existentials ("every A has some B"); forward chains,
    transitivity and is_a inheritance compose them soundly, inversion does not. `relInv` is gone.
14. **Static sign algebra cannot hold a loop.** Chaining through "ATP inhibits sugar catabolism" turns
    every ATP-producing process into an inhibitor of catabolism. Formally right, biologically
    misleading. 56 of 73 effect conclusions in the closure go through it.
15. **Induction never closes.** `uncertainty_pos` is a type invariant, so a universal is never
    proved, only established. The coverage discount for `generalize` is a stated judgment; clade
    fraction is too harsh, phylogenetic bracketing is what biologists do.
16. **The core held up under 906 stress cases.** No program recommends a core change now. Most
    wrong answers come from data, annotation or import (dropped context, rounded numbers stored
    as exact, a wrong subject term, one item entered on both rivals), and they are fixed outside
    the core. Where the core is short it is silent far more often than wrong (406 against 161).
17. **Evidence that never stops counting is the commonest core gap.** Three programs (03, 09,
    10a) independently want an end year on evidence, for retraction and supersession. Slater's
    intermediate is never refuted on the real record for this reason.
18. **The next big formal choice is non-monotone.** Option (k) for universals (common descent as a
    default) works only if a recorded loss defeats the default; fused, most cases come out
    contested. That would be the first rule that withdraws a conclusion when a fact is added.
19. **Two milestone exits were weaker than they looked.** M2's chemiosmosis theorems lean on
    double-entered and illustrative items (programs 03, 09). M6's exit test already passes today,
    so it cannot see what M6 adds (program 10a).

## Open decisions

Every open decision now has a program of work with a stress set run against today's core
(2026-10-30 to 11-01): [docs/programs/README.md](docs/programs/README.md). The core, what lies
outside it, and the 58 proposed extensions are in [docs/formal-system.md](docs/formal-system.md).

| decision | options | leaning |
|---|---|---|
| structural claims | decided: generic `Claim.rel r a b`, typed by RO domain/range (M1) | done |
| derivation rules for structure | decided: RO chains imported as data, `RO.chainOK` decides (M1) | done; hand-check pending |
| weight of logical steps | decided: RO-chain steps use `Opinion.weakest` (min belief), after the chain-length experiment showed sound 12-step partonomies falling to 0.28 under product | done |
| feedback loops | decided (Dan, 2026-10-29): name the loop as a claim in its own right (`Claim.homeostasis regulator held`, example `Examples/Homeostasis.lean`); the closure flags each chain with its named loop (7 loops, 95 chains). No dynamics: ODE models are left to others | built; textbook sentences not yet annotated with it |
| `isaInheritEffect` rule | a is_a b, b →s t ⊢ a →s t; sound, 56 uses in the closure; added in M2 (`Derivation.isaInheritEffect`, opinion `weakest`) | done |
| `Target.disease` | one textbook claim (obesity causes T2D) needs a disease target | built 2026-12-08 (`Target.disease`, pull request 1) |
| null results against a claim | a tested-and-found-nothing result cannot count against a claim today (IPF round 2). Options: a clash between `noEffect` and `effect` that moves belief to disbelief, or evidence on a whole hypothesis claim | open |
| caveated chains / trivial conclusions | decided in principle (Dan, 2026-10-28): use information content of the ontology term (Resnik: -log p from descendant count or annotation frequency) as the triviality threshold for conclusions, replacing the hub list in the closure search and the flat discount idea. Not implemented | open |
| evidence kinds | keep the enum vs ECO codes with a reliability map | ECO; weights researched in [10a](docs/programs/10a-evidence-weights.md): only 'drop retracted papers' is safe today | open |
| coverage measure for generalize | clade fraction vs phylogenetic bracketing | bracketing kept as is, its incoherence a theorem (`cellular_above_eukaryota`). How to get from instances to universals is deferred (Dan, 2026-10-29) to a program of work: `docs/programs/01-universals-and-descent.md` | deferred |
| base rate per claim | fixed 1/2 vs per-claim prior | per claim, source undecided; 03 and 10a propose conflicting forms (`docs/formal-system.md` 4.2) |
| rivals | id list on Statement vs multinomial opinion over alternatives | built as `Rivalry`. Program [03](docs/programs/03-rivals-and-hypotheses.md): enter each item once (14 FAIL to 1); no frame type needed; the end year on Evidence was rejected (Dan, 2026-11-14) in favour of attacks, program [11](docs/programs/11-attack-and-reinstatement.md), which stay beside the core | deferred to program |

## Known limits (not fixable inside the framework; must be stated)

Evidence independence; mechanism is not magnitude; supersession is curation; induction never
closes; transfer reliability is one number for a mechanism-dependent step.
