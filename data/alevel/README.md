# A-level Biology specifications and baseline mapping

Source PDFs are kept out of git in `data/alevel/source/` (ignored via `.gitignore`).

The boards' wording is copyright, so this repository holds only statement ids, our own topic titles
and our own paraphrases. The exact wording is written to the ignored
`data/alevel/source/spec_verbatim.tsv` and never committed. `tests/test_alevel.py` fails if any
committed text shares 8 or more consecutive words with a specification statement (it skips when the
exact wording has not been downloaded).

## Source specifications

| Board | Qualification | Code | Version | Spec date | Downloaded | Subject page | Direct PDF URL | SHA-256 |
|---|---|---|---|---|---|---|---|---|
| AQA | AS and A-level Biology | 7402 | Version 1.6 | July 2026 | 2026-12-11 | https://www.aqa.org.uk/subjects/science/as-and-a-level/biology-7402/specification | https://cdn.sanity.io/files/p28bar15/green/975bc7a717dc208919a154cb346c82e4e3618871.pdf | `ce37cf685b177a4276a0a372ba07d67ce164cd82d744680863b181244184b1b7` |
| OCR | Level 3 Advanced GCE in Biology A | H420 | Version 4.1 | April 2026 | 2026-12-11 | https://www.ocr.org.uk/qualifications/as-and-a-level/biology-a-h020-h420-from-2015/ | https://www.ocr.org.uk/Images/687834-download-a-level-specification.pdf | `ea1f0c48b6314a88b8a905c6d11d9bd48977351b6bf20a0bbfc277c03d0cc762` |

## Committed files

- `spec.tsv`: 713 assessable statements (405 AQA, 308 OCR). Columns: `board`, `spec_id`, `topic` (section number and our own short title), `kind` (`fact`, `process`, `quantity`, `skill/practical`, `maths`), `statement_sha256` (SHA-256 of the exact statement, to detect a changed specification), `paraphrase` (our own words, hand-written, keeping the biology needed to judge coverage).
- `mapping.tsv`: per-statement coverage (matched on the exact wording, written with the paraphrase) against compiled Lean textbook claims (`BioLean/Lib/TextbookClaimsR2` and `R3`, 1,965 statements) and all extracted OpenStax claims (`data/textbook/claims/*.json`, 4,695 claims).
- `required_facts.tsv`: for heading rows (the paraphrase names a topic and does not state the biology; 121 of the 301 AQA knowledge rows, rule in `scripts/coverage/facts.py`), the facts an A-level answer must contain: `board`, `spec_id`, `fact_id`, `fact`. Our own words, written from biology knowledge, never from the board, a textbook or a mark scheme; the copy test reads this file. Sections 3.1 (12 rows, 73 facts, by hand), 3.2 (20, 122), 3.3 (21, 136; both by the merge route, G1.13b and c), 3.4 (10, 62), 3.5 (5, 29) and 3.7 (12, 75; merge route, G1.13d, e, g), 3.6 (28, 193) and 3.8 (13, 90; G1.13f, h) are written, every heading row; the judge marks these rows fact by fact (`docs/g1-judge.md`). `trials/` holds every draft, merge and score.
- `trials/`: the blind trial of model-written required facts for section 3.1 (task G1.13a): each model's list (`fact`, `origin`, `model`, `prompt_version`, `cost_usd` on a row's first line), the pruning notes, and the fact judge's scores against `required_facts.tsv`. `scripts/coverage/write_facts.py`; results in `docs/g1-judge.md`. Not used by `g1.py`.
- `validation_sample_30.tsv`: blind hand-checked audit of 30 randomly sampled statements (`random.Random(20261211)`).
- `judge/verdicts.tsv`: G1's reading-back judge (task G1.2, `docs/g1-judge.md`): per row with mapped compiled claims, whether the claims read back in English say the whole row (`yes`, `partly`, `no`), the model, the cost, a short reason in the model's words, and a hash of exactly what it read. `facts_stated` lists the required facts found, for rows that have them. Since G1.12f each verdict (AQA and, since G1.12i, OCR A) is the vote of 3 Haiku draws: `draw_verdicts` (and `draw_facts`) hold every draw's answer. Since G1.12h a row whose draws split on whole (some yes, some not) takes one Opus draw's answer instead, saved in `tiebreak`. `judge/sample50-*.tsv` and `judge/control50-*.tsv` are the judge-choice runs; `judge/facts-*.tsv` are the two controls for fact judging. The judge reads only our paraphrase; reasons are checked against the exact wording and any 8-word run it shares is replaced by `[...]` before saving, so `judge.py` needs `source/spec_verbatim.tsv`.
- `judge/selected.tsv`: the claims chosen for each AQA knowledge row with the judge in the loop (task G1.12, `scripts/coverage/select_claims.py`): the candidates (every claim offered since the row last changed: the mapper's claims, the earlier choice, then the BM25 top 20), the ones the selector chose, its model, cost, reason and a hash of the row. A rerun keeps a row's choice and asks only when a new claim becomes a candidate, which may then join (G1.12d). `judge.py` adds the chosen claims to the mapper's.

- `written/`: claims written by hand to state specification rows whole (task G1.4 for section 3.1; G1.9a for the plain rows of 3.2).
  `aqa-3.1.tsv`: `id`, `rows` (the rows a claim was written for), `claim` (the Lean term, with `@alias` for
  entities and `#name` for relations), `text` (what it is meant to say, our own words). `entities.tsv`: `alias`,
  `kind`, `curie`, `label`; a `BLN:` curie is a local term. `scripts/alevel/emit_written.py` writes
  `BioLean/Lib/ALevel/*.lean` from them and `judge.py` adds each claim to its rows. The copy test reads both files.
- `judge/written-3.1-opus.tsv`: Opus as a second judge on the section 3.1 rows after G1.4 (a record: the selector has since changed some rows' claims). `judge/written-3.2-opus.tsv`: the same for section 3.2 after G1.9a. `judge/written-3.3-opus.tsv`, `written-3.4-opus.tsv` and `written-3.6-opus.tsv`: the same for sections 3.3 (G1.9b), 3.4 (G1.9c) and 3.6 (G1.9e), on current inputs.

## Reproduce

```bash
mkdir -p data/alevel/source
curl -sL "https://cdn.sanity.io/files/p28bar15/green/975bc7a717dc208919a154cb346c82e4e3618871.pdf" \
  -o data/alevel/source/aqa-7402-specification.pdf
curl -sL "https://www.ocr.org.uk/Images/687834-download-a-level-specification.pdf" \
  -o data/alevel/source/ocr-h420-specification.pdf

uv run python scripts/alevel/extract_spec.py   # writes source/spec_verbatim.tsv and spec.tsv
uv run python scripts/alevel/map_claims.py
uv run python scripts/alevel/emit_written.py   # written/*.tsv -> BioLean/Lib/ALevel/*.lean; then scripts/dev/lake.sh build ALevel
uv run python scripts/coverage/select_claims.py run --model haiku   # only rows with a new candidate (--fresh: all)
uv run python scripts/coverage/judge.py run --model haiku --out data/alevel/judge/verdicts.tsv  # only rows whose input changed
uv run python scripts/coverage/g1.py
```

`extract_spec.py` keeps each paraphrase while its statement's hash is unchanged. If a board revises
its specification, changed or new rows get an empty paraphrase and a warning; write new ones by hand.
