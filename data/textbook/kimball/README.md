# Kimball's *Biology* Extractions

CC BY 3.0 textbook extractions from John W. Kimball's *Biology* ([LibreTexts edition](https://bio.libretexts.org/Bookshelves/Introductory_and_General_Biology/Biology_(Kimball))), selected after auditing open-textbook licences ([`docs/g1-cc-by-textbooks.md`](../../../docs/g1-cc-by-textbooks.md)). Raw page prose is cached locally under `data/textbook/source/kimball/` (gitignored) and never committed.

| Path | Contents |
|---|---|
| `pages.tsv` | URL, title, CC BY 3.0 licence tag, attribution, word count, and SHA-256 digest for 158 pages across nine target units (`scripts/textbook/extract_kimball.py`). |
| `claims/unit-NN.json` | 8,621 atomic claims extracted across 124 pages (`scripts/textbook/kimball_claims.py`: 908 `now`, 1,036 `with_context`, 6,677 `missing_construct`). |
| `sample/`, `check/` | Multi-model calibration on pages 8.1/8.4 and per-unit recall/faithfulness audits against 30 Opus reference claims per unit (256/270 recall, 262/265 faithful). |
| `lean/` | OLS4 entity candidates (`candidates.json`), grounded CURIEs (`terms.tsv`), structured Lean emissions (`BioLean/Lib/TextbookClaimsKimball/`), excluded IDs (`skip.tsv`), and read-back checks (`check.tsv`) via `scripts/textbook/kimball_lean.py`. |

**Attribution:** Sentence quotes are adapted from John W. Kimball, *Kimball's Biology Pages* (LibreTexts), licensed under [CC BY 3.0](https://creativecommons.org/licenses/by/3.0/).
