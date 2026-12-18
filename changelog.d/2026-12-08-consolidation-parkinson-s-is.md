## 2026-12-08 to 12-09 (consolidation; Parkinson's is the next deliverable)
- Plan. Five strands had stalled since November. One path now: record what exists, check the 62
  quotes in the DisMech Parkinson's file against their papers, then build the Parkinson's model
  (program 12), starting with the evidence-weight fix. Immunology (10 of 19 batches), the abstracts
  proposals, more attack rules and the IPF extras are parked. The IPF part of the grant was dropped.
- Core change: `Target.disease`, `Kind.variant`, `viaProcess` and `viaPhenotype` merged from the IPF
  side quest (pull request 1). Nine stress and prototype files match with no wildcard and stopped
  compiling, as designed; each got the new case. No program was re-run, so program 02b's "a loop
  through a process cannot be chained" and program 12's "cannot join links with a sign" are out of date.
- Found: the evidence de-duplication bug (a paper that both supports and refutes loses one item) is
  not a one-line fix on main; it moves pinned results in programs 03 and 10a (`TODO.md`).
- Relation Ontology: a maintainer confirmed issue 897; fixes for 897, 898 and 899 are open upstream
  (pull requests 904 to 906). Issue 900 has no reply.
