## 2026-12-19 (bug: an Opus recheck rerun no longer wipes reviewers' rejections)

- **Cause.** `link_evidence.py check` had no `--rejected`, so rerunning the inborn-errors symptom recheck rebuilt the
  Opus marks without the 12 hand rejections. Unless `review --rejected` followed, `pin` would accept 4 rows' quotes
  again (NLRP1, PSMB4, C1QA, RANBP2; G2.13e, PR 419).
- **Fix.** `check --rejected` applies the file to every row it writes (checked today or kept for links `--ids` leaves
  out), and `symptom_papers.py pin` applies `symptom_papers/rejected.tsv` itself. Tested both ways.
- **No data change.** The Opus check rerun from cache (0 model calls), then `pin`, left `opus/marks.tsv` and
  `iei_symptom_papers.tsv` unchanged (231 of 272 accepted); `check_marks_current.py` reports every disease folder
  current.
- **Disease pipeline: not affected.** Its rejections live in the first checker's folder, and every `run` and `review`
  applies the file again; the `-opus` folders `check` writes never hold rejections. That `review` never takes a rejection
  back (PR 415) is intended and safe, since a row only ever gets turned down. To take one back, rerun `run` or `check`
  from cache with the new file (now in `review`'s docstring).
