## 2026-12-09 (evidence de-duplication keys on PMID and polarity)
- Fixed: `Statement.distinctEvidence` kept one item per PMID whatever its polarity, so a paper that
  both supports and refutes lost whichever came second. It now keeps one item per PMID and polarity,
  as on the IPF branch (5938a7a). Same rule in `biolean/emit_lean.py` and both Python mirrors.
- Moved, and only these: program 03 R01c (Meselson and Stahl's two generations) gives (7/17, 7/17),
  contested, in either order, where it gave (0.7, 0) or (0, 0.7); its score stays FAIL for another
  reason (entered support for "dispersive"). Program 10a D09 now passes under every scheme (tallies
  one PASS up, one FAIL down). No library or Parkinson's result moved.
