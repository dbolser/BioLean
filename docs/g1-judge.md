# G1 coverage script and the reading-back judge (task G1.2)

## Answer first

**G1 is 0 percent.** None of the 301 AQA 7402 knowledge rows is said whole by its compiled Lean
claims when those claims are read back in English. 56 rows (18.6 percent) are said in part, 56 have
mapped claims that say none of the row, and 189 have no mapped claim at all. OCR A is the same:
0 of 193 whole, 41 in part.

The G1.1 baseline of 17.6 percent (53 rows) was the keyword mapper's "covered". The judge reads
those 53 rows as 37 in part and 16 not at all. The mapper finds claims on the same topic; the claims
rarely state what the row states. Example: the row "a polymer is a molecule built by linking many
monomers" was mapped to a claim whose Lean term says only "deoxyribonucleic acid is a polymer".

**Judge: Haiku.** On the same 50 rows Haiku agreed with Opus on 45, and Sonnet on 39. Haiku costs
$0.0008 a row, Opus $0.019 and Sonnet $0.009. The full run of 191 rows cost $0.14.

```bash
uv run python scripts/coverage/g1.py            # prints G1 from files; calls no model
uv run python scripts/coverage/g1.py --json     # the same, for scripts/coverage/report.py (task C5)
```

## How it works

| step | script | what it does |
|---|---|---|
| read back | `scripts/coverage/readback.py` | renders each statement's `claim :=` term in English from the ontology labels in `data/ontology/isa.json` and the relation names in `BioLean/RO.lean`. It never reads the `text` field (the textbook sentence), so it says only what Lean says. Grounding drift shows: "resting membrane potential" grounded to GO:0060075 reads back as "regulation of resting membrane potential" |
| compiled | `readback.py` | a statement counts when its module is a root of a default Lake target. All 1,965 textbook statements are. 106 ids are stated in both rounds; round 3's corrected version replaces round 2's |
| judge | `scripts/coverage/judge.py run` | for each row with mapped claims that all compile, a model reads our paraphrase of the row (never the board's wording) and the numbered read-backs, and answers yes, partly or no with a short reason. Saved to `data/alevel/judge/verdicts.tsv` with a hash of what it read |
| count | `scripts/coverage/g1.py` | covered = mapped claims all compile and the saved verdict is "yes" for the current input. A changed row or claim makes its verdict stale, which does not count; a test fails until the judge is rerun |

The judge runs as `claude -p` with no tools and no settings, so each call costs only the prompt.
Reasons that happen to share 8 words in a row with the board's text are redacted to `[...]` before
saving (4 of 441 saved reasons), because the textbook's phrasing can coincide with the boards'.

## Choosing the judge (rule 5)

Opus, Sonnet and Haiku each judged the same 50 AQA knowledge rows (seeded sample of the 112 rows
that have mapped claims; `data/alevel/judge/sample50-*.tsv`).

| pair | agree | where they differ | cost of 50 rows |
|---|---:|---|---|
| Opus and Haiku | **45 of 50** | 3 rows Opus "no", Haiku "partly"; 2 the other way | Opus $0.97, Haiku $0.04 |
| Opus and Sonnet | 39 of 50 | 11 rows Opus "no", Sonnet "partly" (Sonnet is more lenient) | Sonnet $0.46 |

None of the three said "yes" to any of the 50 rows, so this sample does not test the "yes" call.
A positive control does: the same 50 rows with the row's own paraphrase as the only claim
(`data/alevel/judge/control50-*.tsv`). Opus and Haiku agreed on 48 of 50, and on 30 of the 31 rows
both called whole.

The control found something about the rows, not the judge: **16 to 17 of the 50 paraphrases read as topic
headings**, not statements ("how arteries, arterioles and veins are built to suit their jobs";
"explain how the results of mitosis and meiosis differ"). Read as a claim, a heading states no
biology, so the judges said "no" (Opus on 17, Haiku on 16). For such rows the judge supplies the content an A-level answer
needs from its own knowledge, which is what "say the whole row" has to mean there, but it is not
pinned by any file. Mark schemes (task G1.7) are the nearest thing to a pinned answer.

## What this means for G1

- **The mapper, not only the library, limits the number.** The mapper picks up to 8 claims by shared
  terms. A better-chosen set may already exist among the 1,965 compiled statements. Retrieval with
  the judge in the loop would show how much (new task G1.12).
- **Heading rows need a fixed answer list** before the judge can be trusted on them: about a third
  of AQA knowledge rows on this sample.
- **Rows are coarse and claims are thin.** A typical row needs 3 to 10 facts; the library holds 1 or
  2 relations about the topic. Writing claims per row from the specification (task G1.4) is the
  way to move the number, not more keyword mapping.
