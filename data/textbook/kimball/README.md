# Kimball's *Biology* (task G1.10)

Source: John W. Kimball, *Biology*, LibreTexts copy of *Kimball's Biology Pages*,
https://bio.libretexts.org/Bookshelves/Introductory_and_General_Biology/Biology_(Kimball), shared under
CC BY 3.0 (https://creativecommons.org/licenses/by/3.0/). Not OpenStax. Why this book:
`docs/g1-cc-by-textbooks.md`.

- `pages.tsv`: one line per page of the units fetched so far, in the site's order: URL, title, licence
  read from the page's own tags, LibreTexts' attribution line, last change, word count and a SHA-256 of
  the extracted text. Written by `scripts/textbook/extract_kimball.py`. The page text itself is not
  committed (`data/textbook/source/kimball/`, as for OpenStax); rerunning the script refetches it at one
  request per 5 seconds.
- `sample/`: the rule 5 sample (pages 8.1 and 8.4). `opus.json`, `sonnet.json`, `haiku.json` are the
  claims each model made from the same sentences (`scripts/textbook/kimball_claims.py extract`);
  `compare-*.json` holds the judge's marks on the first 30 Opus claims (`compare`). Result:
  `docs/g1-cc-by-textbooks.md`, section "G1.10".

- `claims/unit-NN.json`: the bulk run (G1.10b): 8,621 claims (and 583 `not_claim` records) from 124 pages
  of the nine units, made by Haiku 5.5. `check/`: the per-unit rule 5 check (`opus-NN.json` the Opus
  reference claims, `compare-NN.json` the judge's marks). Result: `docs/g1-cc-by-textbooks.md`, "G1.10b".

- `lean/` (task G1.11b): the `now` and `with_context` claims made Lean by `scripts/textbook/kimball_lean.py`.
  `candidates.json` the OLS4 search hits per entity mention; `unit-NN.json` each claim with the round-3 fields
  (`m3`) Sonnet gave it; `terms.tsv` every CURIE used, as OLS4 has it; `skip.tsv` ids left out because Lean rejected them or review found the statement unsound; `check.tsv` the read-back check. Result:
  `docs/g1-cc-by-textbooks.md`, "G1.11b". The Lean modules are `BioLean/Lib/TextbookClaimsKimball/`.

Each claim record quotes its source sentence. Attribution for those quotes: John W. Kimball,
*Kimball's Biology Pages* (LibreTexts), CC BY 3.0. Changes: split into sentences, and claims
rewritten from them by language models.
