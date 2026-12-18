## 2026-10-27 (OLS tagger)
- OLS text tagger (`POST /ols4/api/v2/tag_text`) tested with ASCII-normalised input: 1,102 hits vs
  OAK's 1,485; 85 percent agreement with agents where it hits; 96 percent agreement with OAK where
  both hit. Labels only, no synonyms, no plurals. Bug confirmed and written up: offsets are UTF-8 byte
  offsets, not character offsets, so each curly quote shifts later matches by two. Keep OAK first.
  (`docs/ols-tagger-trial.md`)
