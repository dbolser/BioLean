# Bugs to fix

- **A paper that both supports and refutes a statement loses its second item.**
  `Statement.distinctEvidence` (`BioLean/Evidence.lean`) keeps one item per PMID, whatever its
  polarity, so the result depends on the order of entry. The fix is on `side-quest/ipf`
  (5938a7a: key on record and polarity). Porting it to main is not one line. It also needs:
  - `mem_distinctEvidence` in `BioLean/Proto/Attack.lean` re-proved;
  - the pinned results of R01c in `BioLean/Stress/Rivals.lean` (and `scripts/stress/rivals_gen.py`,
    `rivals_mirror.py`) and D09 in `BioLean/Stress/Weights.lean` updated: both record the order
    dependence as a finding of programs 03 and 10a;
  - the same key in `biolean/emit_lean.py`, which drops the second polarity before Lean sees it;
  - the docstring of `Statement.opinion`, `docs/design.md` and `docs/formal-system.md`.
  No statement in `BioLean/Lib` carries one PMID with both polarities today, so no library
  result changes. Found 2026-11-04 (IPF round 2); reviewed 2026-12-09.
