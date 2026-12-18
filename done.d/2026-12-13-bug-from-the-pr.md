- 2026-12-13 pull request 126 (bug from the PR 125 review, Opus 5.5): **the Opus recheck's mark now reaches Lean; no
  Lean file or G3 measure changed.** `link_evidence.py run --recheck DIR` takes the recheck's mark, sound flag and
  reason before rejections; new `review` re-applies a recheck and rejections to written marks with no model call. Ran
  `review` on the 12 run folders with a recheck: 0 quotes sound in both passes differ in polarity (INHBB-03 was
  already fixed by hand); 1 sound quote Opus turned down was never rejected (RA `D-lactate-destruction-08`; its paper
  keeps another quote); RA joins' marks and summary lacked 4 PR 112 rejections (Lean had them). Cause of INHBB-03: a
  subagent filed -03's and -04's answers under each other's keys; `model_calls fill` now holds such answers back (it
  flags only calls from swapped pairs: 2 of 167 rebuilt sickle cell calls, 2 of 197 type 2 diabetes join calls). Next
  step in Ready (unswap, 2 Opus checks).
