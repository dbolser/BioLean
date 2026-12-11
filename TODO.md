# TODO: the hand-off board

Every agent working on BioLean reads this file first and updates it last. It is the only memory
between agents. Keep each item to one or two lines with a pointer to where the detail lives.

## Rules for agents

1. **Start:** read this file, then `STATUS.md`. Pick a task from **Ready**. Claim it by moving it to
   **In progress** with your name (model and thread or branch) and the date. Commit that claim with
   your first push.
2. **Work small.** One task, one branch, one pull request. Prove it (`lake build`, `uv run pytest`),
   then open the pull request. Merge when checks and bot reviews are clean. Doc-only changes may go
   straight to main.
3. **Finish:** move your task to **Done (last 7 days)** with the pull request number and one line on
   what it found. Add the next steps you discovered to **Ready** (or **Blocked on Dan** if only Dan
   can decide). If you stop part-way, leave a **Next step:** line under your task saying exactly
   where you stopped.
4. **Step out before grinding.** Before any tedious task (annotating papers, mapping terms by hand),
   ask: can we import this (Monarch, DisMech, Reactome, GO-CAM, SIGNOR, IEDB, ImmPort, HPO,
   MONDO, CL)? Would one new ontology term or relation remove the need? Record the answer here.
5. **Model choice.** Deep design or research: Fable, Carbon or Astra. Code: Opus or Sol (Neon when
   Sol is out of usage). Tedious bulk work: Hydrogen, Terra, Sonnet or Haiku, after a small
   validation sample shows the cheap model is good enough. Record the sample result here.
6. Findings go in `CHANGELOG.md`; direction in `ROADMAP.md`; code debt in `QUALITY.md`.

## Goals (Dan, 2026-12-11)

Each goal needs a measure that a script can compute. Until the measure exists, its first task is
to define it.

| id | goal | measure | now |
|---|---|---|---|
| G1 | Formalise 90 percent of A-level biology in Lean | not defined yet (task G1.1) | unknown; textbook proxy: 34 percent of 7 OpenStax chapters compile |
| G2 | Capture 90 percent of human immunology, with evidence, in a formal model | not defined yet (task G2.1) | 0 |
| G3 | Model 10 diseases on the scale of Parkinson's to 90 percent coverage, and 100 smaller diseases | not defined yet (task G3.1) | Parkinson's: one 7-link chain, belief 0.19 (program 12) |

## In progress

(none)

## Ready

- **S1. Strategy across the three goals** (Fable, deep design). How to capture biology's
  complexity in the formal system at this scale: what is imported, what is curated, what the unit
  of coverage is, and which core changes the goals force. Output: `docs/plan-2026-12-goals.md`
  and a seeded task list on this board.
- **G1.1 A-level specification as data** (research then tedious). Fetch the AQA 7402 and OCR A
  H420 specifications; turn each learning outcome into a row in `data/alevel/spec.tsv`; map each
  row to existing textbook claims; report the baseline coverage. Defines the G1 measure.
- **G2.1 Immunology scope and measure.** What "90 percent of human immunology" counts: GO immune
  system process terms, CL immune cells, a textbook (open ones?), or curated pathways. Defines the
  G2 measure.
- **G3.1 Disease list and measure.** Pick the 10 large diseases and the 100 smaller ones (MONDO
  ids; DisMech coverage noted); define coverage (for example: fraction of DisMech links with a
  checked citation and a compiled statement). Defines the G3 measure.
- **I1. SIGNOR.** Compile and check 25 direct human immune-signalling effects with PMIDs.
  [Source survey](docs/research/sources-2026-12.md)
- **I2. HPO and Mondo.** Import PMID-backed phenotypes for 10 exact-matched diseases. Preserve
  frequency, onset and exclusions. [Source survey](docs/research/sources-2026-12.md)
- **I3. Human GO annotations and CL.** Compile 25 experimental immune-process annotations with
  references and cell context where supplied. [Source survey](docs/research/sources-2026-12.md)
- **I4. Reactome.** Compile cited inputs and outputs of one human respiration pathway and map them
  to A-level outcomes. [Source survey](docs/research/sources-2026-12.md)
- **I5. GO-CAM.** Compile asserted RO edges in the human T cell receptor signalling model. Keep
  edge-level ECO and references. [Source survey](docs/research/sources-2026-12.md)
- **Q1. Quality debt** in `QUALITY.md`: small, independent fixes. Good filler for a spare agent.
- **P12.next. Program 12** (Parkinson's): next experiments are in
  `docs/programs/12-disease-pathophysiology.md` section 7.

## Blocked on Dan

- Open decisions in `STATUS.md` ("Open decisions"): null results against a claim; evidence kinds
  as ECO; base rate per claim.
- Pull request 2 (IPF side quest, draft): keep as a record, merge, or close?

## Done (last 7 days)

- 2026-12-11 **S2.** [Surveyed 18 sources](docs/research/sources-2026-12.md). SIGNOR and HPO offer the quickest PMID-backed imports.
- 2026-12-09 pull request 9: evidence de-duplication keys on PMID and polarity.
- 2026-12-09 pull request 8: read-outs beside a derivation's opinion.
- 2026-12-09 pull requests 6 and 7: Parkinson's quote check and chain derived on the core.

## Bugs to fix

None open. The evidence de-duplication bug (a paper that both supports and refutes lost its second
item) was fixed 2026-12-09; see CHANGELOG.
