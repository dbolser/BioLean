## 2026-12-19 (bug-recheck-study-type: the bug was already fixed; one stale folder found)

- **No quote has a study type that differs from its recheck.** G3.18a (PR 210) already takes a recheck that differs
  only in study type. A scan of the 44 disease folder/recheck pairs finds 0 sound quotes left behind (the bug entry's
  64 predate that fix). Disease marks have no species or object columns; the cell folders that do are two-vote folders
  that refuse `--recheck` (G2.20a), so no code change.
- **`review --recheck` rerun from cache on all 60 disease folders; only colorectal joins moved.** One aflibercept
  quote (PMID 42511923: "agents targeting the VEGF pathway, like bevacizumab, are employed to inhibit angiogenesis")
  is now unsound, as Opus's later recheck in `joins-opus` says: it never names aflibercept. Aflibercept keeps 2 sound
  papers and its Lean entry already used the paper's other quote, so no Lean file, belief or join count changes.
- Pairs used: `<disease>/<folder>` with `<folder>-opus` (joins, symptoms, steps, skeleton, hand-steps), `links` with
  `opus`; Alzheimer's joins and symptoms with `-opus-combined`. Links file `<disease>_<kind>_links.json` (steps of
  MS, T1D, T2D use `<disease>_links.json`); Lean file named by the `Rendered by ... from` line. MS joins, T1D joins and
  Parkinson's have no such Lean file and were reviewed for marks only (none changed). Next: C25.
