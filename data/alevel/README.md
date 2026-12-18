# A-Level Biology Specifications & Read-Back Judge (G1)

Data files and evaluation pipeline for Goal G1 (formalizing A-level Biology in Lean 4). Live G1 progress is tracked on the **[BioLean Dashboard](https://dbolser.github.io/BioLean/#progress)**; judge design and calibration experiments are documented in [`docs/g1-judge.md`](../../docs/g1-judge.md).

## Copyright & Verbatim Guard

Exam-board wording is copyrighted and **never committed to git**. Source PDFs and extracted verbatim statements live only in `data/alevel/source/` (gitignored). Committed files store specification IDs, SHA-256 digests of the original text, and original paraphrases written from biological knowledge. `tests/test_alevel.py` fails if any committed file shares 8 or more consecutive words with a specification statement.

## Pinned Specifications

| Board | Qualification | Code | Version | Spec Date | PDF URL | SHA-256 |
|---|---|---|---|---|---|---|
| **AQA** | AS and A-level Biology | 7402 | v1.6 | July 2026 | [aqa.org.uk PDF](https://cdn.sanity.io/files/p28bar15/green/975bc7a717dc208919a154cb346c82e4e3618871.pdf) | `ce37cf685b177a4276a0a372ba07d67ce164cd82d744680863b181244184b1b7` |
| **OCR** | A-level Biology A (untuned check) | H420 | v4.1 | April 2026 | [ocr.org.uk PDF](https://www.ocr.org.uk/Images/687834-download-a-level-specification.pdf) | `ea1f0c48b6314a88b8a905c6d11d9bd48977351b6bf20a0bbfc277c03d0cc762` |

## Committed Files

| Path | Description |
|---|---|
| `spec.tsv` | 713 assessable rows (405 AQA, 308 OCR) with `board`, `spec_id`, `topic`, `kind` (`fact`, `process`, `quantity`, `skill/practical`, `maths`), `statement_sha256`, and `paraphrase`. |
| `required_facts.tsv` | Pinned atomic facts (780 facts across all 121 AQA topic-heading rows) that a complete A-level exposition must cover. Judged fact-by-fact so broad headings cannot pass on partial claims. |
| `written/aqa-*.tsv`, `written/entities.tsv` | Curated atomic claims and ontology/local (`BLN:`) entity groundings compiled into `BioLean/Lib/ALevel/*.lean` by `scripts/alevel/emit_written.py`. |
| `mapping.tsv` | Baseline mapping from specification rows to compiled textbook claims (`TextbookClaimsR2`, `TextbookClaimsR3`) and OpenStax extractions. |
| `judge/selected.tsv` | Per-row claim selection over BM25 candidates and mapped claims (`scripts/coverage/select_claims.py`); choices persist across reruns unless a row changes or new candidates appear. |
| `judge/verdicts.tsv` | Saved English read-back verdicts (`yes`, `partly`, `no`), input SHA-256 hashes, per-fact coverage, 3-draw Haiku votes, and Opus tie-break verdicts on split rows. |
| `judge/*.tsv`, `trials/`, `validation_sample_30.tsv` | Judge calibration controls, drop-one fact sensitivity checks, blind 30-row human validation sample, and heading-fact generation trials. |

## Reproduce & Evaluate

```bash
mkdir -p data/alevel/source
curl -sL "https://cdn.sanity.io/files/p28bar15/green/975bc7a717dc208919a154cb346c82e4e3618871.pdf" \
  -o data/alevel/source/aqa-7402-specification.pdf
curl -sL "https://www.ocr.org.uk/Images/687834-download-a-level-specification.pdf" \
  -o data/alevel/source/ocr-h420-specification.pdf

uv run python scripts/alevel/extract_spec.py       # updates source/spec_verbatim.tsv and spec.tsv
uv run python scripts/alevel/emit_written.py       # emits BioLean/Lib/ALevel/*.lean
scripts/dev/lake.sh build ALevel                   # compiles A-level Lean modules
uv run python scripts/coverage/select_claims.py run --model haiku
uv run python scripts/coverage/judge.py run --model haiku --out data/alevel/judge/verdicts.tsv
uv run python scripts/coverage/g1.py               # prints headline G1 score (--json supported)
```
