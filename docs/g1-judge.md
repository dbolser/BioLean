# G1 coverage script and the reading-back judge (task G1.2)

## Answer first

**Update, G1.11e (2026-12-12): the 152 Kimball statements are now offered to the selector** (section "Kimball
claims selectable" at the end). G1 stays 65.4 percent (197 of 301): the selector chose a Kimball claim for 3 rows and
none of them became whole.

**G1 is 12.6 percent (38 of 301 rows), after claims were written row by row for section 3.1
(task G1.4, last section).** 37 of the 53 knowledge rows of section 3.1 are said whole; the other
sections still rest on the textbook library, which states 1 row whole. The paragraphs below give
the state before G1.4.

Before G1.4, G1 was 0.3 percent (1 of 301 rows), after choosing claims with the judge in the loop
(task G1.12, below). One AQA 7402 knowledge row is said whole by its compiled Lean claims read back in English:
"copying of DNA happens during interphase". 97 rows (32.2 percent) are said in part, 50 have claims
that say none of the row, and 153 have no claim. With the keyword mapper alone it was 0 whole, 54 in
part, 58 none and 189 with no claim. (Before required facts, task G1.13 below, the mapper's count was
56 and 56: two heading rows fell from "in part" to "none" once their content was pinned.) OCR A keeps
the mapper's claims, as a check we do not tune to: 0 of 193 whole, 41 in part.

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
- **Heading rows need a fixed answer list** before the judge can be trusted on them: 121 of the 301
  AQA knowledge rows (next section).
- **Rows are coarse and claims are thin.** A typical row needs 3 to 10 facts; the library holds 1 or
  2 relations about the topic. Writing claims per row from the specification (task G1.4) is the
  way to move the number, not more keyword mapping.

## Heading rows and required facts (task G1.13)

**121 of the 301 AQA knowledge rows (40 percent) are headings**: the paraphrase names a topic or
sets a task and does not state the biology. For 80 of them, sections 3.1 to 3.5 and 3.7, the expected content
is now pinned as 497 required facts, and the judge marks each fact: 3.1 written by hand (G1.13), 3.2 and
3.3 by the merge route (G1.13b, G1.13c, below), 3.4, 3.5 and 3.7 the same way (G1.13d, e, g). Since G1.13f, h
all 121 are pinned (780 facts): 3.6 and 3.8 the same way (last section of this file).

```bash
uv run python scripts/coverage/facts.py           # heading rows and pinned facts, by section
uv run python scripts/coverage/facts.py --list    # every heading row
```

| section | knowledge rows | heading rows | with required facts | facts |
|---|---:|---:|---:|---:|
| 3.1 biological molecules | 53 | 12 | 12 | 73 |
| 3.2 cells | 41 | 20 | 20 | 122 |
| 3.3 exchange | 26 | 21 | 21 | 136 |
| 3.4 genetic information | 44 | 10 | 10 | 62 |
| 3.5 energy transfers | 26 | 5 | 5 | 29 |
| 3.6 response | 42 | 28 | 0 | |
| 3.7 genetics, populations | 31 | 12 | 12 | 75 |
| 3.8 gene expression | 38 | 13 | 0 | |
| all | 301 | 121 | 80 | 497 |

### Which rows are headings

`scripts/coverage/facts.py`, `is_heading`: a rule over our own paraphrase, so it needs no model and
no board wording, and it applies to a paraphrase written later.

1. The paraphrase opens with a question word or an instruction: how, why, what, explain, outline,
   account for, use, identify, and so on. "Understand that" and "recognise that" go on to state
   something, so only their "how", "why" and "which" forms count. 81 rows.
2. Or it opens with a noun that only names a topic (structure of, key features of, principles of)
   and has no colon or semicolon bringing in the content. 18 more rows.
3. All 301 rows were then read by hand. 24 headings the two patterns miss are listed by id with the
   reason ("Allopatric speciation and sympatric speciation."), and 2 rows they catch are listed as
   statements ("How fast an impulse travels depends on ...").

Some calls are close: a row that states half its content and names the rest ("how the nephron is
built and what it does: makes glomerular filtrate; ...") is kept as a heading.

The first-sight estimate of a third (16 to 17 of 50) was low because the sample held only rows that
already had mapped claims.

About 12 of the 121 are skills filed as knowledge ("tell apart a correlation from a cause-and-effect
link", three times; "fill in diagrams of the chromosomes"). Their facts can only be the knowledge
under the skill. Whether they belong in the G1 denominator is part of Dan's open question on skills.

### The file

`data/alevel/required_facts.tsv`: `board`, `spec_id`, `fact_id` (F1, F2, ... within a row), `fact`.
Rules for a fact, enforced by `tests/test_coverage_g1.py` where a test can:

- One sentence of at most 30 words that states one true thing at A-level depth: a structure, a
  relation, a cause, a quantity. No instructions.
- It stands alone. "This uptake" pointing at the fact before it is not allowed, because the judge
  marks each fact separately (Opus caught one such fact in the control below).
- Only what the row asks for. Each extra fact makes the row harder to say whole.
- Our own words, written from biology knowledge, not from the board, a textbook or a mark scheme.
  The copy test in `tests/test_alevel.py` now reads this file too; it caught one seven-word run.
- A section is written whole or not at all, so the file says which sections are done.

Section 3.1 was written by hand (Fable 5.2), 4 to 12 facts a row, 6.1 on average, then revised
after an independent review (one missing fact, one fact the row does not ask for, three that leaned
on a neighbour, one past belief stated as fact, one heading row the rule had missed). Two rows ask
nearly the same thing (how the structures of triglycerides and phospholipids give their properties;
account for the contrast), so their lists overlap. One row is open ("proteins met across the
course"); its six facts are a choice: enzyme, antibody, haemoglobin, channel, carrier, receptor.

### How the judge uses it

For a heading row with required facts the judge reads the row, the numbered facts and the claims,
and returns the ids of the facts the claims state. The verdict is then a rule, not the model's call:
"yes" when every fact is stated, "no" when none is, "partly" otherwise. `verdicts.tsv` has a new
column `facts_stated`. Plain rows, and heading rows with no facts yet, are judged exactly as before
and keep their saved verdicts: the hash covers the facts, so pinning or editing a row's facts makes
only that row stale. The fact prompt has its own version (`g1-facts-v1`).

Result on section 3.1: 5 of the 12 rows have mapped claims; 0 of their 39 facts are stated. Two of
the five had been "in part" under the old judging: a claim that the plant cell wall has a
beta-glucan part, and a claim that temperature raises reaction rate. Neither states a whole fact.

### Is Haiku good enough for facts (rule 5)

Two controls on the 12 rows, where the right answer is known (`data/alevel/judge/facts-*.tsv`):

| control | what the judge reads as claims | right answer | Haiku | Opus |
|---|---|---|---|---|
| whole | the row's own facts | every fact stated | 12 of 12 | not run |
| drop one | the facts with one left out | only that fact missing | 12 of 12 | 12 of 12 |

Cost for the 12 rows: Haiku $0.009, Opus $0.27. Haiku stays the judge. The controls use plain
English claims; they do not test stilted read-backs, where the 50-row comparison above still stands.

### Finishing the other seven sections (109 rows)

A blind trial on section 3.1: each model wrote facts for 11 rows from the paraphrase alone, and the
Opus fact judge marked how many of the hand-written facts each list states. (The trial ran on the
first draft, 11 rows and 69 facts, before the review; its lists were not kept.)

| writer | facts written | hand-written facts it states | cost of 11 rows |
|---|---:|---:|---:|
| Haiku | 94 | 39 of 69 (57 percent) | $0.01 |
| Sonnet | 107 | 55 of 69 (80 percent; 54 of 63 without the open row) | $0.13 |

- **Haiku is not good enough.** It misses close to half of the content.
- **Sonnet's facts were correct but too many and too wide**: 9.7 a row against 6.3, with material
  past A-level (glycine in collagen, Chargaff's ratios) and off the row (denaturation under "why
  enzymes are specific"). A longer list makes a row harder to say whole, so this lowers G1 unfairly.
- **Cost is not the constraint.** Sonnet writing 109 rows is about $1.30. An Opus pass that prunes
  and repairs each row is about $3.30. The two controls with Haiku are about $0.20. About $5 in all;
  writing with Opus instead would cost about the same as the Opus pass.

Recommended route, one section per task:

1. Sonnet writes, with the rules above and the 3.1 file as the example of grain, capped at 8 facts.
2. Opus reviews each row against the rules: drop anything past A-level or off the row, split
   compound facts, fix facts that lean on a neighbour.
3. Run the two Haiku controls and the copy test. Any row that fails "drop one" has facts that
   overlap or lean on each other: fix it. The control is not enough alone: it drops one fact a row,
   and the review of 3.1 found two leaning facts it had not dropped.
4. Before the first bulk section, a small sample: Sonnet plus Opus redo section 3.1 blind, and the
   result is scored against the hand-written file. Go ahead if it states at least 90 percent of the
   hand-written facts with at most 8 facts a row; record the result in `TODO.md`.
5. A person reads 20 rows across sections once (Dan's standing item: no person has checked yet).

Mark-scheme points (task G1.7) stay a separate check: they must not be committed, so they cannot be
the pinned list.

### The small sample before bulk writing (task G1.13a)

**No-go.** No route reached the bar (at least 90 percent of the hand-written facts stated, at most
8 facts a row). The best one, two writers merged by Opus, states 64 of the 73 hand-written facts
of section 3.1 (87.7 percent) written blind, and 65 (89.0 percent) when the writer also sees the
other half of section 3.1 as examples. Opus as judge is stricter: 59 of 73 (80.8 percent).

The models wrote from our paraphrase and their own knowledge only. They ran through the `claude`
CLI with no tools, so they could not read the board's wording, a textbook or the hand-written
facts. The exact prompts are in `scripts/coverage/write_facts.py` (`WRITE_SYSTEM_PROMPT`,
`PRUNE_SYSTEM_PROMPT`, `MERGE_SYSTEM_PROMPT`, `write_examples_prompt`). Every list, note and score
is kept in `data/alevel/trials/`, and `tests/test_write_facts.py` pins the numbers below.

| route | facts | most in a row | hand-written facts stated (Haiku judge) | cost of 12 rows |
|---|---:|---:|---:|---:|
| Sonnet writes | 84 | 8 | 59 of 73 (80.8 percent) | $0.15 |
| Sonnet writes, Opus prunes (the planned route) | 83 | 8 | 63 (86.3 percent); Opus judge 56 | $0.75 |
| Opus writes | 88 | 8 | 62 (84.9 percent) | $0.34 |
| Sonnet and Opus write, Opus merges | 86 | 8 | **64 (87.7 percent)**; Opus judge 59 | $1.12 |
| with half of 3.1 as examples ("xfold"): Sonnet writes | 88 | 9 | 56 (76.7 percent) | $0.25 |
| xfold: Opus writes | 88 | 8 | 60 (82.2 percent) | $0.54 |
| xfold: Sonnet writes, Opus prunes | 89 | 9 | 59 (80.8 percent) | $0.77 |
| xfold: Sonnet and Opus write, Opus merges | 85 | 8 | **65 (89.0 percent)** | $1.34 |

"xfold" is the planned condition for sections 3.2 to 3.8, where the writer sees a section already
pinned as its example of grain. To keep 3.1 blind, it was split by topic: the 3.1.4 rows were
written with the other six rows as examples, and the other six with the 3.1.4 rows. (3.1.8-3 shares
haemoglobin and pH with 3.1.4, so a little leaks.) The examples did not help.

The trial cost $4.40 in all, scoring and the extra routes included. Run-to-run noise was not
measured; the routes differ by 1 to 5 facts, which may be within it.

**What is missed.** The two lists miss different facts. Together, Opus-pruned and Opus-written
state 70 of 73, which is why merging was tried. My own check of the 9 facts the blind merge
misses: 4 are really missing (triglycerides gather into droplets in water; iron in each haem binds
one oxygen; a carrier protein changes shape; receptors). 5 are close calls where Haiku wants the
exact detail: "charged", "between polar R groups", "in proportion to", "the active site changes
shape", "every nucleotide has a phosphate". Counting those 5 as stated gives 69 of 73
(94.5 percent). On the facts Haiku marks as stated in the pruned list, I read 6 rows and agreed
with every mark but one, which was lenient ("barrier to water-soluble substances" for "barrier to ions and polar
molecules").

**Why: the model facts are fatter.** The models stay under the cap of 8 a row by packing two or
three statements into one fact. Their facts average about 23 words (22.6 to 24.5); the hand-written
facts average 18 words. Some break the 30-word limit: 9 of Sonnet's blind facts, 5 of its xfold facts. Each list totals about 2,000 words, against 1,300 for the hand-written list. Turned the
other way round, the hand-written list states only 35 of the 86 merged facts (41 percent; Haiku,
`3.1-merged-opus-reverse-haiku.tsv`), because each model fact carries extra detail. This matters
beyond the trial: G1 counts a row only when every fact is stated in Lean, and every extra clause is
one more thing to state. The cap itself is tight: two of the 12 hand-written rows have 10 and 12
facts.

**Off-row and past A-level.** I read the two merged lists. Each has 1 to 4 facts off the row: the
metabolic water from oxidising fat, what a nucleotide is made of, antibodies clumping pathogens,
specificity under the induced-fit row. Each also has about 3 close calls, such as denaturation
under "structure of proteins met across the course". None is clearly past A-level. Opus's pruning
removed Sonnet's few facts that went past A-level (Vmax, glycogen in fungi, the tetranucleotide
pattern). It also added the metabolic water fact.

**Pruning hardly prunes.** Opus turned 84 Sonnet facts into 83: it reworded 53, added 4 and kept
the rest. In the xfold run it left 9 facts on one row, over the cap.

**Copy test.** It flags 1 of the 691 facts written in the trial: a 7-word run that is a whole
short OCR statement. It is replaced by "[...]" in `3.1-pruned-opus.tsv`. The score for that row
was computed before the replacement. `write_facts.py` now replaces such runs when it writes a
list, and the copy test reads every file in `data/alevel/trials/`.

**What was tried next:** atomic facts, task G1.13a2, below. The other option is to accept the
merge route at 88 to 89 percent and rely on the person check (step 5 above). That is Dan's call.

```bash
W="uv run python scripts/coverage/write_facts.py"; T=data/alevel/trials
$W write --section 3.1 --model claude-sonnet-5-5 --out $T/3.1-written-sonnet.tsv
$W write --section 3.1 --model claude-opus-5-5 --out $T/3.1-written-opus.tsv
$W prune --model claude-opus-5-5 --draft $T/3.1-written-sonnet.tsv --out $T/3.1-pruned-opus.tsv
$W prune --model claude-opus-5-5 --draft $T/3.1-written-sonnet.tsv $T/3.1-written-opus.tsv --out $T/3.1-merged-opus.tsv
$W score --model haiku --draft $T/3.1-merged-opus.tsv --out $T/3.1-merged-opus-score-haiku.tsv
$W score --model haiku --reverse --draft $T/3.1-merged-opus.tsv --out $T/3.1-merged-opus-reverse-haiku.tsv
# xfold: each half written with --only <its spec ids> --examples data/alevel/required_facts.tsv,
# the two halves joined into one file, then pruned, merged and scored as above
$W report $T/3.1-merged-opus.tsv $T/3.1-merged-opus-score-haiku.tsv
```

### Atomic facts, run twice (task G1.13a2)

**No-go, and worse than G1.13a.** The writers and the merger were asked for atomic facts: one
statement each, about 20 words at most, and more than 8 facts only on a row that names many items
(`write_facts.py --atomic`, prompts `g1-*-v2`). The merge route (Sonnet and Opus write, Opus
merges, Haiku scores) ran twice on the 12 heading rows of section 3.1. The bar: in both runs at
least 90 percent of the 73 hand-written facts stated, and no row more than 1.5 times its
hand-written count.

| run | facts | most in a row | rows over 1.5 times | hand-written facts stated (Haiku; second Haiku pass) | merged facts the hand-written list states | route cost |
|---|---:|---:|---:|---:|---:|---:|
| G1.13a merge (v1 prompts) | 86 | 8 | 2 | 64 (87.7 percent); 64 | 35 of 86 (41 percent) | $1.12 |
| atomic, run 1 | 123 | 17 | 8 | 58 (79.5 percent); 60 | 72 of 123 (58.5 percent) | $1.04 |
| atomic, run 2 | 128 | 19 | 8 | 60 (82.2 percent); 59 | 72 of 128 (56.2 percent) | $1.06 |

Single writers, atomic: Sonnet 57 and 59, Opus 56 and 58. The trial cost $2.26 in API calls
(writing, merging and all scoring). Every list, note and score is in `data/alevel/trials/`
(`3.1-atomic-r1-*`, `3.1-atomic-r2-*`), and `tests/test_write_facts.py` pins the numbers.

- **The facts did get atomic,** about 15 words against 23 (hand-written: 18), and only 3 to 5 of
  each list run past 20 words. But the lists grew to 1.7 times the hand-written count, so 8 of 12
  rows break the 1.5 times bar. G1 counts a row only when every fact is stated in Lean, so a longer
  list makes G1 harder. The G1.13a merge also breaks that bar, on 2 rows.
- **Fewer hand-written facts stated, not more.** The hand-written facts often hold two details
  ("non-polar and has no charged group"); atomic model facts state one detail each, and the judge
  wants every detail. Reverse scoring improved (41 to 57 percent): the hand-written list now states
  more of the model's facts.
- **Noise.** The two runs differ by 2 in the total, but only 52 hand-written facts are stated in
  both; 14 are stated in one run only. Scoring the same list again with Haiku moves 3 or 4 facts and
  the total by 1 or 2 (the G1.13a merge rescored at 64 again). So 88 against 90 is within the noise
  of one run.
- **Off-row facts are few.** Two independent readers (Opus agents, reading each fact against the
  row's paraphrase, one strict and one reading as a teacher) labelled every merged fact. Run 1:
  strict reader 4 off the row, teacher 0, both 0. Run 2: 2, 1 and 1 (pH breaking ionic bonds, filed
  under the protein-bonds row). None past A-level, none wrong. The extra facts are on the row: the
  models split the content finer than the hand-written list, not wider.
- **Most misses are close calls.** A third reader checked each hand-written fact Haiku marked as
  missed. Run 1: 3 really missing, 12 close calls (a detail such as "charged", "in proportion" or
  "three phosphate groups" left out). Run 2: 2 really missing, 10 close calls, 1 the judge got
  wrong. Counting close calls as stated, run 1 states 70 of 73 and run 2 71; the G1.13a merge,
  checked by hand, 69. These readers are models, not a person.

**Conclusion.** Atomic prompts do not help; `write_facts.py` keeps the v1 prompts as its default.
Every route tried states all but 2 to 4 of the 73 hand-written facts in substance. What separates
88 from 90 percent is grain (how many details one fact holds) and the judge's strictness on detail,
and that gap is inside the run-to-run noise. Hand-writing the other 109 rows would buy agreement
with one author's grain, not more biology. The better route is for Dan to accept the G1.13a merge
route (v1 prompts) at about 88 percent, with the person check of 20 rows as the safeguard. It
costs about $10 for the 109 rows, plus about $0.20 for the Haiku controls.

```bash
W="uv run python scripts/coverage/write_facts.py"; T=data/alevel/trials
for r in 1 2; do
  $W write --atomic --section 3.1 --model claude-sonnet-5-5 --out $T/3.1-atomic-r$r-written-sonnet.tsv
  $W write --atomic --section 3.1 --model claude-opus-5-5 --out $T/3.1-atomic-r$r-written-opus.tsv
  $W prune --atomic --model claude-opus-5-5 --draft $T/3.1-atomic-r$r-written-sonnet.tsv $T/3.1-atomic-r$r-written-opus.tsv --out $T/3.1-atomic-r$r-merged-opus.tsv
  $W score --model haiku --draft $T/3.1-atomic-r$r-merged-opus.tsv --out $T/3.1-atomic-r$r-merged-opus-score-haiku.tsv
  $W score --model haiku --reverse --draft $T/3.1-atomic-r$r-merged-opus.tsv --out $T/3.1-atomic-r$r-merged-opus-reverse-haiku.tsv
done
# -offrow.tsv and -misses.tsv are the readers' labels; -score-haiku2.tsv is the second Haiku pass
```

### Sections 3.2 and 3.3 by the merge route (tasks G1.13b and G1.13c)

Dan's decision D16 (2026-12-13): write the facts for the 109 heading rows of 3.2 to 3.8 by the G1.13a merge route
with the v1 prompts, and have a person check 20 rows. This is the first bulk run: 3.2 (20 rows) and 3.3 (21 rows).

**Route.** Sonnet and Opus each write facts for every heading row with the 12 rows of 3.1 as the examples of grain
(`--examples`), Opus merges the two drafts, the merged list is pinned whole. Then the two Haiku controls, the copy
test, the claim selector (it reads the facts, so the 41 rows' choices were made again) and the judges. The `claude`
CLI could not log in, so every call went through the subagent route (`--pending`, now in `write_facts.py` too):
the script writes the calls, subagents of the asked model (Sonnet, Opus, Haiku) answer them, `fill` caches the
answers. API spend $0; about 2.5 million subagent tokens, mostly prompt.

| section | rows | Sonnet wrote | Opus wrote | merged | dropped or reworded after reading | pinned | most in a row |
|---|---:|---:|---:|---:|---:|---:|---:|
| 3.2 | 20 | 125 | 131 | 126 | 4 dropped | 122 (6.1 a row) | 8 |
| 3.3 | 21 | 136 | 141 | 140 | 4 dropped, 1 reworded | 136 (6.5 a row) | 8 |

3.1's hand-written list has 6.1 facts a row. Every draft, merge note and list is in `data/alevel/trials/` (`3.2-*`,
`3.3-*`); the pinned facts are in `required_facts.tsv`.

**Checks.**

- Copy test: one fact (lysosomes) shared a run of words with the board's statement and was redacted to "[...]" by
  the writer; reworded by hand before pinning. Nothing else flagged.
- An independent Opus reader per section labelled every fact (wrong, off the row, past A-level, leaning on another
  fact). It flagged 9 of 266; I checked each against the row's paraphrase and agreed. Dropped as off the row:
  cytokinesis under "what cells look like at each mitotic stage", cytokines and cytotoxic killing under "what
  antigen-presenting cells do", antigen-antibody complexes under antibody structure, body shape under "how size
  affects the ratio", and three lines of phloem evidence that are not ringing or tracer results (aphid sap, metabolic
  inhibitors, sieve plates). Reworded as misleading: "a narrow capillary lumen slows blood" now says it presses red
  cells against the wall, shortening the diffusion distance. Nothing was past A-level or wrong otherwise.
- Haiku controls: given the row's own facts as claims, it finds all of them on all 41 new rows; with one fact left
  out it misses exactly that one on all 41 (`facts-control-haiku.tsv`, `facts-drop-haiku.tsv`, 53 rows with 3.1).

**Result. G1 210 to 202 of 301 (69.8 to 67.1 percent; in part 50 to 38, not at all 10 to 33, no claim 31 to 28).**
Every plain row is still whole. The 8 rows lost are all heading rows that the judge had called whole when it chose
the content itself: 3.2.4-4, -5, -7, -8, -9 and -11 (the immune rows G1.12j to l wrote claims for) and 3.3.1-1 and
-3. Their claims state some of the pinned facts but not all. Of the 34 heading rows of 3.2 and 3.3 with claims, the
claims state 15 of 217 facts (14 in 3.2, 1 in 3.3): those claims were picked for the old judging, not written to
these facts. 3 rows gained claims from the selector rerun (3.2.1.3-1, 3.2.4-13, 3.3.4.1-10). 3.2.4-11's draws now
agree, so 5 rows take the Opus tie-break, not 6.

Opus as second judge (`written-3.2-opus.tsv`, `written-3.3-opus.tsv`, one draw): the same verdict as Haiku on 37 of
40 judgeable rows of 3.2 and 18 of 20 of 3.3. It calls 3.2.4-8 (what an antibody is) whole where Haiku says in
part, and is stricter on 3.2.3-6 and 3.2.4-2.

**What it means.** Pinning makes the measure honest, not lower biology: the judge can no longer pass a heading row
on the part it happened to think of. The rows now need claims written to their facts, the same recipe as G1.12j to l
but against a fixed list (task G1.13j). The 20 rows for the person check are listed in `TODO.md` under "Blocked on
Dan".

```bash
W="uv run python scripts/coverage/write_facts.py"; T=data/alevel/trials; P=/tmp/g1   # any scratch directory
E="--examples data/alevel/required_facts.tsv"   # with only 3.1 pinned at the time
$W write --section 3.2 --model claude-sonnet-5-5 $E --out $T/3.2-written-sonnet.tsv --pending $P/ws.json
$W write --section 3.2 --model claude-opus-5-5 $E --out $T/3.2-written-opus.tsv --pending $P/wo.json
uv run python -m biolean.model_calls split $P/ws.json $P/b --size 10   # one subagent per batch, then `fill`
# rerun the same two lines (all cached), then merge the same way:
$W prune --model claude-opus-5-5 --draft $T/3.2-written-sonnet.tsv $T/3.2-written-opus.tsv --out $T/3.2-merged-opus.tsv --pending $P/m.json
# copy the merged facts into required_facts.tsv, then the controls, selector and judges, each with --pending:
J="uv run python scripts/coverage/judge.py run --model haiku --facts-only --control --draws 1"
$J --out data/alevel/judge/facts-control-haiku.tsv; $J --drop-one --out data/alevel/judge/facts-drop-haiku.tsv
uv run python scripts/coverage/select_claims.py run --model haiku
uv run python scripts/coverage/judge.py run --model haiku --out data/alevel/judge/verdicts.tsv
uv run python scripts/coverage/judge.py run --model opus --board AQA --section 3.2 --draws 1 --out data/alevel/judge/written-3.2-opus.tsv
```

### Sections 3.4, 3.5 and 3.7 by the merge route (tasks G1.13d, G1.13e, G1.13g)

The same route and commands as 3.2 and 3.3 (above), with all 53 rows of 3.1 to 3.3 as the examples of grain, every
call through `--pending` (subagents of the asked model). The board wording (`source/spec_verbatim.tsv`) has to be
regenerated in a new worktree first (`data/alevel/README.md`); `write` refuses to run without it.

| section | rows | Sonnet wrote | Opus wrote | merged | dropped or reworded after reading | pinned | most in a row |
|---|---:|---:|---:|---:|---:|---:|---:|
| 3.4 | 10 | 61 | 59 | 62 | 2 reworded | 62 (6.2 a row) | 8 |
| 3.5 | 5 | 26 | 30 | 30 | 1 dropped | 29 (5.8 a row) | 8 |
| 3.7 | 12 | 68 | 73 | 75 | none | 75 (6.2 a row) | 8 |

**Checks.**

- Copy test: one fact (3.4.3-6, meiosis makes cells that differ from each other and from the parent) shared a run of
  words with the board's statement in both drafts and was redacted to "[...]"; reworded by hand before pinning.
- An independent Opus reader per section labelled every fact (`trials/3.x-merged-opus-reader.tsv`). It flagged 3 of
  167, none in 3.7; I agreed with all three. Dropped as off the row: why farmers add fertiliser, under "environmental
  problems caused by fertiliser use". Reworded as misleading: "messenger RNA has no hydrogen bonds between its bases"
  (real mRNA pairs in places) now says it is linear, not folded into a fixed shape as tRNA is. Reworded as leaning on
  another fact: the redacted fragment above.
- Haiku controls: given a row's own facts as claims, it finds all of them on all 27 new rows; with one fact left out it
  misses exactly that one on all 27 (80 rows with 3.1 to 3.3).

**Result. G1 202 to 195 of 301 (67.1 to 64.8 percent; in part 38 to 40, not at all 33 to 41, no claim 28 to 25).**
Every plain row is still whole. The 7 rows lost are heading rows the judge had called whole on content it chose itself:
3.4.2-2 (mRNA and tRNA structure), 3.4.3-5 (chromosomes after meiosis I and II), 3.4.3-8 (random fusion of gametes),
3.4.4-3 (natural selection), 3.4.4-10 (selection in an unfamiliar case), 3.7.2-3 (gene pool, allele frequency) and
3.7.3-9 (why one population varies). 3.4.3-6 (mitosis against meiosis) stays whole: its G1.12j claims state all 5 facts.
3 rows gained claims from the selector (3.4.3-7, 3.5.4-3, 3.7.3-7), none whole. Of the 22 new pinned rows with claims,
the claims state 25 of 136 facts (3.4 19 of 62, 3.5 0 of 24, 3.7 6 of 50); 5 rows have no claim (3.5.4-4, 3.7.1-8,
3.7.3-4, -8, -10).

Opus as second judge (`written-3.4-opus.tsv`, `written-3.5-opus.tsv`, `written-3.7-opus.tsv`, one draw): the same
verdict as Haiku on 40 of 44 judgeable rows of 3.4, 25 of 25 of 3.5 and 26 of 27 of 3.7. It calls 3.4.3-6 in part,
not whole: it reads "daughter cells identical to the parent" as not saying identical to each other (F3).

**What it means.** As for 3.2 and 3.3: the rows now need claims written to their facts (task G1.13k). 3.5's four
heading rows state none of their facts: the nitrogen cycle, saprobionts and eutrophication rows have only a claim or
two each.

## Choosing claims with the judge in the loop (task G1.12)

**Answer: the claims we have state one more AQA knowledge row whole, not more.** G1 goes from 0 to
0.3 percent (1 of 301). Better-chosen claims do move rows into "in part": 97 rows, up from 54. The
library, not the mapper, is what keeps rows from "yes": the library holds 1,965 short relations, and
a typical row needs several facts that none of them states.

| outcome (AQA knowledge rows) | keyword mapper | mapper plus selector |
|---|---:|---:|
| whole | 0 | **1** |
| in part | 54 | 97 |
| none | 58 | 50 |
| no claim | 189 | 153 |

The one whole row is AQA 3.2.2-3, "copying of DNA happens during interphase". The mapper had found
"DNA replication part of S phase" and "interphase part of cell cycle" (in part); the selector added
the claim "DNA replication happens during interphase".

```bash
uv run python scripts/coverage/select_claims.py show AQA 3.2.2-3      # what the selector reads for one row
uv run python scripts/coverage/select_claims.py run --model haiku     # only rows whose input changed
uv run python scripts/coverage/judge.py run --model haiku --out data/alevel/judge/verdicts.tsv
uv run python scripts/coverage/g1.py
```

How it works (`scripts/coverage/select_claims.py`):

1. **Retrieve.** BM25 (a standard word-overlap ranking that weights rare words more) over every
   compiled claim's read-back and its textbook sentence. The query is our paraphrase of the row plus
   its pinned required facts. The 20 best claims that read back differently from each other (many
   textbook sentences compile to the same claim) join the mapper's own claims as candidates.
2. **Select.** Haiku reads the row, its required facts and the candidates' read-backs (never the
   textbook sentences) and chooses the smallest set that states as much of the row as it can.
   Saved to `data/alevel/judge/selected.tsv` with a hash of what it read.
3. **Judge.** A row's claims are now the mapper's followed by any the selector added; the ordinary
   judge (`judge.py`, unchanged prompts) rules on them in a separate call. Adding claims can only
   help: the judge ignores extra claims.

Only AQA knowledge rows are selected. The judge-choice runs of G1.2 (`sample50-*`, `control50-*`)
still read the mapper's claims alone (`judge.load_rows(selected=False)`).

**Sample first.** The 12 section-3.1 rows with required facts and 30 others (seed 20261212): no row
reached "yes"; 10 rows gained claims where the mapper had none, and 5 of them went to "in part". Cost
$0.05. The full run was then cheap enough to do at once.

**Cost of the full run:** $0.26 for selection (301 rows, $0.0009 a row) and $0.09 to rejudge
the 100 rows whose claims changed. $0.35 in all.

What the run says about the parts:

- **The selector is looser than the judge.** It chose claims for 126 rows; the judge called 97 of
  them "in part", 1 "yes" and 28 "no". Only the judge's verdict counts.
- **Retrieval depth matters a little.** Of the 181 claims the selector added, 105 came from the top
  5 candidates and 17 from ranks 16 to 20, so a deeper list (40) might find a few more "in part"
  claims. It is unlikely to find "yes" rows: for 175 rows the selector chose nothing from 20
  candidates.
- **Required facts.** Three more of the 12 pinned section-3.1 rows now have claims (8 of 12); still
  none of their 56 facts is stated whole.

## Claims written per row (task G1.4)

**Answer: writing claims for the rows works. Section 3.1 (biological molecules) goes from 0 to 37 of
53 knowledge rows said whole, and G1 from 0.3 to 12.6 percent (38 of 301).** 391 claims were written
in the existing core, all compile, and each is mapped to the rows it was written for. 15 rows are
said in part and 1 has no claim.

| section 3.1, 53 knowledge rows | whole | in part | no claim |
|---|---:|---:|---:|
| 41 plain rows | 35 | 5 | 1 |
| 12 heading rows (73 required facts) | 2 | 10 | 0 |
| all | **37** | 15 | 1 |

58 of the 73 required facts are stated (0 before).

**Second judge.** Opus read the same 52 rows and claims (`data/alevel/judge/written-3.1-opus.tsv`,
`judge.py run --model opus --board AQA --section 3.1`): 39 whole, against Haiku's 37. The two give
the same verdict on 44 of 52 rows and both say "whole" on 34. Haiku stays the judge.

**Noise.** The count moved by 2 rows on a rerun with the same written claims. A review fix changed
two claims, the selector was rerun, and two rows it then fed differently went from whole to in part:
3.1.3-5 (the judge now wants "takes the place of one fatty acid" said outright) and 3.6.4.1-2. So
read 37 as 37, give or take 2.

```bash
uv run python scripts/alevel/emit_written.py     # data/alevel/written/*.tsv -> BioLean/Lib/ALevel/*.lean
scripts/dev/lake.sh build ALevel                 # 2 modules, about 20 seconds
uv run python scripts/coverage/select_claims.py run --model haiku
uv run python scripts/coverage/judge.py run --model haiku --out data/alevel/judge/verdicts.tsv
uv run python scripts/coverage/g1.py
```

### How the claims are written

- `data/alevel/written/aqa-3.1.tsv`: one claim a line: its id, the rows it was written for, the
  Lean term, and a sentence in our own words saying what it is meant to state (the judge never reads
  the sentence). `data/alevel/written/entities.tsv` lists the 276 terms the claims use.
  `scripts/alevel/emit_written.py` turns both into `BioLean/Lib/ALevel/Entities.lean` and
  `AQA31.lean` (a new default Lake target, `ALevel`).
- A row's claims are now the mapper's, then the selector's, then the ones written for it
  (`judge.load_written`). The selector was rerun too, because it retrieves over every compiled claim.
- The required facts were the checklist for the 12 heading rows; the paraphrase for the 41 plain rows.
- No core file changed. The read-back gained one form: `Entity.refine`, which the core already had,
  now reads back as "glycerol (part of triglyceride)". It is needed for "in a triglyceride, glycerol
  is bonded to ...": context by `inCtx` has no slot for "as part of this molecule".
- The statements carry **no evidence**. G1 counts what is stated. Kimball's claims (PR 37) were not
  on main when this was written, so attaching a source sentence to each claim is a next step.

### How much rests on local terms

**181 of the 276 terms are local (`BLN:`), and 277 of the 391 claims use at least one.** 66 terms are
reused from the textbook rounds and 29 are new ontology terms (ChEBI, GO, PATO, PO, UBERON), looked
up by exact label in OLS. The local terms are 71 qualities and conditions ("rise in temperature below
the optimum", "activation energy of the catalysed reaction"), 48 chemical things (bonds, groups,
"bond between R groups"), 36 processes ("condensation of two amino acids"), 16 proteins by role
("carrier protein") and 10 sites ("active site of an enzyme").

The rule for a local label is that it names a thing, a process or a quality, as an ontology term
would, and does not state a fact; a test rejects labels with a verb such as "is" or "has". Even so,
this is where the result is softest. A claim such as "rise in temperature below the optimum
increases rate of an enzyme-catalysed reaction" is one `effect` between two local terms: Lean checks
its shape, but the judge reads most of the biology from the two labels. Nothing chains through
these terms and no ontology places them, so they state the row and do little else yet.

### What the core could not say (rule 4)

From the rows said in part and the 1 row with no claim (3.1.3-5 is the judge's noise, above, and is left out):

| missing | example | rows held back |
|---|---|---:|
| a reason joining two claims ("so", "because") | starch is insoluble, *so* it does not change the water potential; one reaction per enzyme *because* only its substrate fits | 4 (3.1.2-8, 3.1.3-6, 3.1.4.2-4, 3.1.5.1-6) |
| position or direction inside a molecule | the hydroxyl group on carbon 1 points below the ring; every second glucose is turned over; a phosphate joins two sugars | 3 (3.1.2-4, 3.1.2-8, 3.1.8-3) |
| a number on a relation other than "has part", "many", "in proportion" | each iron ion binds one oxygen molecule; the rate rises in proportion; many weak hydrogen bonds; an enzyme catalyses one kind of reaction (`count` means parts, so it must not be used for this: review of PR 40) | 3 (3.1.4.1-6, 3.1.4.1-9, 3.1.4.2-5), and 3.1.4.2-4 again |
| what scientists once believed | ideas about how enzymes work have changed; DNA was once thought too simple | 2 (3.1.4.2-6, 3.1.5.1-6) |
| "only" | amino acids differ only in the R group | 1 (3.1.4.1-1) |
| a label that is not the everyday name | cellulose is grounded to CHEBI:18246, which reads back as "(1->4)-beta-D-glucan" | 1 (3.1.2-7) |
| not a gap: the claims were not written well enough | the active site moulds round the substrate; RNA is fairly short; glucose, galactose and fructose as the usual monomers | 3 (3.1.2-1, 3.1.4.2-2, 3.1.5.1-5) |

Two rows are held back twice (3.1.2-8, 3.1.5.1-6). Would one new term or relation remove a class
of rows?

- **A reason link is the one construct worth a prototype.** `mediatedBy` already says "A raises T by
  way of M" and carried 8 such facts. It cannot join a relation or a null result to its reason. A
  claim "C1 because C2" over two existing claims would cover those 4 rows and, by the look of the
  other sections' rows ("how structure suits function" occurs across 3.2, 3.3 and 3.6), many more.
- **A reaction former would remove about 15 local process terms**, not rows: "condensation of
  glycerol with three fatty acids" is a local name whose inputs and outputs are then stated by
  `consumes` and `produces`. A process built from its inputs and outputs would name itself.
- **A condition on a quantity would remove about 20 local quality terms**: "temperature above the
  optimum", "substrate concentration below saturation". Today each is a label.
- Position inside a molecule belongs to chemistry identifiers (ChEBI, InChI), not to this core.
- History of ideas is what the `Rivalry` layer holds, but it is not a claim and has no read-back.

### Cost

- Wall clock: 25 minutes from claiming the task to the judged result, one Fable 5.2 session (plus
  about 10 for the merge with main and the review fixes). About
  half went on reading the repository, so a second section should take less.
- Model calls through the `claude` CLI: about $1.85. The selector over all 301 rows $0.30, the Haiku
  judge on the 120 rows whose claims changed $0.11, and the Opus second opinion on 52 rows $1.45.
  Without the Opus check it is $0.40, under one cent a row.
- The Fable session's own usage is not measured here.
- Per row of section 3.1: 7.4 claims and 3.4 new local terms.

### Next

- Finish section 3.1: three rows need only better claims (3.1.2-1: say that glucose, galactose and
  fructose are monomers of carbohydrates; 3.1.4.2-2: the active site moulds round the substrate and
  the enzyme is free to act again; 3.1.5.1-5: RNA is short). The other 12 wait on the gaps above; 3.1.3-5 may come back on a rerun.
- Attach a source to each written claim (Kimball, `data/textbook/kimball/claims/`, merged since as PR 37).
- Sections 3.2 to 3.8 need their required facts first (G1.13b to h, Dan's call) for 109 heading rows;
  their 139 plain rows can be written now.

## Section 3.2, plain rows (task G1.9a; Opus as writer)

**Answer: all 21 plain rows of section 3.2 (cells) are said whole, and G1 goes from 12.6 to 20.3 percent
(61 of 301).** 148 claims in `data/alevel/written/aqa-3.2.tsv`, written by Opus 5.5 by the G1.4 route; all
compile at the first build. 20 of the 21 rows are new (3.2.2-3, "DNA is copied in interphase", was whole
before). The 20 heading rows of 3.2 wait for their required facts (G1.13b).

| section 3.2 | rows | whole (Haiku) | whole (Opus) |
|---|---:|---:|---:|
| plain rows | 21 | 21 | 20 |

**Second judge.** Opus read all 37 judgeable rows of 3.2 (`data/alevel/judge/written-3.2-opus.tsv`): the same
verdict as Haiku on 36. The one difference is 3.2.1.3-5 ("scientists long had to tell organelles from
artefacts"): the claims say some structures in micrographs are artefacts of preparation, not that it was a
problem for scientists over time. That is history of ideas, which the core cannot say (as 3.1.4.2-6).

Opus's first reading found two more rows short, and one round of fixes closed them: 3.2.2-11 now also says a
virus particle is not alive (the row gives it as the reason viruses do not divide; the "because" is still
missing, C12), and 3.2.4-1 now says a cell's surface molecules are specific to its cell type and identify it.

**Noise.** The selector reruns over every row when the library grows, so other rows move: 3.1.3-5, 3.1.8-3,
3.4.3-5 and 3.6.4.1-2 went to whole and 3.1.3-9 from whole to in part; required facts stated in 3.1 went from 58
to 57. G1's 61 is 38 + 20 + 3 of this noise. `judge.py run` now drops the verdict of a row left with no claim.

### Rule 5: Opus as writer

| | G1.4, section 3.1 (Fable 5.2) | G1.9a, section 3.2 (Opus 5.5) |
|---|---|---|
| plain rows whole (Haiku) | 35 of 41 | 21 of 21 (Opus judge: 20) |
| claims per row | 7.4 | 7.0 |
| new local terms per row | 3.4 (181 over 53 rows) | 1.1 (23 over 21 rows) |
| time to the judged result | 25 minutes | 11 minutes (about 5 reading, 6 writing and running) |

Opus is good enough as the writer for sections 3.3 to 3.8. The comparison flatters 3.2: its plain rows are
mostly lists of parts and steps (what a prokaryote has, what binary fission does), which the core says directly,
while 3.1's harder plain rows needed reasons and positions inside molecules. Most new terms here are ontology
terms (57 of 80: CL cells, GO processes and components, CHEBI roles, PATO qualities; ids outside the pinned closure checked in OLS),
and the local ones are processes no ontology names ("simple diffusion across a membrane", "binary fission") and
a few classes ("pathogen", "monoclonal antibody").

How the cell rows were written, for the next sections:

- Context, not new terms: "prokaryotic ribosome" is `ribosome.inCtx { cellType := prokaryotic cell }`, "new
  daughter cell" is `prokaryotic cell.refine formed_as_result_of binary fission`, "T cell activation" is `cell
  activation.inCtx { cellType := cytotoxic T cell }`.
- Scope claims that would clash: "cell division makes two eukaryotic cells" is stated for cell division in a
  eukaryotic cell, since binary fission is a cell division too.
- `emit_written.py` gained nine relation names (`partof`, `occurs`, `during`, `precedes`, `after`, `surrounded`,
  `particip`, `hasp` for has participant, `regulates`).

### Cost

- Model calls: selector over all 301 rows twice ($0.28 each), the Haiku judge on the rows whose claims changed,
  and Opus on 37 rows ($0.80): about $2 in all.

## Section 3.4, plain rows (task G1.9c; Opus as writer)

**Answer: all 34 plain rows of section 3.4 (genetic information, variation and relationships between organisms) are
said whole, by Haiku and by Opus, and G1 goes from 20.3 to 33.9 percent (102 of 301).** 208 claims in
`data/alevel/written/aqa-3.4.tsv`, all compiled at the first build. The 10 heading rows of 3.4 wait for their required
facts (G1.13d); two of them (3.4.3-6, mitosis against meiosis, and 3.4.4-10, selection in an unfamiliar case) are now
said whole by Haiku through claims the selector took from the new rows (Opus: 3.4.4-10 only), and one (3.4.3-5) fell
to in part.

| section 3.4 | rows | whole (Haiku) | whole (Opus) |
|---|---:|---:|---:|
| plain rows | 34 | 34 | 34 |
| heading rows judged as plain | 8 | 2 | 1 |

**The gain of 41 rows:** the 34 plain rows of 3.4 (none was whole before), 2 heading rows of 3.4, and 7 rows elsewhere
that the selector rerun moved to whole (3.1.4.1-1, 3.1.4.1-9, 3.5.2-4, 3.6.4.2-1, 3.7.1-3, 3.7.3-3, 3.8.1-3), less
3.1.4.1-7 and 3.4.3-5. Required facts stated in 3.1 went from 57 to 59. A selector rerun moves a few rows either way.

**First reading and one round of fixes.** Before the selector rerun, Haiku said 30 of the 34 plain rows whole and Opus
30. Six rows were short for one judge or both, and one round closed them: "large parts" of nuclear DNA are non-coding
(now: most of it is), introns interrupt genes (now: an intron is part of the gene), the genome is every gene and the
proteome every protein a cell makes (the claims now run both ways), cells from meiosis differ from one another (now
said, not only from the parent), genetic diversity is needed for selection (now: no selection in a genetically uniform
population), biodiversity at every scale (an ecosystem between habitat and planet), and the move from traits to
sequencing (assessment by sequencing came after assessment from characteristics).

**Section 3.2's second judge, re-run.** The selector rerun changed the claims of 16 judgeable rows of 3.2; Opus read
them again (`written-3.2-opus.tsv`): 21 of 21 plain rows whole, the same verdict as Haiku on all 35 judgeable rows
(3.2.1.3-5, the history-of-science row Opus held back before, is now whole for both).

**Review of the claims (bare claims are universal).** Two Opus reviewers read all 213 claims against their intended
meaning and found 33 points; 31 were fixed and 2 declined (AQA itself says adaptation drives evolution, and "has
characteristic" is the core's nearest relation for a species' binomial name). Most were bare claims false for some
member: "transcription outputs mRNA" (not for rRNA or tRNA genes; now said of transcription of a protein-coding gene,
in a prokaryote directly, in a eukaryotic nucleus via pre-mRNA), "every DNA triplet codes for an amino acid" (stop
triplets; now "in most cases"), universal length comparisons between DNA of different origins (ciliate
nanochromosomes, plant mitochondria), "every mating gives fertile offspring", "every assessment of diversity uses all
four kinds of data", and "agriculture lowers biodiversity" (now "in most cases"). Five claims were dropped as wrong or
redundant (an allele is not a gene; the habitat and ecosystem size order is not the row's). 208 claims remain; the
selector and both judges were rerun on every row whose input changed, and no row of 3.4 was lost.

**Route.** The `claude` CLI login has expired, so the selector (261 rows) and both judges ran through C13's pending
route (`biolean/model_calls.py`): 10 Haiku subagent batches for the selector, 7 Haiku and 2 Opus batches for the judge.
Answers are recorded as model `haiku (agent)` or `opus (agent)` at cost 0. The first reading above was done the same
way by hand before C13 merged.

```bash
P=/tmp/g1   # any scratch directory
uv run python scripts/coverage/select_claims.py run --model haiku --pending $P/sel.json
uv run python -m biolean.model_calls split $P/sel.json $P/sel --size 27   # prints one subagent brief per batch
# one Haiku subagent per batch writes <batch>.answers.json; join them into $P/sel-answers.json
uv run python -m biolean.model_calls fill $P/sel.json $P/sel-answers.json --model haiku
uv run python scripts/coverage/select_claims.py run --model haiku --pending $P/sel.json   # 0 pending: selected.tsv
# then the same four steps for the judges:
uv run python scripts/coverage/judge.py run --model haiku --out data/alevel/judge/verdicts.tsv --pending $P/jh.json
uv run python scripts/coverage/judge.py run --model opus --board AQA --section 3.4 \
    --out data/alevel/judge/written-3.4-opus.tsv --pending $P/jo.json
```

A `--section` run does not drop the verdict of a row that has lost its claims (3.4.3-7 here); drop it by hand, as a
full run does.

### Rule 5: Opus as writer, again

| | G1.9a, section 3.2 | G1.9c, section 3.4 |
|---|---|---|
| plain rows whole (Haiku / Opus) | 21 / 20 of 21 | 34 / 34 of 34 |
| claims per row | 7.0 | 6.1 |
| new terms per row | 3.8 (80) | 3.9 (133) |
| new local terms per row | 1.1 (23) | 2.3 (79) |

3.4 needed more local terms than 3.2. Population genetics, selection and classification have no ontology a pinned
import covers: natural selection, evolution, adaptation, genetic diversity, allele frequency, biodiversity, species
richness and the index of diversity are local. Ontology terms used where they exist: SO for gene, allele, codon,
intron, exon, protein-coding and ncRNA genes, pre-mRNA; GO for transcription, splicing, the meiotic divisions,
crossing over, mating and courtship; TAXRANK for the eight ranks; PCO for population and community; ENVO for habitat
and ecosystem; OBI for DNA sequencing (all ids outside the pinned closure checked in OLS).

How the rows were written, for the next sections:

- Context for the four kinds of DNA: `dna.inCtx { cellType := prokaryotic cell }`, `{ component := mitochondrion }`,
  `{ cellType := eukaryotic cell, component := nucleus }`; then `less ... length` compares them.
- Process outputs and their negation say "directly": prokaryotic transcription has output mRNA and not pre-mRNA.
- Selection rows are chains of signed effects: an advantageous allele raises reproductive success, which raises its
  frequency (`mediatedBy`); "enables" is an effect plus a negated `occurs_in` in a population without diversity.
- `has gene product` (RO:0002205) is the new relation name `product` in `emit_written.py`.

### Cost

- Model calls: none paid. 397 selector calls, 224 Haiku and 132 Opus judge calls, and 2 Opus reviewers, all answered by
  subagents.

## Section 3.3, plain rows (task G1.9b; Opus as writer)

**Answer: all 5 plain rows of section 3.3 (organisms exchange substances with their environment) are said whole, by
Haiku and by Opus, and G1 goes from 33.9 to 37.2 percent (112 of 301).** Only 5 of 3.3's 26 knowledge rows are plain;
the other 21 are topic headings and wait for their required facts (G1.13c). 91 claims in
`data/alevel/written/aqa-3.3.tsv`, all compiled.

| section 3.3 | rows | whole (Haiku) | whole (Opus) |
|---|---:|---:|---:|
| plain rows | 5 | 5 | 5 |
| heading rows judged as plain | 14 | 2 | 1 |

**The gain of 10 rows:** the 5 plain rows (none was whole before), 2 heading rows of 3.3 (3.3.1-1, surface area to
volume, both judges; 3.3.2-4, the alveolar epithelium, Haiku only), and 4 rows elsewhere that the selector rerun moved
to whole (3.1.3-9, 3.1.4.1-7, 3.2.3-6, 3.4.2-7), less 3.1.5.1-1. Required facts stated in 3.1 went from 59 to 62 of 73.

**Review of the claims (bare claims are universal).** One Opus reviewer read the 92 claims as universals and found 28
points; 25 were fixed and 3 declined. Most were bare claims false for some member: "every large organism has a lower
surface area to volume ratio than every small one" (kelp blades; now "in most cases"), "every large organism has
specialised exchange surfaces" and "a mass transport system" (flatworms, sponges), "starch hydrolysis is part of
digestion" (germinating seeds; now said of mammalian carbohydrate digestion), the same for triglyceride and peptide
bond hydrolysis (fat tissue, lysosomes), "every exopeptidase cuts a terminal bond" (dipeptidyl peptidases), "every
dipeptidase is in the gut-lining membrane" (many are cytosolic; now "in some cases", as AQA's "membrane-bound" picks out
a subset), and the haemoglobin affinity comparisons (now within humans, or "in most cases" across species). Two claims
repeated another row's word for word and were merged; one was added (exchange surfaces raise exchange per unit volume).
Declined: fetal haemoglobin's higher affinity in blood comes from weak 2,3-BPG binding (AQA states the comparison), and
a meal may carry almost no carbohydrate (too fine to matter).

**One paraphrase fixed.** Haiku twice marked 3.3.3-2 (mammalian digestion) in part, reading our paraphrase's "held in
membranes" and "attached to membranes" as applying to amylase and to all three peptidases. AQA's wording says only
disaccharidases and dipeptidases are membrane-bound, so the paraphrase was wrong, not the claims. Rewritten to
"carbohydrates are broken down by amylases and by membrane-bound disaccharidases; ...; proteins by endopeptidases, by
exopeptidases and by membrane-bound dipeptidases" (in `spec.tsv` and `mapping.tsv`); both judges then said it whole.
Opus said it whole on every version.

**Second judge on 3.2 and 3.4, re-run.** The selector rerun changed the claims of 11 judgeable rows of 3.2 and 10 of
3.4; Opus read them again. 3.2: 21 of 21 plain rows whole, the same verdict as Haiku on 34 of 35 judgeable rows (the
heading row 3.2.3-6 is whole for Haiku only). 3.4: 34 of 34 plain rows whole, Opus 36 and Haiku 37 of 42, the same
verdict on 40.

**Route.** As for 3.4 (commands above): 7 Haiku subagent batches for the selector (170 rows), 4 Haiku batches for the
judge (70 stale rows) and one Opus batch each for 3.3 (19 rows) and for the changed rows of 3.2 and 3.4 (18 calls). No
`claude -p` call.

## Section 3.5, plain rows (task G1.9d; Opus as writer)

**Answer: all 21 plain rows of section 3.5 (energy transfers in and between organisms) are said whole, by Haiku and by
Opus, and G1 goes from 37.2 to 44.2 percent (133 of 301).** 252 claims in `data/alevel/written/aqa-3.5.tsv`, all
compiled at the first build. The 5 heading rows of 3.5 wait for their required facts (G1.13e); the two judged as plain
(3.5.1-4, limiting factors; 3.5.4-4, mycorrhizae) are not whole for either judge.

| section 3.5 | rows | whole (Haiku) | whole (Opus) |
|---|---:|---:|---:|
| plain rows | 21 | 21 | 21 |
| heading rows judged as plain | 2 | 0 | 0 |

**The gain of 21 rows:** 20 plain rows of 3.5 (3.5.2-4, fermentation, was already whole from textbook claims) and
3.4.3-5, which the selector rerun moved back to whole. No row was lost.

**First reading and one round of fixes.** Haiku said all 21 plain rows whole at once; Opus 19. Two were short for
Opus and one round closed them: the light-independent reaction's "simple sugar" (now: it outputs triose phosphate, a
phospho sugar and an aldotriose phosphate, ChEBI's own classes) and "microorganisms are essential" to the nitrogen and
phosphorus cycles (now `depends on`, RO:0002502, not only `has participant`).

**Review of the claims (bare claims are universal).** One Opus reviewer read all 247 claims of the first draft as
universals and found 9 false and 9 smaller points; 15 were fixed (one claim dropped as a repeat) and 2 kept: free FADH2 is
the A-level simplification of FAD bound in succinate dehydrogenase, and "has input fertilizer" uses ChEBI's role as
the repo does for other roles. The reviewer also named the two gaps the judges later found or passed (below). Before the review the writer had already turned 11 `part of` claims round to
`has part` ("every glucose phosphorylation is part of glycolysis" is false: glycogen synthesis), and kept the light
reaction, the Calvin cycle and the electron transfer chains in their organelle (`inCtx`), since bacterial
photosynthesis has no chloroplast and anoxygenic photosynthesis no photolysis. The reviewer's points:

- Glycolysis does not always feed the link reaction in a mitochondrion (bacteria, red cells): now said of glycolysis that
  is part of aerobic respiration in a eukaryotic cell.
- Glycolysis does not always phosphorylate glucose with ATP (phosphorylase on glycogen, the bacterial PTS) or split a
  hexose (glycerol enters as DHAP): now said of glycolysis with input glucose, and "in most cases".
- Not every pyruvate fermentation returns NAD (pyruvate formate-lyase): the NAD claims are now said of the lactate and
  ethanol routes separately.
- 3 NADH per Krebs turn fails where isocitrate dehydrogenase makes NADPH (E. coli): "in most cases".
- Not every calorimetry measures chemical energy, or takes dry biomass (CHMO has no bomb calorimetry): "in some cases".
- "Monosaccharide" for the Calvin cycle's product was wrong (sugar phosphates): carbohydrate, and the fix above.
- Smaller: pyruvate import does not always feed the link reaction (gluconeogenesis), the link reaction not always the
  Krebs cycle, harvest and livestock removal and manure as fertiliser: "in most cases"; animals are consumers, bare.

**The two equations are signs only.** NPP = GPP - R and N = I - (F + R) are stated as `determined by` and signed effects
(GPP raises NPP, R lowers it). The core has no arithmetic relation between quantities; both judges accepted the rows, as
for the index of diversity in 3.4. A claim form for "a quantity is the difference of two others" would close this gap.

**Second judge on every written section, re-run.** G1.9b merged while this ran; after rebasing, the selector rerun
changed the claims of 146 rows. Opus re-read the changed rows of every written section (46 calls): 3.1, 42 whole
against Haiku's 40 of 52, the same verdict on 44 (G1.4's run had 39 and 37); 3.2, 20 against 22 of 35, the same on 33
(3.2.1.3-5, the history-of-science row, moves between whole and in part for Opus from run to run); 3.3, 6 against 7 of
19, the same on 14; 3.4, 36 against 38 of 41, the same on 39 (the heading row 3.4.5-5 lost its claims and its verdict
was dropped by hand). Every plain row of every written section is still whole for Haiku.

**Route.** C13's subagent route only (commands under section 3.4): selector 9 Haiku batches before the rebase and 6
after, judge 3 and 2 Haiku batches, Opus 4 and 4 batches, plus small reruns after the fixes. Two faults of the route
showed: Opus answered 6 fact-listing calls (schema `stated`, `reason`) with a verdict, which `fill` refused; and a
Haiku selector answer named claims 24 and 25 of 21, which `fill` accepted (the schema has no bound) and the selector then
failed on at every run until the cached answer was deleted. `data/alevel/source/spec_verbatim.tsv` is not in git; it
was copied from another worktree.

### Rule 5: Opus as writer, a third time

| | G1.9a, 3.2 | G1.9c, 3.4 | G1.9d, 3.5 |
|---|---|---|---|
| plain rows whole (Haiku / Opus), first reading | 21 / 20 of 21 | 30 / 30 of 34 | 21 / 19 of 21 |
| claims per row | 7.0 | 6.1 | 12.0 |
| new terms per row | 3.8 (80) | 3.9 (133) | 5.5 (116) |
| new local terms per row | 1.1 (23) | 2.3 (79) | 2.1 (45) |

3.5 needed twice the claims per row: its process rows (light reaction, Calvin cycle, glycolysis, the link reaction,
Krebs cycle, oxidative phosphorylation) each list five or more steps with inputs, outputs and stoichiometry. GO, ChEBI
and ENVO cover the biochemistry and the cycles (photosynthetic phosphorylation, reductive pentose-phosphate cycle,
pyruvate import into mitochondria, nitrogen and phosphorous cycling, harvest from AGRO, calorimetry from CHMO). The local
terms are the steps GO does not split out (photoionisation, photolysis, RuBP carboxylation and regeneration, GP
reduction, the glycolysis stages) and the ecology quantities (GPP, NPP, R, N, I, F, productivity), which no pinned
ontology has.

How the rows were written, for the next sections:

- Organelle context for pathways that also run in bacteria: `(@light_reaction.inCtx { component := @chloroplast })`.
- A step is `has part` of its pathway, never `part of` (the step also runs elsewhere); order is `precedes` between steps
  refined with `#partof` the pathway.
- Stoichiometry per run with `consumes` and `produces`; net yield with `yield`; restricted with `refine #in @glucose`.
- `readback.py` cannot parse `(X.refine ...).inCtx {...}`; put the context on the filler instead:
  `@glycolysis.refine #partof (@aerobic_respiration.inCtx { cellType := @eukaryotic_cell })`.
- New relation names in `emit_written.py`: `transports`, `tostart`, `toend` (has target start or end location),
  `across` (results in transport across), `acqnut` (acquires nutrients from), `eats`, `measures` (assay measures
  characteristic), `dependson`.

### Cost

- Model calls: none paid. About 380 selector calls, 130 Haiku and 120 Opus judge calls, and 1 Opus reviewer, all
  answered by subagents.

## Section 3.6, plain rows (task G1.9e; Opus as writer)

**Answer: all 14 plain rows of section 3.6 (organisms respond to changes in their internal and external environments)
are said whole, by Haiku and by Opus, and G1 goes from 44.2 to 48.5 percent (133 to 146 of 301), after G1.9d's 3.5.** 120 claims in
`data/alevel/written/aqa-3.6.tsv`, all compiled at the first build. The other 28 of 3.6's 42 knowledge rows are
headings and wait for their required facts (G1.13f).

| section 3.6 | rows | whole (Haiku) | whole (Opus) |
|---|---:|---:|---:|
| plain rows | 14 | 14 | 14 |
| heading rows judged as plain | 19 | 2 | 0 |

The two heading rows Haiku calls whole (3.6.4.1-2, why core temperature and pH must be steady; 3.6.4.2-1, what changes
blood glucose) were whole before G1.9e. The judges give the same verdict on 30 of 33 judgeable rows.

**The gain of 13 rows:** the 14 plain rows (none was whole before; five had been "no" or "in part" from textbook
claims), and 3.1.2-1 and the heading row 3.1.4.2-5, which the selector rerun moved to whole; less 3.1.6-5 (Haiku only),
the heading row 3.2.3-6, and 3.5.3-5. That last is a plain row of 3.5 (NPP = GPP - R): the rerun gave it one more claim
and both judges now say the subtraction is never stated, which the core cannot say (G1.9d, "equations are stated as
signs only"); it is noise on a borderline row, not a fault in the claims. The heading row 3.6.3-6 and 3.8.4.1-6 lost
their claims and so their verdicts. Required facts stated in 3.1: 63 of 73, unchanged.

**Merged second.** G1.9d (3.5, PR 65) merged while this ran. The rebase took main's judge files, and the selector
(162 rows), the Haiku judge (41 stale rows) and Opus (on 3.6 and the changed rows of 3.1 to 3.5: 42 calls) were rerun
on top. Before the rebase, on G1.9b's main, the same claims gave 112 to 125.

**Review of the claims (bare claims are universal).** One Opus reviewer read the claims as universals and found 23
points; 20 were fixed and 3 declined. The false ones: "a generator potential is a depolarisation" (rods and cones
hyperpolarise; now said in a Pacinian corpuscle), "insulin raises glucose channels in every target cell" (not in liver,
whose GLUT2 insulin does not move; the local term is now a muscle or fat cell that insulin acts on), "every skeletal
muscle pulls on the skeleton" (facial muscles, sphincters; now said of a muscle of an antagonistic pair), "every
antagonistic pair is two muscles" (quadriceps against hamstrings; now muscles or muscle groups), and osmoregulation
said of every organism (protists and plants have no blood; now in Mammalia). Also fixed: glucagon's effects now in a
hepatocyte, "a glucose channel protein is a channel protein" (GLUT4 is a carrier; now a membrane transport protein,
keeping AQA's name), the threshold and all-or-nothing claims scoped to a neurone and to stimuli above the threshold,
and three gaps closed (the two muscles act in opposite directions and one relaxes as the other pulls; glucagon raises
gluconeogenesis from glycerol and from amino acids by name; kinesis is not movement towards or away from the
stimulus). Declined: Magnoliopsida is NCBI's flowering plants (3398), "a growth factor takes part in regulating growth in
other tissues" does not deny it acts in growing regions, and "in most cases" was kept on temperature and conduction
speed.

**Two ids read back wrong.** An id reused from the textbook rounds reads back with its pinned ontology label, not the
textbook's: PR:000009054 is "insulin" in the textbook Lean but "preproinsulin" when read back, and UBERON:0001134 is
"skeletal muscle tissue". Check a reused id's read-back before using it. Replaced by CHEBI:145810 (insulin) and
UBERON:0014892 (skeletal muscle organ).

**Route.** As for 3.4 (commands above), all through subagents, no `claude -p`: 8 Haiku batches for the selector (178
rows, then 13 after a label fix), 4 Haiku batches for the judge (59 stale rows), and Opus on 3.6 (33 rows) and on the
changed rows of 3.2 (10), 3.3 (4) and 3.4 (4). One call in each of two runs came back missing and was rerun.

How the rows were written, for the next sections:

- Hormone action is a chain of three claims: the hormone `molint` its receptor, the target cell's plasma membrane
  `has part` the receptor, and `mediatedBy` from the hormone to a process by way of an enzyme's `.activity`.
- Negative feedback is the core's `.homeostasis` form for a held quality, plus two signed effects (the departure sets
  off the feedback; the feedback lowers the departure).
- The all-or-nothing rule is two null claims (`noEffect`): a subthreshold depolarisation gives no action potential, and
  stimulus strength above the threshold does not change its size.

## Section 3.7, plain rows (task G1.9f; Opus as writer)

**Answer: all 19 plain rows of section 3.7 (genetics, populations, evolution and ecosystems) are said whole, by Haiku
and by Opus, and G1 goes from 48.5 to 54.8 percent (146 to 165 of 301).** 116 claims in
`data/alevel/written/aqa-3.7.tsv`, all compiled at the first build. The other 12 of 3.7's 31 knowledge rows are
headings and wait for their required facts (G1.13g). Hardy-Weinberg (3.7.2-4, -5) and the mark-release-recapture
estimate (3.7.4-12) are maths rows and the sampling methods (3.7.4-4) a practical skill: none is a G1 row, so no row
needed a formula the core cannot state (G1.9i).

| section 3.7 | rows | whole (Haiku) | whole (Opus) |
|---|---:|---:|---:|
| plain rows | 19 | 19 | 19 |
| heading rows judged as plain | 7 | 2 | 2 |

The judges give the same verdict on 25 of 26 judgeable rows. The two heading rows both call whole are 3.7.2-3 (gene
pool and allele frequency) and 3.7.3-9 (why phenotypes vary), stated by the claims of 3.7.3-3 and 3.7.3-1.

**The gain of 19 rows:** 17 plain rows (3.7.1-3 and 3.7.3-3 were already whole from 3.4's claims), the two heading rows
above, and 3.1.4.2-2, 3.4.4-3 and 3.5.3-5 (NPP = GPP - R, back to whole), which the selector rerun moved; less
3.1.4.2-5, 3.4.2-7 and 3.4.3-5. The heading row 3.5.4-7 lost its claims; its Opus verdict was dropped by hand.
Required facts stated in 3.1: 63 to 65 of 73.

**First reading and one fix.** Both judges said 18 of 19 plain rows whole at once. 3.7.4-3 (carrying capacity) was in
part for both: competition and predation lowered population size, but nothing said they change the carrying capacity
itself. Three effects on carrying capacity closed it.

**Review of the claims (bare claims are universal).** Two Opus reviewers, one reading the claims as universals and
one reading each row whole, found 11 and 8 points (one shared); 17 were fixed and 1 declined.

- TAXRANK:0000006 is the taxonomic rank "species", not a species: "every species rank has a population" is a category
  error the read-back hides (it says only "species"). 3.7 now uses a local species taxon (`BLN:species`); 3.4's claims
  (3.4.5-1 to -4, 3.4.7-1) use it too since G1.9j, with a local genus taxon for "a species is inside a genus" and "Homo is a genus"; since G1.9j-a the whole chain, genus inside family up to kingdom inside domain, is on local taxa and TAXRANK is no longer used (section "G1.9j-a" below).
- "Adaptation is determined by abiotic conditions" and "... by biotic conditions" are each false as universals
  (warning colouration is to predators; antifreeze proteins to cold); now the niche depends on both, every species has
  adaptations, and some adaptations are to each.
- "Most loci in a diploid cell have exactly 2 alleles" reads as two kinds of allele and contradicts "a homozygous locus
  has two identical alleles": now two allele copies.
- Intraspecific competition for mates is not competition for the means of survival: a general `competition` parent.
- Gaps closed: favourable alleles are what is passed on (the mediated claim now names an advantageous allele), a wide
  range of variation, one species per population, interactions between organisms, the species that arrive later make
  the environment worse for the earlier ones, and a recessive allele is masked in a heterozygote (the negated claim
  alone reads weakly).
- Declined: "the phenotype depends on the environment" for every phenotype (ABO blood group): AQA defines phenotype
  that way, for the organism as a whole.
- From Codex's review of PR 68: `count` and `atLeast` count parts, so "every population has exactly 1 species" and
  "every community has at least 2 species" put a whole species inside a population or a community. Now a community has
  at least two populations and is not part of one species; one species per population follows from "a population is
  part of a species". Rows rejudged; no verdict moved.
- From CodeRabbit's: allele frequency is a quality of an allele in the gene pool, not of the pool. Declined: counting
  "different species" in a community, which the core's part counts cannot say (Codex's point above).

**Route.** C13's subagent route only: 8 Haiku batches for the selector (193 rows), then 2 small reruns; 5 Haiku
batches for the judge (72 rows) and 1 after; Opus on 3.7 (26 rows) and the changed rows of 3.1 to 3.6 (45 calls).
One Haiku judge call and one selector call came back missing and were rerun. Opus again answered the 3.1 fact-listing
calls with verdicts (`fill` refused 7); a brief that says the schemas differ between calls fixed it.

### Rule 5: Opus as writer, again

| | G1.9c, 3.4 | G1.9d, 3.5 | G1.9e, 3.6 | G1.9f, 3.7 |
|---|---|---|---|---|
| plain rows whole (Haiku / Opus), first reading | 30 / 30 of 34 | 21 / 19 of 21 | 14 / 14 of 14 | 18 / 18 of 19 |
| claims per row | 6.1 | 12.0 | 8.6 | 6.1 |
| new local terms per row | 2.3 (79) | 2.1 (45) | 4.2 (59) | 2.9 (55) |

Population genetics and ecology have few ontology terms: genotype and zygosity (GENO), phenotype (UPHENO), allele
frequency (STATO), predation (ECOCORE), ecological succession (ENVO), gene expression, fertilization and sexual
reproduction (GO). Local: gene pool, niche, carrying capacity, speciation, the kinds of selection pressure and
competition, the dominance qualities and the succession steps.

How the rows were written, for the next sections:

- A definition is two claims: `isa` one way (evolution is a change in allele frequencies) and the other.
- Dominance is a quality on a refined allele: `(@allele.refine #char @dominant)` has characteristic "expressed in the
  phenotype of a heterozygote"; state a recessive allele's masking positively as well as by `notRel`.
- Succession steps carry their stage: `(@habitat_modification.inCtx { stage := @succession })`.
- Check whether a term is a rank or a class before counting it (TAXRANK).


## Section 3.8, plain rows (task G1.9g; Opus as writer)

**Answer: all 25 plain rows of section 3.8 (the control of gene expression) are said whole, by Haiku and by Opus, and
G1 goes from 54.8 to 64.8 percent (165 to 195 of 301).** 203 claims in `data/alevel/written/aqa-3.8.tsv`, all
compiled at the first build. The other 13 of 3.8's 38 knowledge rows are headings and wait for their required facts
(G1.13h). With 3.8, every plain row of sections 3.2 to 3.8 is whole for both judges.

| section 3.8 | rows | whole (Haiku) | whole (Opus) |
|---|---:|---:|---:|
| plain rows | 25 | 25 | 25 |
| heading rows judged as plain | 8 | 2 | 2 |

The judges give the same verdict on 32 of 33 judgeable rows (3.8.2.3-2, tumours: in part for Haiku, not at all for
Opus). The two heading rows both call whole are 3.8.2.1-6 (unipotent cells, with cardiomyocytes) and 3.8.2.2-2
(epigenetic control). The heading row 3.8.4.2-3 lost its claims on the last selector rerun; its Opus verdict was
dropped by hand.

**The gain of 30 rows:** 24 plain rows (3.8.1-3 was already whole from 3.4's claims), the two heading rows above, and
3.1.3-6, 3.4.2-2, 3.4.3-5 and 3.6.4.2-2, which the selector rerun moved; none lost. Required facts stated in 3.1: 65
to 66 of 73.

**First reading.** Both judges said all 25 plain rows whole at once, after one round of review fixes made before any
judging.

**Review of the claims (bare claims are universal).** Two Opus reviewers, one reading the claims as universals and
one reading each row whole, found 15 points (and 4 minor) and 6 short rows; all were fixed except one paraphrase point.

- False as written: "every iPS cell derives from an adult somatic cell" (Yamanaka's came from embryonic fibroblasts;
  now somatic, and some adult), "recombinant DNA technology has part promoter addition" (cloning only to amplify adds
  none; now "some"), "insertion into a vector uses restriction endonucleases and ligase" (Gibson, TOPO and Gateway
  cloning use neither; the term is now that method by name), "every minisatellite varies in repeat number between
  people" (now "most"), "every transcription factor has DNA-binding transcription factor activity" (general factors
  such as TFIIB lack it; now "most"), and VNTRs in "most genomes" (now in the human genome).
- One id: GO:0043657 "host cell" is the host of a symbiont, not a cloning host; a local term replaces it here (3.2
  still uses it for viruses, correctly).
- Narrowed: reprogramming is now induction of pluripotency by transcription factors (nuclear transfer and chemical
  reprogramming use none), GM detection is with marker genes, DNA methylation lowers transcription in eukaryotic cells
  (bacterial methylation protects against restriction), simpler organisms compared through Bacteria.
- Gaps closed: a silent mutation depends on the genetic code being degenerate; translating transferred DNA depends on
  the code, transcription and translation being universal; environmental change inhibits transcription through DNA
  methylation and through histone deacetylation (`mediatedBy`); totipotent cells come to express only some genes.
- Declined: dropping "written exams will not ask students to recall named marker genes" from our paraphrase of
  3.8.4.1-8 (exam scope, not biology). Neither judge marked the row down for it.
- Two labels failed the repository's tests after judging and were renamed, with the selector and judges rerun on the
  12 rows they fed: one shared 8 words with AQA's text, one had 13 words.

**Ids.** GO has made DNA methylation (GO:0006306) and histone acetylation (GO:0016573) obsolete; both are local terms
under GO:0032259 methylation and GO:0006473 protein acetylation. RNAi is GO:0035194 (regulatory ncRNA-mediated
post-transcriptional gene silencing; GO:0016246 RNA interference was merged into it). VNTR is SO:0000643 minisatellite
(SO's synonym). CL has no iPS cell; EFO:0004905 is used. CL:0002371 reads back as "adult somatic cells", the textbook
rounds' label, since it is outside the pinned closure.

**Route.** C13's subagent route only: 8 Haiku batches for the selector (214 rows) and 1 rerun (25 rows, one batch's
answers came back with a key `fill` did not know), 4 Haiku batches for the judge (92 rows), Opus on 3.8 (33 rows) and
the changed rows of 3.1 to 3.7 (62 calls), then two small reruns after the label fixes. A brief that says the schemas
differ between calls and to copy each key exactly gave no refused answers from Opus this time.

### Rule 5: Opus as writer, a sixth time

| | G1.9e, 3.6 | G1.9f, 3.7 | G1.9g, 3.8 |
|---|---|---|---|
| plain rows whole (Haiku / Opus), first reading | 14 / 14 of 14 | 18 / 18 of 19 | 25 / 25 of 25 |
| claims per row | 8.6 | 6.1 | 8.1 |
| new local terms per row | 4.2 (59) | 2.9 (55) | 3.0 (76) |

Molecular biology has ontology terms where ecology had none: CL for the potency classes of stem cell, GO for reverse
transcription, transcription initiation and termination and protein import into the nucleus, SO for promoter,
terminator, cDNA, vector, siRNA, miRNA and minisatellite, OBI for PCR, whole genome sequencing and genetically modified
organism. Local: the kinds of mutation (SO has them as sequence features, not events), the steps of gene cloning, the
potency qualities, the proteome deduction and the epigenetic marks GO retired.

How the rows were written, for the next sections:

- A "because" is `#dependson` a refined term: `.rel #dependson @silent_mutation (@genetic_code.refine #char @degenerate)`.
- Life stage is the `lifeStage` slot (UBERON stages): `(@somatic_cell.inCtx { lifeStage := @adult_stage })`; "only
  in the early embryo" is `existence ends during` the cleavage stage plus a negated `existence overlaps` the adult stage.
- A method AQA names is a narrow local process, not the general one, so its parts are not claimed of every method.

## Section 3.1, the last plain rows (task G1.4b)

**Answer: 40 of 3.1's 41 plain rows are now said whole by Haiku and by Opus, and G1 goes from 64.8 to 65.4 percent
(195 to 197 of 301).** Four rows needed only better claims; the fifth, 3.1.4.2-6 ("ideas about how enzymes work have
been revised over time"), has no claim: history of ideas is what the `Rivalry` layer holds, and it has no read-back
(G1.4, "What the core could not say"). It is not a "because" row; nothing was forced onto it with local terms.

| row | what was short | claims added (8 in all, `data/alevel/written/aqa-3.1.tsv`) |
|---|---|---|
| 3.1.2-7 cellulose from β-glucose | CHEBI:18246 reads back as "(1->4)-beta-D-glucan" (its ChEBI label; "Cellulose" is a synonym), so Haiku never saw cellulose named | cellulose biosynthetic process (GO:0030244) results in synthesis of the glucan |
| 3.1.5.1-1 DNA stores, RNA carries | "every living cell" against our true "in most cases: cell has DNA" (mammalian red cells) | every cellular organism has DNA; the genome of a cellular organism is composed primarily of DNA |
| 3.1.5.1-5 RNA is fairly short | only "shorter than DNA", not short in absolute terms | most RNA molecules are 20 to 10,000 nucleotides long |
| 3.1.6-5 ATP synthase in both processes | no claim tied ATP synthase to respiration | ATP synthase in mitochondria (in most cases) takes part in respiration and in chloroplasts in photosynthesis; both make ATP from ADP and Pi |

G1.9f's selector rerun had already made 3.1.2-1 and 3.1.4.2-2, two of G1.4's three "better claims" rows, whole. One
new term, no new local term.

**Review (bare claims are universal).** One Opus reviewer read the 8 claims: 1 false and fixed ("a genome in a cell is
mostly DNA" also covers an RNA virus or viroid genome inside a cell; now scoped to cellular organisms), 1 softened
(bloodstream *Trypanosoma brucei* runs its mitochondrial ATP synthase in reverse; now "most").

**The selector rerun moved two pinned heading rows the other way.** 37 rows were reselected (retrieval runs over every
compiled claim, so 8 new claims change many candidate lists). 3.1.3-6 lost F3 (many energy-rich C-H bonds make a
compact store) for both judges: the claims say C-H bonds and more energy per mass, not the "so" between them, which is
C12's reason link. 3.1.3-9 lost F1 (every fatty acid and the phosphate bond to glycerol) for Haiku only; Opus still says
whole. Facts stated in 3.1: 66 to 64 of 73. Net gain 2, not 4.

**The judge-noise rows.** 3.1.3-5 stayed whole for both judges. 3.1.3-9 moved whole to in part for Haiku (above).
Elsewhere: Opus turned 3.2.1.3-5 (the history-of-science row that flips) to in part from a cached verdict, and
3.8.4.3-2 (heading) from in part to not at all; the heading row 3.6.2.2-2 gained a selector claim (Haiku in part, Opus
not at all). None of these is a G1 row change, since G1 counts Haiku.

**Route.** C13's subagent route only: 3 Haiku batches for the selector (37 calls), 1 for the Haiku judge (11), 1 Opus
batch for the second judge on the changed rows of 3.1, 3.5, 3.6 and 3.8 (11 calls, 2 of them fact lists, answered as
fact lists). Every pending step ended at 0 wait on its first fill. `data/alevel/source/spec_verbatim.tsv` is git-ignored
and was missing in a fresh worktree; `extract_spec.py` regenerated it from the pinned PDFs (hashes matched, `spec.tsv`
unchanged).

## Kimball claims selectable (task G1.11e)

`NOT_YET_SELECTABLE` in `scripts/coverage/select_claims.py` is empty, so the retriever ranks G1.11b's 152 compiled
Kimball claims with the rest. The selector reran on the 182 rows whose candidates changed (8 from the cache), the Haiku
judge on 84 stale rows (29 from the cache) and Opus on 58 stale rows of the written sections, all through C13's subagent
route (7 Haiku selector batches, 3 Haiku and 8 Opus judge batches, plus 2 small reruns).

**G1 unchanged at 197 of 301 whole; 58 in part (57), 14 not at all (13), 32 with no claim (34).** A Kimball claim was
a candidate for 53 rows and chosen for 3:

| row | Kimball claim (read back) | Haiku | Opus |
|---|---|---|---|
| 3.2.4-12 vaccination and herd immunity | tetanus toxoid decreases the risk or severity of tetanus | no claim to in part | new: in part |
| 3.2.4-15 HIV to AIDS, antibiotics and viruses | Human immunodeficiency virus 1 causes or contributes to condition AIDS | in part, unchanged | no to in part |
| 3.3.4.2-1 xylem and cohesion-tension | transpiration increases water transport | in part, unchanged | in part, unchanged |

No Kimball claim made a row worse. The other Haiku moves are selector noise on our own written claims (90 rows had
their chosen set change): 3.1.3-9 (in part to whole; F1 stated again, so 3.1's facts 64 to 65 of 73) and 3.8.4.1-4
(in part to whole, PCR; Haiku's reason admits nothing about how PCR works is stated, a lenient call), against
3.3.2-4 (whole to in part, alveolar epithelium), 3.8.2.2-2 (whole to not at all: the selector kept 1 of its 3 written
epigenetics claims), 3.5.4-5 (in part to not at all: 1 of 2 nitrogen-cycle claims kept), 3.3.4.1-7 (not at all to in
part) and 3.4.4-8 (no claim to in part). Opus: 3.1 45 to 43 whole (3.1.4.1-7 and 3.1.4.2-2 to in part), 3.6 14 to 15,
3.8 27 to 26 (3.8.2.2-2).

**Why so few.** The 152 Kimball claims are a small pool, from 9 of Kimball's units (1, 2, 5, 8, 11 and 16 to
19), and every plain row already has written claims that say it whole. Kimball can only add to heading rows,
which wait on required facts (G1.13b to h). G1.11c and G1.11d would grow the pool.

**Route faults.** One Haiku judge batch answered 23 of 25 calls; the 2 were rerun. One Opus batch answered 7 of 3.1's
12 fact-listing calls with the plain-verdict shape (`verdict`, `reason` in place of `stated`); `fill` refused the
batch, so the 5 valid answers were kept and the 7 re-asked with a note on the schema.


## The principles of PCR as claims (task G1.9m)

Codex noted on PR 77 that Haiku called 3.8.4.1-4 (principles of PCR) whole while its own reason said nothing about how
PCR works was stated; Opus said in part. The row had no claims of its own, only 3.8.4.1-3's two (PCR is an in vitro
amplification). 37 claims now state it (`aqa-3.8.4.1-4.*` in `data/alevel/written/aqa-3.8.tsv`, 7 new local terms, SO's
primer reused): PCR is cycles, usually 20 to 40; a cycle has a strand separation, a primer annealing and an extension
step, in that order; heating separates the strands (most runs 90 to 98 °C), breaking the hydrogen bonds between
complementary bases and giving two template strands; cooling lets primers anneal (50 to 65 °C), each held to its
template strand; a heat-stable DNA polymerase extends them (70 to 75 °C) from free nucleotides, pairing and joining
them into a new strand; one run of a cycle uses 1 fragment and 2 primers and makes 2 fragments, and its output is the
next cycle's input. The doubling is `consumes 1` plus `produces 2`; the temperatures are `measure` ranges under "most".

| row | Haiku before | Haiku after | Opus before | Opus after |
|---|---|---|---|---|
| 3.8.4.1-4 principles of PCR | whole (lenient: "nothing about how PCR works is stated") | whole (three steps, temperatures, cycles) | in part (denaturation, annealing, extension, cycles missing) | whole |

**Neighbours.** Every other row of 3.8.4.1 (-1 to -8, -12) kept both verdicts; 3.8.4.3-2 (fingerprinting of PCR-cloned
fragments, heading) stays not at all for both. A PCR claim was a candidate for 10 rows and chosen only for 3.8.4.1-4.

**G1 194 of 301 (was 197): selector noise, not the PCR claims.** 37 new claims change the retriever's statistics, so 75
rows were reselected and 46 changed their chosen set. Haiku moved 3.1.4.1-7 (F1, proteins' roles) and 3.1.4.1-9 (F3,
one oxygen per iron) whole to in part, though both only gained claims, and 3.6.4.2-2 (liver glucose) whole to in part
after swapping two claims; 3.5.4-5 (nitrogen cycle) went not at all to in part. No PCR claim was a candidate for any of
them. Required facts stated in 3.1: 65 to 62 of 73. Opus: 3.6 15 to 14 whole (3.6.4.1-2, homeostasis and enzymes, to in
part), 3.8 26 to 27 (3.8.4.1-4); 3.1 to 3.5 and 3.7 kept every verdict. G1.12d (a steadier selector) is the fix.

**Route.** C13's subagent route: 3 Haiku selector batches (75 calls), 1 Haiku judge batch (24), 3 Opus judge batches
(28 calls across the eight written sections). Every pending step ended at 0 wait on its first fill.
`data/alevel/source/spec_verbatim.tsv` was missing in the worktree and was regenerated from the pinned PDFs (hashes
matched, `spec.tsv` unchanged).


## A steadier selector (task G1.12d)

G1.9m's rerun reselected 84 rows (its input hash changed) for 37 claims written for one row. 59 of them had the same
candidates in a new order: the new claims shift every BM25 weight. 25 had a different candidate set, half by a PCR claim
and half by a claim at rank 20 or 21 swapping places. Haiku then chose a different set for 45 rows, and three rows with
no PCR candidate lost "whole".

**The rule now** (`select_claims.py`, `plan`): `input_sha256` hashes the row (paraphrase and required facts), not its
candidates. While it is unchanged, the row's earlier choice is listed after the mapper's claims and kept; the
retriever fills the remaining slots; the selector is asked only if a candidate's id is not in the row's saved
`candidate_ids` (every claim offered since the row last changed); and of its answer only such new claims join the
choice. A claim that stops compiling leaves it. `run --fresh` chooses from scratch; `--rows` limits a run. Since ids,
not read-backs, decide what is new, this also settles G1.12c (a candidate replaced by one with the same English).

**Replay of G1.9m** from G1.11e's `selected.tsv` (rekeyed): 276 rows kept their choice with no call, 25 had a new
candidate (5 cached, 20 by Haiku through the subagent route), 2 changed: 3.8.4.1-4 gained 6 PCR claims, 3.5.2-6 gained
1. A second run asks nothing. G1 194 to 197 of 301 (part 62 to 58, not at all 13 to 14): 3.1.4.1-7, 3.1.4.1-9 and
3.6.4.2-2 whole, 3.5.4-5 not at all, as after G1.11e; 3.1's facts stated 62 to 65 of 73. Opus: 3.6.4.1-2 in part to
whole (G1.11e's verdict); 3 rows re-judged (3.1.1-6, 3.5.2-6, 3.8.4.1-4, all whole for both).

**Was the drop noise?** For the three rows, two fresh Haiku selector draws (subagents, the same prompt) chose sets that
differed from each other and from both G1.11e's and G1.9m's (2 of 6 matched G1.9m's). Two fresh Haiku judge draws on
each of four sets per row (G1.11e's, G1.9m's, the two new):

| row | G1.11e set | G1.9m set | draw 1 set | draw 2 set |
|---|---|---|---|---|
| 3.1.4.1-7 (7 facts) | whole, in part (F7) | whole, in part (F7) | whole, in part (F7) | whole, in part (F7) |
| 3.1.4.1-9 (6 facts) | in part (F3), in part (F3) | the same | the same | the same |
| 3.6.4.2-2 | in part, in part | in part, in part | in part, in part | in part, in part |

Within a judge draw the verdict never depended on the set, so no content was lost. But the judge itself varies:
3.1.4.1-7 flips between draws, and 3.1.4.1-9 and 3.6.4.2-2 were in part in all 8 fresh draws, though their cached
verdicts on G1.11e's claims say whole. G1 is steady now, but about 1 to 3 rows of it are a judge's luck (G1.12f).



## Judge votes (task G1.12f)

**The rule now** (`judge.py`): each row is judged in 3 independent Haiku draws (`--draws`, default 3). A plain row
takes the median verdict (yes > partly > no): the majority when two draws agree, "partly" when all three differ. A
row with required facts counts a fact as stated when 2 of the 3 draws state it, and the verdict follows by rule.
`verdicts.tsv` keeps every draw (`draw_verdicts`, and `draw_facts` for rows with facts); a rerun asks again for a row
whose input changed or whose number of draws is not `--draws`. The cache key (`biolean/model_calls.py`) gained a draw
index: draw n > 0 is cached as `<key>-d<n>.json` beside draw 0, so every earlier answer stays draw 0, and `split` puts
each draw in its own batches, so no subagent sees one call twice.

**Run.** The 269 judgeable AQA rows, pinned rows first; 538 new calls (draws 1 and 2) through C13's subagent route,
28 Haiku batches plus 2 retries (one call skipped, one key mistyped; `fill` refused that batch whole, its 19 good
answers were filled). 28 AQA and 79 OCR rows had a saved verdict but no cached draw 0 (judged on another machine or
before the cache moved); their saved answers, same input hash, were cached as draw 0. OCR A rows keep one draw.

**Result.** G1 197 to 199 of 301 (part 58 to 57, not at all 14 to 13). 5 rows move, all in G1:

| row | before (draw 0) | draws | now |
|---|---|---|---|
| 3.2.4-8 | in part | partly, yes, yes | whole |
| 3.2.4-9 | in part | partly, yes, yes | whole |
| 3.6.1.2-1 | in part | partly, yes, yes | whole |
| 3.4.2-2 | whole | yes, partly, partly | in part |
| 3.5.4-5 | not at all | no, partly, partly | in part |

The 12 pinned rows of 3.1 move not at all: 65 of 73 facts stated before and after. 3.1.4.1-7 (F1) and 3.1.4.1-9
(F4 to F6) each lost facts in one draw and kept them by the vote; 3.6.4.2-2 is whole 2 of 3. G1.12d saw these three in
part in fresh draws, so they sit on the margin.

**How much is still luck.** The draws disagree on 23 of the 269 rows. Of G1's 199 whole rows, 188 are whole in all
three draws and 11 by 2 to 1; 5 more rows are whole in 1 draw of 3. So G1 lies between 188 (unanimous) and 204 (any
draw) with this judge and these claims; the vote picks 199. The vote moved Haiku away from Opus a little: the same
verdict on 246 of the 269 rows both judged (249 before); 3.2.4-8, 3.2.4-9 and 3.6.1.2-1 are in part for Opus.

## Margin rows settled by Opus (task G1.12h)

**The rule now** (`judge.py`, `--tiebreak`, default `opus`): when a row's 3 Haiku draws split on whole (some say yes,
some do not), one Opus draw decides the row, verdict and facts alike. `tiebreak` in `verdicts.tsv` holds its verdict;
the Haiku draws stay in `draw_verdicts`. Rows whose draws agree on whole keep the Haiku vote.

**Why Opus, not 5 draws.** Two things were tried on 6 of the 16 split rows (3.1.4.1-7, 3.2.4-8, 3.3.1-3, 3.4.3-6,
3.6.1.2-1, 3.8.3-4): 2 more Haiku draws each, and 2 more Opus draws each beside the one already cached.

| row | Haiku, 5 draws | vote | Opus, 3 draws | vote |
|---|---|---|---|---|
| 3.1.4.1-7 | yes, yes, partly, yes, yes | yes | partly, partly, yes | partly |
| 3.2.4-8 | partly, yes, yes, yes, partly | yes | partly, partly, partly | partly |
| 3.3.1-3 | partly, yes, partly, partly, partly | partly | no, no, partly | no |
| 3.4.3-6 | yes, partly, yes, yes, yes | yes | partly, partly, partly | partly |
| 3.6.1.2-1 | partly, yes, yes, partly, partly | partly | partly, partly, partly | partly |
| 3.8.3-4 | yes, partly, yes, partly, partly | partly | yes, yes, yes | yes |

The 2 extra Haiku draws flipped 2 of the 6 votes (3.6.1.2-1 and 3.8.3-4, both whole to in part), and every row stayed
split: Haiku says yes to these rows about half the time, so more draws only toss the coin again. Opus agreed with
itself on whole in 5 of 6 rows, and its first draw matched its own 3-draw vote on all 6. Nor is Opus simply stricter.
On the 269 rows both judged (the `written-3.x-opus.tsv` files, same inputs), Opus says whole on 185 of the 188 rows
whose 3 Haiku draws are all yes, and on none of the 65 whose draws are never yes; on the 16 split rows it says whole on
4. Opus disagrees with Haiku where Haiku is unsure, and agrees where it is sure. Its first draw was already cached for
all 16 rows (seeded from `written-3.2-opus.tsv` for 3.2.4-8, same input hash), so the tie-break cost nothing.

**Result. G1 199 to 192 of 301 (66.1 to 63.8 percent; in part 57 to 63, not at all 13 to 14).** 10 of the 16 rows
move, all heading rows; every plain row of 3.2 to 3.8 is still whole.

| row | Haiku draws | before | Opus (now) | what Opus finds missing |
|---|---|---|---|---|
| 3.1.4.1-7 | yes, yes, partly | whole | in part | F7: binding sites in general, not only receptors |
| 3.1.4.1-9 | yes, yes, partly | whole | in part | F3: a haem per chain, one oxygen per iron; F4: a channel spans the membrane |
| 3.1.4.2-5 | partly, yes, partly | in part | whole | (all 12 facts) |
| 3.2.4-8 | partly, yes, yes | whole | in part | binds one particular antigen; made by plasma cells in response |
| 3.2.4-9 | partly, yes, yes | whole | in part | 4 chains, heavy and light; constant region; disulfide bridges |
| 3.3.1-3 | partly, yes, partly | in part | not at all | metabolic rate |
| 3.4.3-6 | yes, partly, yes | whole | in part | 2 against 4 cells; mitosis keeps ploidy |
| 3.6.1.2-1 | partly, yes, yes | whole | in part | responds only to mechanical stimuli |
| 3.6.4.2-1 | yes, partly, yes | whole | in part | the sources and sinks of blood glucose |
| 3.6.4.2-2 | yes, yes, partly | whole | in part | glycogenesis in the liver; what gluconeogenesis makes |

The other 6 keep their verdict (3.2.1.3-5, 3.3.1-2, 3.8.3-4 whole; 3.4.2-2, 3.4.3-8, 3.6.2.1-1 in part). 3.1's pinned
rows state 63 of 73 facts (65 before). G1 is no longer a range of 188 to 204 by the judge's luck: the 16 margin rows
take Opus's reading. The leftover risk is Opus's own: one of the 6 trial rows (3.1.4.1-7) was whole in 1 of 3 Opus
draws.

**A caution for the second-judge counts.** On the 16 tie-broken rows the Haiku file now holds Opus's verdict, the same
cached answer as in `written-3.x-opus.tsv`, so Haiku against Opus agrees there by construction: the same verdict on 256
of 269 rows (246 before), of which 240 of the other 253 are two independent readings.

**OCR A to 3 draws (task G1.12i).** The 79 judgeable OCR A rows now have 3 Haiku draws too (158 calls through the
subagent route). None of them is whole in any draw, so no row needed Opus. In part 41 to 50, not at all 38 to 29: 13
rows rose from not at all to in part and 4 fell; the draws disagree on 21 of the 79.

## What Opus found missing, written (task G1.12j)

Each of the 9 margin rows the Opus tie-break left short (above) got claims for the gap Opus named, 60 in all (14 new
local terms, 10 new ontology terms), written in `data/alevel/written/` and tagged with the row; 16 earlier claims that
already state part of a row were tagged with it too (the mitosis claims of 3.2.2-4 for 3.4.3-6, for example). None
needed a new construct. What each gap became:

| row | gap | claims (read back) |
|---|---|---|
| 3.1.4.1-7 | F7, binding sites in general | an active site, an antigen-binding site and a receptor's site are each a binding site of a protein; the folded shape determines a binding site's shape, which determines what it binds |
| 3.1.4.1-9 | F3, F4 | every polypeptide of haemoglobin has exactly 1 haem; fully loaded haemoglobin has 4 oxygen, 1 per haem; a channel protein spans the membrane and is selective for particular ions or molecules |
| 3.2.4-8 | specific to one antigen; made by plasma cells in response | plasma cells derive from B cells and make immunoglobulin; an antigen increases immunoglobulin production; an antibody is specific to one antigen |
| 3.2.4-9 | 4 chains, heavy and light; constant region; disulfide bridges | most antibodies have 4 polypeptides, 2 heavy and 2 light (the light lighter); each chain has a variable and a constant region; variable regions differ in amino acid order; disulfide bridges bond light to heavy and heavy to heavy |
| 3.3.1-3 | metabolic rate | size lowers metabolic rate per unit mass; a larger ratio raises heat loss per unit volume, and so (mammals, birds) metabolic rate per unit mass; that raises oxygen use per unit mass |
| 3.4.3-6 | 2 against 4 cells; ploidy kept | cells from mitosis keep the parent's chromosome number, cells from meiosis have half; a mitotic cycle has 1 nuclear division (and the earlier 2 cells, 4 haploid cells, 2 divisions) |
| 3.6.1.2-1 | responds only to mechanical stimuli | a Pacinian corpuscle is specific to one kind of stimulus and detects neither light, chemicals nor temperature; most sensory receptors are specific to one kind |
| 3.6.4.2-1 | sources and sinks of blood glucose | carbohydrate digestion, glucose absorption, liver glycogenolysis and gluconeogenesis raise blood glucose; glucose import into cells, glycogenesis, respiration and insulin lower it |
| 3.6.4.2-2 | glycogenesis in the liver; what gluconeogenesis makes | liver glycogenesis takes glucose and gives glycogen, and insulin speeds it; liver gluconeogenesis gives glucose, from glycerol or amino acids |

"Most" on the antibody counts because IgM and secretory IgA join several 4-chain units.

**Selector.** 70 rows met a new candidate; 11 gained claims and none lost one (G1.12d's rule). Besides the 9 rows:
3.1.2-6, 3.2.4-11, 3.4.3-5, 3.6.4.1-3 and 3.6.4.2-7.

**Result. G1 192 to 201 of 301 (63.8 to 66.8 percent; in part 63 to 57, not at all 14 to 11).** 14 rows were judged again
(3 Haiku draws each, 42 calls; 14 Opus second-judge calls, all through the subagent route). All 9 margin rows are now
whole: 8 on all 3 Haiku draws, and 3.1.4.1-9 (yes, yes, partly) by the Opus tie-break. Opus as second judge, read
independently on the same inputs, also says whole on all 9. 3.1's pinned rows state 66 of 73 facts (63 before). Of the
other 5 rows, 3.2.4-11 and 3.6.4.2-7 rose from not at all to in part (one new claim each, not the row's topic) and the
other 3 kept their verdicts. 8 rows now take the Opus tie-break, down from 16.

## What Opus found missing on 7 more heading rows, written (task G1.12k)

The same recipe as G1.12j, on 4 heading rows whose saved reasons (`verdicts.tsv`, `written-3.x-opus.tsv`) name a plain
gap, and on the 3 rows that took the tie-break and were not whole. 88 claims (17 new local terms, 24 new ontology terms,
among them CL memory B and T cells, MONDO type 1 and 2 diabetes, HP hypo- and hyperglycaemia, CL motor neuron); 4
earlier claims are tagged to the rows too (meiosis's 2 divisions and its 4 haploid cells from 1 diploid cell for
3.4.3-5; meiosis's genetically different cells for 3.4.3-8). None needed a new construct.

| row | gap | claims (read back) |
|---|---|---|
| 3.2.4-11 | memory cells; primary against secondary response | memory B and T cells form in the primary response, live long and take part in the secondary; memory B cells divide by mitosis and can become plasma cells; plasma cells and antibody production in both; the secondary starts sooner and makes more antibody; memory cells give immunity |
| 3.6.4.2-7 | causes of type I and II; management | type I is autoimmune and destroys the beta cells, so no insulin is secreted; insulin resistance (target cells less responsive) and obesity bring on type II, whose muscle and fat cells take up less glucose, and in some less insulin is secreted; both raise blood glucose; insulin injections manage type I (and some type II); controlled carbohydrate intake manages both; weight loss and exercise manage type II |
| 3.4.3-5 | cells after each division; chromatids | meiosis I takes 1 diploid cell to 2 haploid cells, meiosis II each haploid cell to 2; cells from meiosis I have half the chromosome number; each chromosome has 2 chromatids after meiosis I and 1 after meiosis II |
| 3.6.4.1-3 | why steady: substrate, water potential | glucose homeostasis keeps blood glucose near a set point and prevents hypo- and hyperglycaemia; respiration uses glucose, and blood glucose supplies it; hypoglycaemia lowers respiration and ATP; more blood glucose lowers the blood's water potential and draws water out of cells by osmosis, less raises it |
| 3.4.2-2 | single strands; clover leaf; hydrogen bonds; amino acid site | mRNA and tRNA are single strands of ribonucleotides; mRNA is linear and carries codons; tRNA folds into a clover leaf held by hydrogen bonds between paired bases, has an anticodon and an amino acid attachment site, and is much shorter than mRNA |
| 3.4.3-8 | gametes haploid; how fusion adds variation | a gamete is a haploid cell; fertilisation fuses 2 gametes into 1 diploid cell; which gametes fuse is random; fusion brings a new combination of alleles from 2 parents, which adds genetic variation |
| 3.6.2.1-1 | cell body, dendrites, axon terminals | a motor neurone has a cell body (with the nucleus, in the central nervous system), dendrites, a long axon usually wrapped in a myelin sheath made by Schwann cells, with nodes of Ranvier, and axon terminals against muscle fibres |

One claim was dropped before judging: "every chromosome of a diploid cell has 2 chromatids" is false outside the time
between replication and division.

**Selector.** Two rounds (93 Haiku calls, the second after the 3 tie-break rows' claims went in): 10 rows gained
claims and none lost one. Besides the 7 rows: 3.2.4-4 and 3.2.4-7 (memory T cells; antibody production) and 3.6.4.2-1
(4 diabetes claims on blood glucose).

**Result. G1 201 to 207 of 301 (66.8 to 68.8 percent; in part 57 to 51, not at all 11).** 10 rows were judged again
(3 Haiku draws each, 30 calls) and the Opus second-judge files refreshed on the same 10 (10 Opus calls; the one
tie-break reused Opus's cached answer). All through the subagent route.

| row | Haiku before | Haiku draws now | now | Opus before | Opus now |
|---|---|---|---|---|---|
| 3.2.4-11 | in part | partly, yes, yes | whole (tie-break) | not at all | whole |
| 3.6.4.2-7 | in part | yes, yes, yes | whole | not at all | whole |
| 3.4.3-5 | whole | yes, yes, yes | whole | in part | whole |
| 3.6.4.1-3 | in part | yes, yes, yes | whole | in part | whole |
| 3.4.2-2 | in part (tie-break) | yes, yes, yes | whole | in part | whole |
| 3.4.3-8 | in part (tie-break) | yes, yes, yes | whole | in part | whole |
| 3.6.2.1-1 | in part (tie-break) | yes, yes, yes | whole | in part | whole |

The other 3 rows kept their verdicts: 3.2.4-4 not at all (Opus not at all to in part: T cell activation, clonal
selection and what helper and cytotoxic T cells do are still missing), 3.2.4-7 in part (B cells, clonal selection and
plasma cell clones), 3.6.4.2-1 whole. 6 rows now take the Opus tie-break, down from 8: the 5 whole ones left (3.1.4.1-9,
3.1.4.2-5, 3.2.1.3-5, 3.3.1-2, 3.8.3-4) and 3.2.4-11. 3.1's pinned rows unchanged (66 of 73 facts).

## The T and B cell responses, written (task G1.12l)

The same recipe on the two immune heading rows G1.12k left short. Opus's saved reasons named the gaps: for 3.2.4-4
(T cells), activation by antigen-presenting cells, clonal selection, and what helper and cytotoxic T cells do; for
3.2.4-7 (B cells), B cells themselves, clonal selection, plasma cells and the release of monoclonal antibodies by a
clone. 52 claims (9 new local terms, 14 ontology terms, cell death already in the textbook rounds: CL professional antigen presenting cell; GO antigen
processing and presentation, T and B cell activation and proliferation, T and B cell receptor complexes, T cell
mediated cytotoxicity, T and B cell mediated immunity, cytokine production, cell death; PR perforin-1), and 7 earlier
claims tagged to the rows (helper T cells activate cytotoxic T cells, B cells and phagocytes; memory T cells come from
T cells and form in the primary response; plasma cells come from B cells and make antibodies). The 6 claims about
antigen-presenting cells are tagged to 3.2.4-5 too (what antigen-presenting cells do), a heading row with no claim
until now. None needed a new construct.

| row | claims (read back) |
|---|---|
| 3.2.4-4 | helper and cytotoxic T cells are T cells; a T cell has T cell receptors, each specific to one antigen; some phagocytes are antigen-presenting cells, which present antigen on their surface after phagocytosis; the receptor binds that antigen and the presenting cell activates helper T cells; antigen sets off clonal selection, which precedes T cell proliferation by mitosis into a clone, genetically identical and specific to one antigen; helper T cells make cytokines, which raise B cell and cytotoxic T cell proliferation and phagocytosis; a cytotoxic T cell binds antigen on an infected body cell, holds perforin, which makes pores in that cell's membrane and so kills it; the cell-mediated response (T cell mediated immunity) is adaptive and includes T cell activation and cytotoxicity |
| 3.2.4-7 | the humoral response (B cell mediated immunity) is adaptive, carried out by B cells, and includes antibody production; a B cell has receptors specific to one antigen that bind it, and presents antigen; B cells take part in clonal selection, which precedes B cell proliferation by mitosis into a genetically identical clone; the clone develops into plasma cells and memory B cells; a plasma cell clone comes from a B cell clone and releases monoclonal antibodies, identical and specific to one antigen; antibodies are in the blood |

**Selector.** One round, 42 Haiku calls (the rows that met a new candidate): 5 rows gained claims and none lost one.
Besides the 3 rows: 3.2.3-1 (a membrane claim of 3.1.3-9) and 3.8.4.1-7 (one of its own claims); both stay whole.

**Result. G1 207 to 210 of 301 (68.8 to 69.8 percent; in part 51 to 50, not at all 11 to 10, no claim 32 to 31).**
5 rows judged again (3 Haiku draws each, 15 calls), and the Opus second-judge files refreshed on the same 5 (5 calls).
No draws split, so no tie-break. All through the subagent route.

| row | Haiku before | Haiku draws now | now | Opus before | Opus now |
|---|---|---|---|---|---|
| 3.2.4-4 | not at all (partly, no, no) | yes, yes, yes | whole | in part | whole |
| 3.2.4-7 | in part (partly, partly, partly) | yes, yes, yes | whole | in part | whole |
| 3.2.4-5 | no claim | yes, yes, yes | whole | none | whole |
| 3.2.3-1 | whole | yes, yes, yes | whole | whole | whole |
| 3.8.4.1-7 | whole | yes, yes, yes | whole | whole | whole |

Haiku and Opus now agree on all 38 judgeable rows of 3.2. Rows that take the tie-break stay at 6.

## Claims written to the pinned facts of 3.2 and 3.3 (task G1.13j)

G1.13b and c pinned required facts for the 41 heading rows of 3.2 and 3.3 (258 facts); their claims stated 15 of them.
This task wrote claims to the fixed lists, fact by fact, the G1.12j to l recipe against a fixed list.

**Route.** The 8 rows G1.13b lost or left nearest (3.2.4-4, -5, -7, -8, -9, -11; 3.3.1-1, -3) were written by hand
first (109 claims). The other 33 rows went to a workflow: 13 Opus writers (2 or 3 rows each, reading the row's facts,
current read-backs and the judge's reason) and, per writer, an Opus reviewer told to refute each claim (true as read?
right CURIE? types against RO? every fact covered?) and return a corrected draft. Reviewers dropped claims false as
universals (lumen glucose below the cell's after a meal; every oxygen loading in the lung, false for a fetus), swapped
wrong ontology terms for local ones (GO antigenic variation is programmed switching, not mutation) and wrapped partial
truths in "most". The drafts were merged by script (an alias whose CURIE already existed was mapped to the old alias),
emitted and built: all 924 claims compiled on the first build after merge and read back. Then the selector (fresh on
the 41 rows, then the ordinary run, 180 rows that met a new candidate), the Haiku judge (3 draws, Opus tie-break) and
the Opus second judge on every section whose inputs changed. One fix round wrote 8 claims and 5 retags for gaps the
judge named (nuclear envelope breakdown in prophase, smooth ER without ribosomes, haemoglobin's 4 chains, a faster
supply of oxygen and substrate). 20 local labels broke the house rule (over 12 words, or "which" and "is"); they were
shortened and the rows they touch judged again.

**What was written.** 924 claims (414 in 3.2, 510 in 3.3), 595 new terms: 146 ontology terms (GO, CL, UBERON, CHEBI,
PATO, PR among them: GO nuclear membrane disassembly, protein secretion, smooth ER; UBERON interstitial fluid; CL
malignant cell reused) and 449 local ones. No new construct. One habit to keep: a universal that holds only for the
usual case (most antibodies are 4 chains; IgM is 20) was restated on a narrower subject (an antibody monomer has
exactly 4 chains; an antibody has at least 1 monomer), which the judge accepts where "most" fails.

**Result, after the rebase on PR 107. G1 195 to 229 of 301 (64.8 to 76.1 percent; in part 40 to 37, not at all 41
to 17, no claim 25 to 18).** PR 107 (G1.13d, e, g) pinned facts for 3.4, 3.5 and 3.7 while this was in review, so
the branch was rebased on it and the selector and both judges were run again over the combined state (main's
generated files as the start, the commands below). 34 of the 41 rows are whole (0 before); facts stated 15 to 241 of
258 (115 of 122 in 3.2, 126 of 136 in 3.3). No row outside 3.2 and 3.3 changed its verdict. 5 of the 6 immune rows
lost by G1.13b are whole again, and 3.3.1-3; 3.3.1-1 is in part.

Before the rebase the same claims gave 202 to 239 (37 rows whole, 248 facts). The selector is path-dependent: rerun
fresh, it chose differently on 27 of the 41 rows, and 3 rows whole before now miss claims that state their facts.

| row | verdict | what is still missing (judge's reason) |
|---|---|---|
| 3.2.3-6 | in part (Opus tie-break) | F1: a larger area lets more molecules cross at once (the claim says area raises the rate) |
| 3.2.4-2 | in part (3 of 3 draws) | F2, antigens tell pathogens, toxins and abnormal cells apart; F3, binding only a complementary antigen. The selector dropped 4 claims it chose before the rebase |
| 3.2.4-9 | in part (3 of 3 draws) | F1, the two heavy chains identical; F2, chains held by disulfide bridges; F3, two binding sites on the whole antibody. F5's claim now says the constant region is shared within one class, not by every antibody (review of this PR) |
| 3.2.4-13 | in part (Opus tie-break) | F5, memory cells cause long-lasting immunity; F6, passive immunity is short because the antibodies are broken down |
| 3.3.1-1 | in part | F1, the ratio as area divided by volume, and F3, 6/L for a cube: a quotient of quantities, the G1.9i gap; claims give cubes of side 1, 2 and 3 cm |
| 3.3.2-9 | not at all | evidence for the smoking and lung disease link, and the laws it led to: statements about method and policy, no claim form |
| 3.3.2-10 | in part (Opus tie-break) | correlation against cause in general: the same |

The Opus second judge (one draw, same inputs) calls 34 of 41 rows of 3.2 and 20 of 26 judgeable rows of 3.3 whole, and
agrees with Haiku on 38 and 23. Where they differ Haiku says whole and Opus in part: 3.2.1.3-1, 3.2.3-2, 3.2.4-11,
3.3.4.1-11, 3.3.4.2-3, 3.3.4.2-4. 12 rows now take the Opus tie-break (5 before).

**Cost.** API $0: the `claude` CLI could not log in, so every call went through the subagent route. About 5.6 million
subagent tokens: 2.2 million for the 26 writers and reviewers, about 3.4 million answering about 250 selector
calls, about 240 Haiku judge draws and about 70 Opus calls (tie-breaks and second judge). The rerun after the rebase:
68 selector calls, 84 Haiku draws and 28 Opus calls, about 1.1 million subagent tokens.

```bash
S=$SCRATCH   # any scratch directory
# write claims (data/alevel/written/aqa-3.x.tsv, entities.tsv), then
uv run python scripts/alevel/emit_written.py && scripts/dev/lake.sh build ALevel
R=$(cut -f2 data/alevel/required_facts.tsv | grep -P '^3\.[23]\.' | sort -u)
uv run python scripts/coverage/select_claims.py run --model haiku --fresh --rows $R --pending $S/sel.json
uv run python scripts/coverage/select_claims.py run --model haiku --pending $S/sel.json   # rows that met a new candidate
uv run python scripts/coverage/judge.py run --model haiku --out data/alevel/judge/verdicts.tsv --pending $S/j.json
uv run python scripts/coverage/judge.py run --model opus --board AQA --section 3.2 --draws 1 --out data/alevel/judge/written-3.2-opus.tsv --pending $S/o.json
# each --pending file: model_calls split, one subagent per batch, model_calls fill, rerun until 0 calls wait
```

## Claims written to the pinned facts of 3.4, 3.5 and 3.7, and the last rows of 3.2 (tasks G1.13k and G1.13j remainder)

G1.13d, e and g pinned required facts for the 27 heading rows of 3.4, 3.5 and 3.7 (166 facts); their claims stated 25 of
136 on the 22 rows that had any, and 3.4.3-6 was the only one whole. Four rows of 3.2 were left by G1.13j.

**The 3.2.4 rows were not a selector problem.** G1.13j said 3.2.4-2, -9 and -13 lost claims to a fresh selector run. A
fresh rerun on the three rows gave the same choices (two of the three prompts were cached, so the same answer came
back). And a row's own written claims are always shown to the judge (`judge.load_rows`), selected or not: 3.2.4-9's
judge read "every antibody monomer has exactly 2 heavy chains" and still said F1 missing, because the fact is about
an antibody. The fix was claims on the fact's own subject (the heavy chains of an antibody are identical; most
antibodies have exactly 2 binding sites) and retags of claims written for neighbouring rows (11).

**Route.** As G1.13j: 12 Opus writers (2 or 3 rows each, the 4 rows of 3.2 as one) and, per writer, an Opus reviewer
told to refute each claim. New this time: a preview script (`preview.py` in the run's scratch, not committed) applied a
draft to a temporary copy of `data/alevel/written/`, rendered the Lean and printed each claim's read-back and the exact
judge input, so writers saw what the judge would see without a build; it also checked the label rule and alias or
curie clashes. A merge script folded the 12 drafts in (one alias clash: a local `river` mapped to ENVO's). 825 claims
and 88 retags; 2 of the 825 failed the build on RO typing (an environmental factor "regulates" gene expression; a
process passed as a phenotype target) and were restated. Then the selector (fresh on the 30 rows, then the ordinary
run: 170 rows met a new candidate), the Haiku judge (3 draws, Opus tie-break) and the Opus second judge. One fix round
for the 7 rows Opus called in part (13 claims, 3 retags: an antigen-binding site has a shape complementary to one
antigen; offspring differ genetically from each other and from their parents; stabilising selection leaves the mean
unchanged; both alleles are expressed in a codominant heterozygote; a difference in alleles is genetic variation;
mutation makes new alleles), and one claim by hand for 3.2.3-6 F5 (a steeper water potential gradient speeds osmosis).

**What reviewers caught.** Universals false at the edges: a cell made by meiosis has no homologous pair (false for an
autopolyploid); decomposition puts ions into the soil (not in water); ABO genotype fixes blood group (the Bombay
phenotype); one X-linked recessive allele shows in a male (pseudoautosomal genes, XXY); mycorrhiza is mutualism
(mycoheterotrophs); a `.less` that read "every drift in a small population exceeds most in a large one" (one
generation's drift can be near zero); "adaptation is determined by the environment" (alleles determine, the
environment selects). A label that made its claim false ("two genes on different chromosomes" for unlinked genes). 6
claims dropped, about 40 restated and about 50 added.

**Result. G1 229 to 259 of 301 (76.1 to 86.0 percent; in part 37 to 23, not at all 17 to 6, no claim 18 to 13).**
All 27 heading rows of 3.4, 3.5 and 3.7 are whole for Haiku, and 3.2.3-6, 3.2.4-2, -9, -13; facts stated 332 to 480
of 497 (all 166 of 3.4, 3.5 and 3.7, all 122 of 3.2). The Opus second judge calls 30 of these 31 rows whole (3.4.3-6,
whole before this task, is in part for Opus: unchanged). Sections 3.5 and 3.7 agree on every row; 3.4 on 43 of 44.
One row outside the targets moved: 3.1.4.1-9 gained a selected claim and is whole on all 3 draws (it took the
tie-break before).

3.2.3-6 is whole by the tie-break (Haiku draws in part, in part, whole; Opus whole), so it may flip on a rerun.

Review fixes (PR 110): 3.5.4-5's claims now use `@saprobiont`, the alias 3.5.4-3 uses (a second alias,
`@saprobionts`, had split one class in two; dropped). 3.7.1-6's linked-cross claim bounds the expected recombinant
percentage (0 to 50), not the observed one, which a finite cross can push past 50. The selector reran on these rows
and on the rows that had their claims as candidates (3.1.1-6, 3.5.4-3, 3.6.4.2-2), plus 3.7.1-8, which met a new
candidate; all kept their choices. Rejudged the two rows: both stay
whole for Haiku and Opus, so G1 is unchanged. 3.7.1-6 is now whole by the tie-break (Haiku draws whole, in part,
whole: one draw read "under 50 percent" as not saying recombinants are few), so it too may flip on a rerun.

| what is left on pinned rows | why |
|---|---|
| 3.1.2-4, 3.1.2-8, 3.1.3-6, 3.1.4.1-6, 3.1.4.2-4, 3.1.5.1-6 (one or two facts each) | 3.1's own pinned rows, written by hand in G1.4; never had a G1.13 writer pass (G1.4c) |
| 3.3.1-1 F1, F3 | a quotient of quantities (G1.9i) |
| 3.3.2-9, 3.3.2-10 F2, F3 | method and policy: no claim form |

Of the 42 rows not whole, 32 are the unpinned heading rows of 3.6 and 3.8 (G1.13f, h), 9 the rows above, and 1 the
history-of-ideas row 3.1.4.2-6 (no claim).

**Cost.** API $0: every call through the subagent route. About 3.9 million subagent tokens: 2.0 million for the 26
writers and reviewers, 0.8 million for about 230 selector calls, 1.1 million for about 140 Haiku draws and about 50
Opus calls (tie-breaks and second judge).

```bash
S=$SCRATCH
# the 31 target rows: the 27 heading rows of 3.4, 3.5 and 3.7, and 4 of 3.2 (space-separated: the selector's --rows)
ROWS="3.2.3-6 3.2.4-2 3.2.4-9 3.2.4-13 3.4.2-2 3.4.2-7 3.4.3-5 3.4.3-6 3.4.3-7 3.4.3-8 3.4.4-3 3.4.4-8 3.4.4-10
3.4.5-5 3.5.1-4 3.5.4-3 3.5.4-4 3.5.4-5 3.5.4-7 3.7.1-6 3.7.1-8 3.7.2-3 3.7.3-4 3.7.3-7 3.7.3-8 3.7.3-9 3.7.3-10
3.7.3-11 3.7.3-12 3.7.4-6 3.7.4-10"
# claims: drafts merged into data/alevel/written/*.tsv, then
uv run python scripts/alevel/emit_written.py && scripts/dev/lake.sh build ALevel
uv run python scripts/coverage/select_claims.py run --model haiku --fresh --rows $ROWS --pending $S/sel.json
uv run python scripts/coverage/select_claims.py run --model haiku --pending $S/sel.json
uv run python scripts/coverage/judge.py run --model haiku --out data/alevel/judge/verdicts.tsv --pending $S/j.json
for s in 3.1 3.2 3.3 3.4 3.5 3.6 3.7 3.8; do
  uv run python scripts/coverage/judge.py run --model opus --board AQA --section $s --draws 1 --out data/alevel/judge/written-$s-opus.tsv --pending $S/o$s.json
done
# each --pending file: model_calls split, one subagent per batch, model_calls fill, rerun until 0 calls wait
```

## Required facts and claims for 3.6 and 3.8 (tasks G1.13f and G1.13h)

The last 41 heading rows: 3.6 response to stimuli (28) and 3.8 gene expression (13). Both halves of the job in one
task: pin the facts (the G1.13b to g merge route), then write claims to them (the G1.13j, k recipe).

**Facts.** Sonnet and Opus each wrote facts for every row with the 80 pinned rows as examples of grain, Opus merged
the two (3.6: 181 and 186 to 194; 3.8: 85 and 92 to 92), and an independent Opus reader labelled every fact
(`trials/3.x-merged-opus-reader.tsv`). It flagged 6 of 286 and I agreed with all: dropped as off the row, what a DNA
probe is and how it hybridises (3.8.4.2-3, both belong to 3.8.4.2-1); dropped as misleading, that low blood glucose
makes cells swell and burst (3.6.4.1-3); reworded, a resting potential held by equilibrium, a substitution changing
"at most one amino acid", and the distal tubule placed in the medulla. Pinned: 3.6 193 facts (6.9 a row), 3.8 90
(6.9), at most 8 a row. Copy test clean. Three more were reworded while claims were written, because the claim
reviewers found them false or long: fast-twitch fibres have "thicker" myosin filaments (they are the same width:
now "many"), glucagon and adrenaline "do not enter the cell" (liver cells take adrenaline up: now "act from outside
the cell"), and 3.6.4.3-3 F8 (36 words, over the 30-word limit). The reader had passed the first two.

Haiku controls: with a row's own facts as claims it finds all of them on all 121 pinned rows. With one left out it
misses exactly that one on 115 of 121; the 6 misses are all new (3.6 and 3.8). On 3.6.1.1-5, 3.6.1.2-1 and 3.6.2.1-5
the dropped fact overlaps a neighbour (the reflex is fast and unconscious; stretch-mediated channels; the refractory
period defined, then its cause) and Haiku credits it from that; on 3.6.2.2-4 it is a plain miss; on 3.6.4.1-2 and
3.8.4.3-4 it misses a second fact as well. Recorded as exceptions in the test (`DROP_MISSES_HAIKU`), not tuned away.

**Claims.** 16 Opus writers (2 to 4 rows each) and, per writer, an Opus reviewer told to refute, with the G1.13k
preview (a draft applied to a temporary copy of `written/`, rendered, and the exact judge input printed; scratch, not
committed). The merge script mapped aliases by curie and, new this time, local terms by label, so two drafts' "myosin
head" became one term; reviewers were also told to read a neighbouring draft and use its aliases. 1,350 claims (974
in 3.6, 376 in 3.8), 767 new terms (661 local), 81 retags. 5 claims failed the first build on RO typing ("determined
by" with a process as object) and were restated as "depends on"; two local labels broke the house rule ("whether to
have children") and were renamed.

What reviewers caught (about 90 restated, 7 dropped, 30 added): universals false outside the textbook case (every
neuromuscular junction is cholinergic: insects use glutamate; every Schwann cell myelinates; every myelin sheath is
made by a Schwann cell; insulin speeds glucose uptake into all cells; ADH acts on the whole distal tubule; every
tumour suppressor controls division: BRCA1 repairs DNA; every primer is DNA; most somatic gene therapy must be
repeated), wrong or too narrow terms (PR:P68133 is human skeletal actin, not actin; CL:0002371 reads "adult somatic
cell", wrong for infant gene therapy; an ontology "unidimensional cell growth" for cell elongation), labels that
carried the fact or made the claim false ("nylon membrane", "high likelihood of return after treatment"), and facts
the claims only reached through a label (the medulla's role in heart rate).

**Result. G1 259 to 288 of 301 (86.0 to 95.7 percent; in part 23 to 11, not at all 6 to 1, no claim 13 to 1).** 38 of
the 41 rows are whole for Haiku; facts stated 480 to 759 of 780 (279 of 283 on 3.6 and 3.8). The selector ran fresh
on the 41 rows, then on the 114 rows that met a new candidate; no row outside 3.6 and 3.8 changed its verdict. The
Opus second judge calls 40 of 42 rows of 3.6 and 36 of 38 of 3.8 whole and agrees with Haiku on 40 and 37.

| row | Haiku | missing (judge's reason) | why |
|---|---|---|---|
| 3.6.1.2-1 | in part (3 of 3) | F1, every receptor responds to one kind of stimulus | stated as "most" (Opus calls it whole) |
| 3.6.4.3-3 | in part (3 of 3) | F1, the collecting duct as part of the nephron | it is not, by most anatomy: the claims say it joins the nephron |
| 3.8.4.3-2 | in part (Opus tie-break) | F7, every child's band matches a parent's | stated as "most": new mutations break it |

Opus differs on 3.6.2.2-1 (many mitochondria only in some presynaptic knobs) and 3.8.2.3-1 (no causal link from
capsule to staying in place). All four are facts stated more strongly than the biology allows; the claims stay true
and the judge sees the hedge. Rows not whole now: these 3, 3.1's 7 (G1.4c, G1.9l), 3.3.1-1 and 3.3.2-9, -10 (G1.13l).

**Cost.** API $0: every call through the subagent route. About 5 million subagent tokens: 0.6 million for the facts
(writers, merge, readers, controls), 2.4 million for the 32 writers and reviewers, 2.0 million for about 200 selector
calls, about 160 Haiku draws and about 100 Opus calls (tie-breaks, second judge, reruns after the fact rewords).

```bash
S=$SCRATCH; W="uv run python scripts/coverage/write_facts.py"; T=data/alevel/trials; E="--examples data/alevel/required_facts.tsv"
for s in 3.6 3.8; do
  $W write --section $s --model claude-sonnet-5-5 $E --out $T/$s-written-sonnet.tsv --pending $S/ws$s.json
  $W write --section $s --model claude-opus-5-5 $E --out $T/$s-written-opus.tsv --pending $S/wo$s.json
  $W prune --model claude-opus-5-5 --draft $T/$s-written-sonnet.tsv $T/$s-written-opus.tsv --out $T/$s-merged-opus.tsv --pending $S/m$s.json
done
# reader per section, facts into required_facts.tsv, then the two controls (judge.py --facts-only --control [--drop-one])
# claims: drafts merged into data/alevel/written/*.tsv, then
uv run python scripts/alevel/emit_written.py && scripts/dev/lake.sh build ALevel
uv run python scripts/coverage/select_claims.py run --model haiku --fresh --rows $ROWS --pending $S/sel.json   # the 41 rows
uv run python scripts/coverage/select_claims.py run --model haiku --pending $S/sel2.json
uv run python scripts/coverage/judge.py run --model haiku --out data/alevel/judge/verdicts.tsv --pending $S/j.json
for s in 3.1 3.2 3.3 3.4 3.5 3.6 3.7 3.8; do
  uv run python scripts/coverage/judge.py run --model opus --board AQA --section $s --draws 1 --out data/alevel/judge/written-$s-opus.tsv --pending $S/o$s.json
done
# each --pending file: model_calls split, one subagent per batch, model_calls fill, rerun until 0 calls wait
```

## 3.1's pinned rows (task G1.4c)

**Answer: facts stated in 3.1 go from 66 to 71 of 73, and G1 from 95.7 to 97.0 percent (288 to 292 of 301).**
3.1.2-4, 3.1.2-8, 3.1.3-6 and 3.1.4.1-6 are whole for Haiku (3 of 3 draws) and for the Opus second judge.

| row | fact that was missing | claims that state it (`data/alevel/written/aqa-3.1.tsv`) |
|---|---|---|
| 3.1.2-4 | F3, F4: the carbon-1 hydroxyl below or above the ring; same formula | the hydroxyl (part of alpha- or beta-glucose) located in the space below or above the ring as drawn; each form's C, H and O counts; the alpha or beta form determined by the hydroxyl's position |
| 3.1.2-8 | F9 (every second glucose turned over), then F7's and F10's reasons | cellulose has the 180-degree rotation of every second unit, which increases chain straightness; hydrogen bonds between neighbouring chains increase tensile strength; large size and insolubility decrease diffusion out of the cell; dissolved solutes lower water potential |
| 3.1.3-6 | F3: many energy-rich C-H bonds per mass, so a compact store | triglyceride has the quality "high number of C-H bonds per unit mass", which increases energy stored per unit mass; C-H bond has role energy store; triglyceride has role compact energy store |
| 3.1.4.1-6 | F2: hydrogen bonds weak but many | in most cases a protein has a large number of hydrogen bonds between polar R groups |

**No reason link was needed for 3.1.3-6.** G1.4b parked F3 on C12. A quality that names "many per mass" (as
`many_mitochondria` does for cells) is the agent of an effect, and the judge reads the effect as the "so".

**Review.** One Opus reviewer, told to refute, read the first 22 claims. It dropped "alpha-glucose is an isomer of
glucose": an isomer of glucose is another compound, so the claim contradicts "alpha-glucose is a glucose". It also
dropped an unhedged "every active site is specific to one reaction or type": Rubisco's one active site carboxylates and
oxygenates. It restated 4 claims: "inversion" of every second unit became "rotation", since inversion means a change of
configuration; C-H bonds have the role "energy store", not the quality "energy-rich", since breaking a bond costs energy;
and two labels were made into names of qualities, not clauses. The 6 claims of the two fix rounds on 3.1.2-8 were not
reviewed again.

**Left.** 3.1.4.2-4 F4 ("each enzyme catalyses only one reaction or type") is stated as "most enzymes", which Haiku
reads as short on all 3 draws; Opus calls the row whole. This is G1.13n's case: the fact is stronger than the biology.
3.1.5.1-6 F4 (scientists once thought DNA too simple) is history of ideas (G1.9l). "Chromosome is carrier of genetic
information" now gives Haiku F3 on all 3 draws; Opus still wants "either could have been the genetic material". Opus
also calls 3.1.4.2-2 in part (unchanged).

**Route.** The subagent route only ($0 API). Selector: fresh on 3.1.3 and the 6 pinned rows (12 rows, 11 calls), then
the ordinary run (7, 3 and 1 calls over 3 rounds). Haiku judge: 10 rows (30 draws), then 3.1.2-8 twice more; 1 Opus
tie-break. Opus second judge: 10, then 1 and 1. 3.1.3-5 met new claims and now splits (in part, whole, whole; Opus
tie-break whole). `data/alevel/source/` was missing in the worktree, so the PDFs were fetched (hashes matched) and
`extract_spec.py` rebuilt `spec_verbatim.tsv`; `spec.tsv` did not change.

## Facts stronger than the biology (tasks G1.13n and G1.13o)

**Answer: G1 97.0 to 97.7 percent (292 to 294 of 301).** Nine pinned facts said more than is true; each now says what
is true. 3.1.4.2-4, 3.6.1.2-1, 3.6.4.3-3 and 3.8.4.3-2 are whole for Haiku and Opus. 3.6.2.1-1 and 3.8.2.3-1 went from
whole to in part for Haiku; Opus calls all 42 judged rows of 3.6 and all 38 of 3.8 whole.

| row, fact | was | now | why |
|---|---|---|---|
| 3.1.4.2-4 F4 | each enzyme catalyses only one reaction or type | most enzymes | Rubisco's one site carboxylates and oxygenates |
| 3.6.1.2-1 F1 | each type of receptor responds to one stimulus | most types | polymodal nociceptors |
| 3.6.4.3-3 F1 | the nephron includes the collecting duct | the distal tubule drains into a collecting duct | the collecting duct is not part of the nephron (it grows from the ureteric bud) |
| 3.8.4.3-2 F7 | each band of a child matches a parent's | nearly every band | new VNTR mutations |
| 3.6.2.2-1 F2 | the knob contains many mitochondria | often many | many central boutons have none (Opus flag) |
| 3.8.2.3-1 F2, F4 | capsule, so it stays in place; no capsule, so it invades | capsule and stays in place; usually no capsule and can invade | the capsule does not cause staying in place (Opus flag) |
| 3.6.2.1-1 F2 | cell body in the CNS | a somatic motor neurone's cell body in the CNS | autonomic motor neurones' cell bodies lie in ganglia |
| 3.6.2.1-1 F7 | nodes between neighbouring Schwann cells | most of them | in the CNS stretch of the axon oligodendrocytes make the myelin |

**G1.13o.** Three claims in `aqa-3.6.tsv` said what is false: .d (every motor neurone's cell body in the CNS) and .h
(terminals always on skeletal muscle) now hold for a new local term, `somatic_motor_neuron` (a motor neurone; no CL term
in our closure), and .j (myelin sheath part of a Schwann cell) now holds in the peripheral nervous system only. Those
three overstated claims had been holding up 3.6.2.1-1's whole verdict. Once they were true, the row's F2 and F7 showed
the same overstatement and were reworded (above). Haiku now misses F1 (carries impulses from the CNS: stated "in most
cases", since autonomic motor neurones start in a ganglion) and F3 (dendrites as extensions, a judge miss: 3 of 3
draws said so before). The row is in part, but its claims are now true. The textbook's `PR:P68133` for actin
(`TextbookClaimsR2`) is left: changing it means a new import, not a relabel.

**3.8.2.3-1 lost its whole verdict on a fact no one changed.** Its F7 (malignant tumours often need chemotherapy or
radiotherapy as well as surgery) was stated in all 3 draws before; with F2 and F4 reworded, all 3 new draws say the claims
give the treatments only "in some cases" and the return only against benign tumours. Opus calls the row whole.

**G1.13q (2026-12-18): the return half was a label.** Claim f31 existed, but `BLN:high_recurrence` read back as "greater
chance of return than a benign tumour"; relabelled "high likelihood of return after treatment". The 3 new Haiku draws
no longer cite the return, and miss F5 and F7 on "in some cases" against "often" (`Quantifier` has only some and most;
G1.13q-a). Opus: whole. Facts stated 764 to 763. Subagent route, $0: 3 Haiku draws, 1 Opus call; selector unchanged.

**Controls.** With its own facts as claims, Haiku finds all of them on all 121 rows. Drop-one is now exact on
3.6.1.2-1 (it was an exception), so 5 exceptions remain. Opus drop-one on 3.1 is exact. Two control answers came from batches
that held several calls, and both were wrong: the positive control of 3.6.1.2-1 missed F3, giving the reason of the
drop call in the same batch word for word, and the drop-one of 3.6.4.3-3 missed a second fact (F3 as well as F6). Each was asked once more,
alone, and the new answer kept. From here, one call per subagent.

**Route.** The subagent route only ($0 API; the CLI login had expired). About 60 Haiku and 9 Opus calls, about 1 million
subagent tokens. Same commands as G1.13f, h.

## Textbook actin and the somatic motor neurone (tasks G1.13r and G1.13p)

**Answer: G1 97.7 to 98.0 percent (294 to 295 of 301).** 3.6.2.1-1 is whole again, on all 3 Haiku draws and for
Opus; the textbook's actin is now actin in general. Facts stated on the pinned rows 766 to 768 of 780.

**G1.13r.** Round 2 grounded "actin" as `PR:P68133` (human ACTA1, skeletal muscle actin) in 3 claims (thin filaments
are mostly actin; the myosin head binds actin; myofilaments are made of actin). No ontology we import has a general
actin class: in PRO 73.1 each actin gene class (alpha skeletal, alpha cardiac, cytoplasmic 1 and 2, aortic smooth)
sits directly under "protein", with no actin family term above them; GO and ChEBI have none. NCIT has one
(`NCIT:C16258`), but NCIT is not imported. So the 3 claims now use the local term the A-level claims already had,
`BLN:actin`: a new table, `data/textbook/r2_regrounds.tsv` (from, to, kind, label, why), is applied by
`emit_lean_m2.py` to subject, object and mediator. `emit_written.py` reuses a textbook entity by curie, so the two
libraries now share one actin entity. Only those 3 claims and one entity changed. The read-back of each still says
"actin" (the old CURIE had no closure label), so no row's input changed: the selector and both judges had 0 calls
waiting, and G1 did not move. Nothing was added to the is_a closure, which has not been regenerated since program 01:
244 of the 702 ontology terms in the A-level claims are not in it (G1.13s).

**G1.13p.** F1 now reads "A motor neurone carries impulses to an effector, a muscle or gland; a somatic motor neurone
carries them from the central nervous system." The controls are clean (all 8 facts found with the facts as claims;
with F8 left out, exactly F8 missed). With F1 reworded, all 3 Haiku draws still missed it and said why: no claim gave
the somatic case, only "in most cases" for motor neurones in general. One claim was added, `aqa-3.6.2.1-1.f46`
(impulses in a somatic motor neurone start from the central nervous system), and the selector chose it. Then all 3
draws found all 8 facts (F3, the dendrites as extensions, came back too), and Opus calls the row whole. The judges
now agree on all 42 judged rows of 3.6.

**Route.** The subagent route only ($0 API): 3 Haiku selector calls, 2 control calls, 6 Haiku judge draws and 2 Opus
calls, one call per subagent. `data/alevel/source/` was fetched and `spec_verbatim.tsv` rebuilt; `spec.tsv` did not
change.

```bash
S=$SCRATCH
uv run python scripts/textbook/emit_lean_m2.py data/textbook/claims_m2 $S/obo/go.obo BioLean/Lib/TextbookClaimsR2  # GO releases/2026-07-26
uv run python scripts/alevel/emit_written.py && scripts/dev/lake.sh build
uv run python scripts/coverage/select_claims.py run --model haiku --pending $S/sel.json
J="uv run python scripts/coverage/judge.py run --model haiku --facts-only --control --draws 1"
$J --out data/alevel/judge/facts-control-haiku.tsv --pending $S/fc.json; $J --drop-one --out data/alevel/judge/facts-drop-haiku.tsv --pending $S/fd.json
uv run python scripts/coverage/judge.py run --model haiku --out data/alevel/judge/verdicts.tsv --pending $S/j.json
uv run python scripts/coverage/judge.py run --model opus --board AQA --section 3.6 --draws 1 --out data/alevel/judge/written-3.6-opus.tsv --pending $S/o36.json
# each --pending file: model_calls split --size 1, one subagent per call, model_calls fill, rerun until 0 calls wait
```

## G1.13s: the is_a closure rebuilt on the pinned releases

`used_curies.json` and `isa.json` dated from program 01, so 243 of the 702 non-local curies in
`data/alevel/written/entities.tsv` read back with our label instead of the ontology's. Rerun on the same releases
(the OBO files' `data-version` lines match `isa.json`'s; GO 2026-07-26 came from an earlier scratchpad), 652 are in
the closure and 3 are retired. 195 newly covered curies, 13 with an ontology label different from ours:

| curie | our label | ontology label |
|---|---|---|
| SO:0000120 | pre-mRNA (protein-coding primary transcript) | protein_coding_primary_transcript |
| GO:0035194 | RNA interference (regulatory ncRNA-mediated post-transcriptional gene silencing) | regulatory ncRNA-mediated post-transcriptional gene silencing |
| SO:0000643 | minisatellite (variable number tandem repeat, VNTR) | minisatellite |
| HP:0002721 | immunodeficiency | Immunodeficiency |
| PATO:0000592 | thin (decreased thickness) | decreased thickness |
| HP:0000822 | high blood pressure (hypertension) | Hypertension |
| HP:0003124 | high blood cholesterol (hypercholesterolaemia) | Hypercholesterolemia |
| UBERON:0001232 | collecting duct | collecting duct of renal tubule |
| UBERON:0001230 | Bowman's capsule | glomerular capsule |
| UBERON:0004639 | afferent arteriole of a glomerulus | renal afferent arteriole |
| UBERON:0004640 | efferent arteriole of a glomerulus | renal efferent arteriole |
| UBERON:0005164 | ascending limb of the loop of Henle | ascending limb of loop of Henle |
| UBERON:0001289 | descending limb of the loop of Henle | descending limb of loop of Henle |

14 G1 rows' read-backs changed: 3.2.4-15, 3.3.4.1-7, 3.3.4.1-10, 3.4.2-4, 3.4.2-5, 3.4.2-7, 3.6.4.3-2, 3.6.4.3-3,
3.8.2.2-5, 3.8.4.3-1, -2, -3, -4 and -6. The steady selector added 3 claims to 3.8.4.3-4, and on the full run 1
(`aqa-3.4.2-2.d`, tRNA is single-stranded) to 3.4.2-2, which the shifted retrieval now offered: 15 rows judged again.

| row | Haiku (3 draws) | Opus | cause |
|---|---|---|---|
| 3.4.2-7 | in part (F3) | in part (F3, F7) | F3: the coding strand is tied to "protein_coding_primary_transcript", no longer to pre-mRNA |
| 3.8.4.3-2 | in part (F1) | whole | F1: "minisatellite" no longer reads as VNTR |
| 3.3.4.1-7 | in part (F2, F8) | whole | not the swap (thin to decreased thickness): close to every cell, the drained fluid |
| 3.4.2-2 | in part (F3, F7) | in part (F4) | a claim added, nothing removed: fresh draws |

The other 11 are whole for both judges. G1 98.0 to 96.7 percent (295 to 291, on top of G1.13p); facts stated on pinned rows 768 to 762.

**Batching changed verdicts.** The first pass put 14 Haiku calls (and 7 Opus) in one subagent. Asked again one call
per subagent, 3.3.4.1-7 went from in part to whole for Opus and 3.4.2-7 gained a missing fact; 3.8.4.3-2 went from
whole to in part for Haiku. Every verdict above is from the single-call pass. One Haiku answer quoted words not in its
prompt; `fill` refused it and it was asked again.

**Route.** Subagents only ($0 API; the CLI login had expired). 4 selector calls, 45 Haiku and 15 Opus judge calls
in the kept pass, about 2.3 million subagent tokens with the discarded batched pass.

```bash
S=$SCRATCH; OBO=$S/obo   # the nine pinned OBO files
# the 15 rows judged again (comma-separated: judge.py's --rows; the selector takes them space-separated)
ROWS="3.2.4-15,3.3.4.1-7,3.3.4.1-10,3.4.2-2,3.4.2-4,3.4.2-5,3.4.2-7,3.6.4.3-2,3.6.4.3-3,3.8.2.2-5,3.8.4.3-1,3.8.4.3-2,3.8.4.3-3,3.8.4.3-4,3.8.4.3-6"
uv run python scripts/ontology/collect_entities.py
uv run python scripts/ontology/import_isa.py $OBO
uv run python scripts/coverage/select_claims.py run --model haiku --pending $S/sel.json     # then again with --rows ${ROWS//,/ }
uv run python scripts/coverage/judge.py run --model haiku --board AQA --rows "$ROWS" --out data/alevel/judge/verdicts.tsv --pending $S/j.json
for s in 3.2 3.3 3.4 3.6 3.8; do
  uv run python scripts/coverage/judge.py run --model opus --board AQA --section $s --rows "$ROWS" --draws 1 --out data/alevel/judge/written-$s-opus.tsv --pending $S/o$s.json
done
# model_calls split --size 1: one subagent per call
```

## G1.13t, u: the facts G1.13s lost, stated as claims

G1.13s left 4 rows in part (table above). Each missing fact is now a claim of its own; 4 local terms and 12 claims:

| row | fact | new claim (read back) |
|---|---|---|
| 3.8.4.3-2 | F1 VNTRs in non-coding DNA, repeat number varies | minisatellite is a variable number tandem repeat (VNTR); VNTR is a tandem_repeat; non-coding DNA has part VNTR; VNTR has characteristic variable number of repeats between individuals; VNTR has characteristic many copies of a base sequence one after another |
| 3.4.2-7 | F3 coding strand matches mRNA | in most cases: coding strand of DNA has characteristic base sequence of the mRNA, with thymine in place of uracil |
| 3.4.2-7 | F7 (Opus) table gives each codon's amino acid | genetic code table of mRNA codons has characteristic listing of the amino acid for each mRNA codon |
| 3.4.2-2 | F3 mRNA carries a sequence of codons | messenger RNA has part sequence of codons on an mRNA |
| 3.4.2-2 | F4 (Opus) hydrogen bonds hold the clover leaf | clover-leaf shape determined by hydrogen bond between complementary bases (part of transfer RNA) |
| 3.3.4.1-7 | F2 capillary beds close to every cell | capillary bed has characteristic closeness to every cell of the tissue it supplies |
| 3.3.4.1-7 | F8 the drained fluid is what did not return | tissue fluid that does not return to the capillaries is a interstitial fluid; drainage of tissue fluid into lymphatic vessels has target start location tissue fluid that does not return to the capillaries |

No pinned ontology has a VNTR class (SO gives VNTR only as a synonym of minisatellite, SO:0000643), so it is local
(`BLN:VNTR`). The coding strand claim keeps "in most cases": in eukaryotes the coding strand also holds the introns,
so it matches the mRNA only across the exons (the template-strand claim `aqa-3.4.2-7.k30` is worded the same way).

**Result.** All 4 rows whole again; G1 96.7 to 98.0 percent (291 to 295 of 301); facts stated on pinned rows 762 to
768 of 780. Haiku (3 draws): 3.4.2-7 and 3.8.4.3-2 whole on 3 of 3; 3.3.4.1-7 (in part, whole, whole) and 3.4.2-2
(whole, in part, in part: F3 still missed on two draws) split, and Opus's tie-break calls both whole. Opus (one draw)
calls all 4 whole. The shared VNTR claims also reach 3.8.4.3-1 and -4, re-judged: whole for both judges. The full
selector rerun found the new claims as candidates for 36 rows and chose them only on the rows they were written for.

**Route.** The `claude` CLI works again, so no subagents: 14 selector, 24 Haiku and 10 Opus calls (3.8.4.3-1 and -4 judged twice: the full selector rerun changed their input), about $0.55. The
judges need `data/alevel/source/spec_verbatim.tsv` (git-ignored); a new worktree regenerates it with
`extract_spec.py` after downloading the two PDFs (both SHA-256s matched `data/alevel/README.md`).

```bash
uv run python scripts/alevel/emit_written.py && scripts/dev/lake.sh build
ROWS="3.3.4.1-7,3.4.2-2,3.4.2-7,3.8.4.3-1,3.8.4.3-2,3.8.4.3-4"
uv run python scripts/coverage/select_claims.py run --model haiku
uv run python scripts/coverage/judge.py run --model haiku --board AQA --out data/alevel/judge/verdicts.tsv
for s in 3.3 3.4 3.8; do
  uv run python scripts/coverage/judge.py run --model opus --board AQA --section $s --rows "$ROWS" --draws 1 --out data/alevel/judge/written-$s-opus.tsv
done
uv run python scripts/coverage/g1.py
```

## G1.13v: three retired terms and Kimball's "bacterium" re-grounded

G1.13s found 3 A-level curies retired in the pinned releases, and Kimball grounding "bacteria" on NCBITaxon:1869227,
an unclassified taxon named "bacterium" that pulled "unclassified Bacteria" into the closure.

| alias | was | now | why |
|---|---|---|---|
| `animal_cell` | CL:0000548 (obsolete, replaced by CL:0000000 cell) | the 2 claims say `cellType := @cell, taxon := @metazoa` | CL's own definition of the retired term: "a native cell that is part of some Metazoa". CL:0000000 alone drops "animal" |
| `somatic_cell` | CL:0002371 (obsolete, replaced by CL:0000000) | `BLN:somatic_cell` | "cell" loses the row's point (iPS cells come from body cells, not germ cells); `Examples/Quantity.lean` said the same |
| `mitotic_decondensation` | GO:0007083 (obsolete, no replacement) | `BLN:mitotic_decondensation` | GO retired it as a spontaneous process; no live GO term is close (the only "chromatin decondensation" synonym is on negative regulation of heterochromatin formation) |
| Kimball `bacterium` | NCBITaxon:1869227 | NCBITaxon:2 Bacteria | the 4 records (3 compile) mean bacteria in general |

The A-level rows used the textbook rounds' entities for these curies, so the read-back had said "Animal cells" and
"adult somatic cells" (round 3's label, wrong for 3.8.2.1-7.b). The textbook rounds still use CL:0000548 and
CL:0002371, so the closure keeps 11 retired terms (12 before: GO:0007083 left).

`collect_entities.py` and `import_isa.py` reran on the pinned releases (`data-version` lines match `isa.json`; GO, SO
and PR are still the current releases, the rest were fetched from their release paths, ChEBI from `archive/rel256`).
The closure is 13,591 terms and 19,568 edges (13,534 and 19,479): 59 terms come in with 216 curies other pull requests
have used since G1.13s (G2's immunology, 108 of them UniProtKB), and "bacterium" and "unclassified Bacteria" leave.
Bacteria has 5 children now (`Tests/IsA.lean`). No term label changed. One stress pin moved: cellular organisms
have 136 known leaves, not 137, so `Examples/Transcription.lean`'s clade fractions are 25/714 and 32/561 (100/2877
and 256/4521); both stay unsupported.

8 read-backs changed: the 5 A-level claims above and the 3 Kimball statements ("bacterium" to "Bacteria"; Opus's
read-back check calls all 3 sound). The steady selector offered the Kimball AIDS statement to 3.2.4-15 as a new
candidate; Haiku did not choose it, so 3.2.4-15's input is unchanged. 3 rows judged again:

| row | Haiku (3 draws) | Opus | note |
|---|---|---|---|
| 3.1.2-8 | whole, in part, in part: split; tie-break whole | whole | F4 missed by 2 draws |
| 3.2.1.1-1 | in part (F4, F6, F7, F8) on 3 of 3 | whole | not the re-grounding: see below |
| 3.8.2.1-7 | whole on 3 of 3 | whole | |

**3.2.1.1-1 is Haiku reading hedges, not the new term.** All 3 draws say the hedged claims ("in most cases: chloroplast
has part granum", "in some cases" for the lysosome's inputs, free ribosomes, algal and fungal walls) say less than the
facts; none names the Golgi claim that changed. A control, 3 fresh Haiku draws on the old wording ("in a Animal cells"),
also gives in part 3 of 3 for the same hedges. Its saved verdict before was whole on 3 of 3 draws. So that verdict was the luck of the draws, and the change only made
the row be judged again.

**Result.** G1 98.0 to 97.7 percent (295 to 294 of 301); facts stated on pinned rows 768 to 764 of 780.

**Route.** Subagents only ($0 API), one call each: 1 selector call, 9 Haiku and 3 Opus judge calls, 3 Haiku control
draws (not saved: they are not verdicts) and 1 Opus call for Kimball's read-back check (`kimball_lean.py check` has no pending route; its own functions
built the prompt and saved the verdicts).

```bash
S=$SCRATCH; OBO=$S/obo   # the nine pinned OBO files
uv run python scripts/alevel/emit_written.py && uv run python scripts/textbook/kimball_lean.py emit
uv run python scripts/ontology/collect_entities.py && uv run python scripts/ontology/import_isa.py $OBO
ROWS="3.1.2-8,3.2.1.1-1,3.8.2.1-7"
uv run python scripts/coverage/select_claims.py run --model haiku --pending $S/sel.json
uv run python scripts/coverage/judge.py run --model haiku --board AQA --out data/alevel/judge/verdicts.tsv --pending $S/j.json
for s in 3.1 3.2 3.8; do
  uv run python scripts/coverage/judge.py run --model opus --board AQA --section $s --rows "$ROWS" --draws 1 --out data/alevel/judge/written-$s-opus.tsv --pending $S/o$s.json
done
# model_calls split --size 1: one subagent per call; model_calls fill; rerun until 0 calls wait
uv run python scripts/coverage/g1.py
```

## G1.9i: an equation between quantities

**The gap.** The core stated NPP = GPP - R as four claims: NPP "determined by" GPP, "determined by" R, GPP increases
NPP, R decreases NPP. Those give the direction of each term and not that the terms add up, so a judge had to decide
whether signs amount to the equation. 3.5.3-5 moved between whole and in part on reruns for that reason.

**The form.** `Claim.equation q f`: quantity `q` equals formula `f`, where a `Formula` is a named quantity (`.of`), a
sum (`.add`) or a difference (`.sub`). One claim form and a small formula type, not a `difference` constructor:

| option | NPP = GPP - R | N = I - (F + R) | a quotient later |
|---|---|---|---|
| `difference q a b` | one claim | needs a local term for "F + R", or a second claim form | a third claim form |
| `equation q f` (chosen) | one claim | one claim, no new term | two more `Formula` constructors; `Claim` unchanged |

Every new `Claim` constructor rebuilds the whole library and breaks the five study files that list the claim forms
on purpose; a new `Formula` constructor touches `Formula.toString`, `Formula.terms` and `render_formula` only.
Quantities are `Entity .phenotype`, as the quality of `measure` is.

**Read-back.** "net primary production (NPP) equals gross primary production (GPP) minus energy lost to the
environment by plant respiration (R)"; "net production of a consumer (N) equals chemical energy a consumer takes in
as food (I) minus (chemical energy lost in faeces and urine (F) plus energy lost by a consumer's respiration (R))". The
right-hand side of a difference is bracketed when it is itself a sum or difference.

**What the equation implies.** `Formula.terms` gives each quantity with the sign it enters by, and
`Claim.equationEffects` reads out the signed effects: `+GPP`, `-R` on NPP, which are the claims `aqa-3.5.3-5.f` and
`.g` state one by one (`BioLean/Tests/Equation.lean`). So the sign claims are consequences of the equation, and it is a
read-out, not yet a `Derivation` rule (G1.9i-b). A quantity that enters twice gives no effect (A - A).

**Beside C12 (a reason link between two claims).** They do not share a form. C12 relates two claims ("C1 because
C2"); an equation relates quantities, and its arguments are entities. What they share is the pattern this row showed:
several weak claims standing in for one stronger statement that the judge then has to infer. The equation removes
that for arithmetic; C12 would remove it for "structure suits function". Neither needs the other first.

**Result.** 2 claims (`aqa-3.5.3-5.j`, `aqa-3.5.3-7.m`), 4,929 written statements. The selector was asked about 5
rows of 3.5.3 (the rows the new claims became candidates for) and added the equation to 3.5.3-5 and 3.5.3-7 only.
Haiku: both rows whole on 3 of 3 draws, each reason naming the equation claim. Opus second judge: both whole. G1
unchanged at 294 of 301 (97.7 percent): both rows were whole on the last run, so this buys steadiness, not a row.
3.3.1-1 (ratio of surface area to volume) still needs a quotient (G1.9i-a).

**Route.** Subagents only ($0 API): 5 Haiku selector calls, 6 Haiku judge calls (3 draws, one subagent per draw), 2
Opus second-judge calls.

```bash
uv run python scripts/alevel/emit_written.py
uv run python scripts/coverage/select_claims.py run --model haiku --pending $S/sel.json
uv run python scripts/coverage/judge.py run --model haiku --out data/alevel/judge/verdicts.tsv --pending $S/j.json
uv run python scripts/coverage/judge.py run --model opus --board AQA --section 3.5 --draws 1 --out data/alevel/judge/written-3.5-opus.tsv --pending $S/jo.json
# model_calls split; one subagent per batch; model_calls fill; rerun until 0 calls wait
uv run python scripts/coverage/g1.py
```

## G1.9i-a: products, quotients and numbers in `Formula`

**The form.** `Formula` gains `.num` (a rational), `.mul` and `.div`; `Claim` is unchanged, as G1.9i planned. Printing
and read-back use the usual precedence: an operand is bracketed when it binds more loosely than its operator, and the
right-hand side of a difference or quotient also when it binds equally ("A divided by (B times C)").

**Signs.** `Formula.terms` gives a divisor the sign `-` and a number no term. Through a sum or difference a term's sign
always holds; through a product or quotient only when every factor is positive (`(A - B) / C` falls as `C` rises only
when `A > B`). `Formula.signed` checks that, taking named quantities as positive (lengths, areas, volumes, energies),
and `Claim.equationEffects` now reads out no effects unless it holds. On the ratio, `SA / V` gives `+SA`, `-V`: the
claims `aqa-3.3.1-1.a` and `.b` state.

**Claims.** Five for 3.3.1-1: the ratio is surface area divided by volume (F1); a cube of side L has surface area
6 × L × L, volume L × L × L and ratio 6 / L (F3), on four local cube quantities; and a cell is almost always smaller
than a large organism. The first rejudge (without the last claim) had all 3 Haiku draws stating F1 to F3 and finding
F4 missing: claim 3 "compares every cell with large organisms without saying cells are small". The size claim was
added for that.

**Result.** Haiku draws: in part, whole, in part (the in-part draws still miss F4); split on whole, so the Opus
tie-break settles the row: whole, all four facts. Opus second judge: whole. G1 294 to 295 of 301 (97.7 to 98.0
percent); facts stated on pinned rows 763 to 765 of 780. The row is whole on the tie-break only (G1.9i-c).

**Route.** Subagents only ($0 API): 2 + 1 Haiku selector calls, 6 Haiku judge draws, 2 Opus calls (each tie-break
reuses the second judge's cached answer to the same prompt). `judge.py` needs `data/alevel/source/spec_verbatim.tsv`,
which is git-ignored: a fresh worktree must download the two PDFs and run `scripts/alevel/extract_spec.py` first
(`data/alevel/README.md`).

## G1.9l: a hypothesis once held and since replaced (`Revision`)

**The gap.** Two rows of 3.1 are about the history of ideas: 3.1.4.2-6 (ideas about how enzymes work were revised:
lock and key to induced fit) had no claim, and 3.1.5.1-6 (why DNA was once doubted) missed the fact that says so. A
claim states biology as it is now; nothing could say "scientists once held H, and H′ replaced it".

**The form.** `Revision` (`BioLean/Revision.lean`) is a `Statement` of the current view plus two fields: `old`, the
claim once held, and `oldEvidence`. It is beside the core, as `Rivalry` is, and not a `Claim` constructor: a fact
about what people believed is not biology, and no derivation rule should chain through a view that is no longer held.
Nothing new carries the evidence. What told against the old view is refuting `Evidence` on it, what supports the new
one is supporting `Evidence` on it, each with its year; `Revision.rivalry` makes the two rivals and
`Revision.settledBy year` is true when, by that year, the current view is established and the old one refuted. On the
chemiosmotic record (`Tests/Revision.lean`) it is false in 1965 and true in 1974. That the old view was once *held* is
the curator's statement: a hypothesis can be held on no evidence, as Slater's was.

**Weighed beside C12 (a reason link).** Not needed here. "DNA was thought too simple to carry genetic information"
reads like "C1 because C2", but the old view is itself a general claim: no polymer built from only four kinds of
monomer carries genetic information. With "DNA is such a polymer" (true, stated plainly) the reason is said without
a link between claims.

**Written.** `data/alevel/written/*.tsv` takes an optional `old` column; a claim with it is emitted as a `Revision`.
The old view is never a statement of its own, so the selector cannot pick it as something we assert. The read-back is
"scientists once held that OLD; that idea has since been replaced by this one: NOW". Five revisions and one plain
claim, on one new local term:

| row | once held | now |
|---|---|---|
| 3.1.4.2-6 | the active site fits the substrate exactly before binding | it does not |
| 3.1.4.2-6 | substrate binding has no effect on the shape of the active site | binding changes it |
| 3.1.5.1-6 | protein carries genetic information | DNA carries it |
| 3.1.5.1-6 | DNA does not carry genetic information | DNA carries it |
| 3.1.5.1-6 | no polymer of only four kinds of monomer carries genetic information | some do |

**Result.** 3.1.4.2-6: whole on 3 of 3 Haiku draws and for the Opus second judge (it had no claim before). 3.1.5.1-6:
still in part. F4 (the old doubt) is now stated on 3 of 3 Haiku draws and for Opus; the first rejudge, before the
"too simple" revision, had all 3 draws finding F4 missing for that reason. F3 ("chromosomes contain both, so either
could have been the genetic material") is now missed by 2 of 3 Haiku draws and by Opus, where all 3 Haiku draws
counted it before: no claim says the two were candidates (G1.9l-a). G1 295 to 296 of 301 (98.0 to 98.3 percent); no
row is without a claim; facts stated on pinned rows stay 765 of 780 (F4 gained, F3 lost).

**Route.** The `claude` CLI, under $0.20 in all: 8 + 4 Haiku selector calls (only 3.1.5.1-6 changed its choice), 9 Haiku
judge draws, 2 Opus calls (the tie-break on 3.1.5.1-6 reuses the second judge's cached answer).

```bash
uv run python scripts/alevel/emit_written.py
uv run python scripts/coverage/select_claims.py run --model haiku
uv run python scripts/coverage/judge.py run --model haiku --out data/alevel/judge/verdicts.tsv
uv run python scripts/coverage/judge.py run --model opus --board AQA --section 3.1 --rows "3.1.4.2-6,3.1.5.1-6" --draws 1 --out data/alevel/judge/written-3.1-opus.tsv
uv run python scripts/coverage/g1.py
```

## G1.9l-a: rival hypotheses (`Rivalry`) for "either could have been the genetic material"

**Answer: G1 98.3 to 98.7 percent (296 to 297 of 301).** 3.1.5.1-6 (why DNA was once doubted) is whole on 3 of 3
Haiku draws (1 of 3 before), so it needs no tie-break. Facts stated on pinned rows 765 to 766 of 780. No other row's
verdict changed: the selector changed only candidate lists, not the chosen claims, of 6 other rows.

**The form.** F3 says chromosomes contain both DNA and protein, so either could have been the genetic material. A
`Rivalry` (`BioLean/Rivalry.lean`, M2) says exactly that: these claims answer one question and at most one is true; all
may be false. It is not a modal claim ("could have been"): nothing in the core reasons about possibility, and a
rivalry is already what the chemiosmotic history uses for two candidate mechanisms. No core change.

**Written.** `data/alevel/written/*.tsv` takes an optional `rivals` column (claims, `;` between them). A claim with it is
emitted as a `Rivalry` of `claim` and its rivals, each an anonymous `Statement` on one line, so neither rival is a
statement of its own and the selector cannot pick one as asserted. The read-back is "rival hypotheses, of which at most
one is true: A; B". One claim: `aqa-3.1.5.1-6.j`, DNA against protein as carrier of genetic information. That DNA won
is stated elsewhere (the revisions f and g, and plain claims).

**Opus.** Still in part, but on a different fact: F3 and F4 are now stated; F2 ("far more possible sequences") is
called short, as `.less` says "fewer", not "far fewer". The previous Opus draw counted F2 on the same claims, so this is
partly draw noise (G1.9l-c).

**Caveat.** As biology, "at most one of DNA and protein carries genetic information" is the 1940s question, not a law:
prions pass on a protein conformation. The rivalry is read as rival hypotheses about the genetic material, which is what
the row asks.

**Route.** The `claude` CLI: 3 + 0 Haiku selector calls, 3 Haiku judge draws, 1 Opus call ($0.25 in all).
`data/alevel/source/` was missing in the worktree; the PDFs were fetched and `spec.tsv` did not change.

```bash
uv run python scripts/alevel/emit_written.py && scripts/dev/lake.sh build
uv run python scripts/coverage/select_claims.py run --model haiku        # twice, until 0 rows wait
uv run python scripts/coverage/judge.py run --model haiku --out data/alevel/judge/verdicts.tsv
uv run python scripts/coverage/judge.py run --model opus --board AQA --section 3.1 --draws 1 --out data/alevel/judge/written-3.1-opus.tsv
uv run python scripts/coverage/g1.py
```

## G1.9j-a: the rank chain of 3.4.5-3 on local taxa, not on ranks

**Decision: state the chain on local taxa.** "A genus is inside a family" up to "a kingdom is inside a domain" related
TAXRANK ranks by part of. That is a category error, as "species" was in G1.9j: a rank is a level of the hierarchy, not
a group of organisms, and one rank is not part of another. What sits inside a family is a genus, a taxon. The read-back
said only "genus part of family", so it hid the error. Each of the six claims now relates local taxa (`BLN:family`,
`BLN:order`, `BLN:class`, `BLN:phylum`, `BLN:kingdom`, `BLN:domain`, read back as "family (a taxon)" and so on), the
same form as G1.9j's species and genus.

**Why not keep rank order.** RO has no "rank below" relation, so rank order could only be stated by misusing part of,
and its read-back ("species part of genus") is the same words as the taxon claim, so it adds nothing a reader can see.
The order of the ranks follows from the nesting: each taxon of one rank sits inside a taxon of the next. G1.9j's extra
rank claim (`aqa-3.4.5-3.a2`, the species rank below the genus rank) is dropped, and the 8 TAXRANK entities with it;
nothing else used them. 4,942 claims on 2,848 terms (2,157 local).

**Judged.** 3.4.5-3 whole on 3 of 3 Haiku draws and on the Opus draw. G1 unchanged at 98.7 percent (297 of 301). The
selector kept its choice (the same 7 claim ids). The new read-back offered the chain to 3.4.5-2 as new candidates; one
Haiku selector call kept that row's choice, so no other verdict went stale.

**Route.** C13's subagent route: 3 Haiku judge subagents (one per draw), 1 Opus, 1 Haiku selector (3.4.5-2), then
`model_calls fill`.
`data/alevel/source/` was missing in the worktree; the PDFs were fetched and `spec.tsv` did not change.

```bash
uv run python scripts/alevel/emit_written.py && scripts/dev/lake.sh build
uv run python scripts/coverage/select_claims.py run --model haiku --rows 3.4.5-3
uv run python scripts/coverage/judge.py run --model haiku --rows 3.4.5-3 --out data/alevel/judge/verdicts.tsv --pending P/jh.json
uv run python scripts/coverage/judge.py run --model opus --board AQA --rows 3.4.5-3 --draws 1 --out data/alevel/judge/written-3.4-opus.tsv --pending P/jo.json
# one subagent per call, then `uv run python -m biolean.model_calls fill --model haiku|opus PENDING ANSWERS` and the two runs again
uv run python scripts/coverage/g1.py
```

## G1.9i-c: 3.3.1-1 whole without the tie-break (F4 said plainly)

**Answer: 3.3.1-1 whole on 3 of 3 Haiku draws** (1 of 3 before, whole only on the Opus tie-break). G1 unchanged at
98.7 percent (297 of 301); facts stated on pinned rows stay 766 of 780.

**The gap.** F4: small organisms and small cells have a large surface area to volume ratio, large organisms a small
one. The claims compared cells and small organisms with large ones (`.less`) and said a cell is smaller than a large
organism; no claim gave a small cell a large ratio.

**Claims.** Three, in the form 3.3.2-1.a already uses ("single-celled organism has characteristic large ratio"), RO
has characteristic, on one new local quality, `BLN:low_sa_v` "small ratio of surface area to volume", and one new local
cell type, `BLN:small_cell` "small cell":

| id | read-back |
|---|---|
| `aqa-3.3.1-1.w` | in most cases: very small or single-celled organism has characteristic large ratio of surface area to volume |
| `aqa-3.3.1-1.x` | small cell has characteristic large ratio of surface area to volume |
| `aqa-3.3.1-1.y` | in most cases: large multicellular organism has characteristic small ratio of surface area to volume |

**Small cells, not cells.** A first round had `x` as "in most cases: cell has characteristic large ratio". All 3 Haiku
draws were in part, each saying the claims name cells in general, not small cells (two also named the hedges): 0 of 3
whole. On small cells, all 3 draws stated F4. A second round left `w` and `y` unhedged too (3 of 3 whole), but review
showed both false as universals: a giant single cell such as *Valonia* (for example a 4 cm sphere, SA:V near 150 per metre)
and a long flat tapeworm (as a thin slab 1 mm thick, near 2,000 per metre) are exceptions next to a compact 1 cm beetle
(as a cube, near 600 per metre). With "in most cases" back on `w` and `y`, the third round is still 3 of 3 whole. `x` needs no
hedge: a cell 10 micrometres across has a ratio near 600,000 per metre as a sphere, and a flatter shape only raises it.

**Other rows.** The new claims became candidates for 4 other rows (a fifth, 3.1.4.1-5, was offered an old claim the
retriever's ranking moved up); the selector kept 4 choices and added `y` to 3.3.1-3
(surface area and heat loss). Its Haiku draws went from 3 of 3 whole to 2 of 3 (the in-part draw misses F3, endotherms
in general rather than mammals and birds, which is not about `y`), so the Opus tie-break settles it: whole. Opus second
judge: both rows whole.

**Not done.** Surface area (PATO:0001323) still reads back as "area"; no draw objected.

**Route.** Subagents only ($0 API): 1 + 5 Haiku selector calls, 9 Haiku judge draws on 3.3.1-1 (three rounds), 9 on
3.3.1-3, 3 Opus tie-breaks or second-judge calls.

```bash
uv run python scripts/alevel/emit_written.py && scripts/dev/lake.sh build
uv run python scripts/coverage/select_claims.py run --model haiku --pending P/sel.json
uv run python scripts/coverage/judge.py run --model haiku --out data/alevel/judge/verdicts.tsv --pending P/jh.json
uv run python scripts/coverage/judge.py run --model opus --board AQA --rows 3.3.1-1,3.3.1-3 --draws 1 --out data/alevel/judge/written-3.3-opus.tsv --pending P/jo.json
# model_calls split; one subagent per batch; model_calls fill; rerun until 0 calls wait
uv run python scripts/coverage/g1.py
```

## G1.9i-f: the Valonia hedges (3.3.1-1 q, 3.3.2-1 a, b)

**Answer: no row lost.** G1 unchanged at 98.7 percent (297 of 301). Both rows are whole, now by the Opus tie-break:
3.3.1-1 on 1 of 3 Haiku draws (3 of 3 before), 3.3.2-1 on 1 of 3 (3 of 3 before).

**The claims.** Three were false as universals. A giant single cell such as *Valonia* (as a 4 cm sphere, about 150
per metre) has a lower surface area to volume ratio than a flat tapeworm (as a 1 mm slab, about 2,000 per metre).

| id | before | after |
|---|---|---|
| `aqa-3.3.1-1.q` | most large multicellular organism is lower than every cell in ratio | most large multicellular organism is lower than every small cell in ratio |
| `aqa-3.3.2-1.a` | single-celled organism has characteristic large ratio | in most cases: single-celled organism has characteristic large ratio |
| `aqa-3.3.2-1.b` | single-celled organism has characteristic short diffusion distance | in most cases: single-celled organism has characteristic short diffusion distance |

`q` keeps its hedge on small cells. A first round dropped it, but review (Sol S1) found a large organism above a small
cell: a mycelium of 2 micrometre hyphae, as cylinders, is near 2,000,000 per metre, against near 600,000 for a sphere 10
micrometres across. `aqa-3.3.1-1.x` (a small cell has a large ratio) needs no hedge. The hedge on `b` stands on giant
single cells in general; *Valonia* itself is not the example there, since its cytoplasm is a thin layer around a large
vacuole (Sol S2).

**Selector.** The changed claims are candidates for 5 rows (6 in the first round); every row kept its choice (one row,
3.1.1-2, was asked because `q` entered its candidates, and kept its choice).

**Draws.** 3.3.2-1 from the first round (its claims' read-back did not change after it); 3.3.1-1 from the second, with
`q` hedged again.

| row | draw 1 | draw 2 | draw 3 | Opus |
|---|---|---|---|---|
| 3.3.1-1 | whole, "though hedged" | in part: F4 only for very small or single-celled and large multicellular organisms, not organisms in general | in part: F4 hedged, small cells in one claim only | whole |
| 3.3.2-1 | in part: F1 only "in most cases" | whole | in part: F3 (ventilation helping diffusion) missing; F1 accepted with its hedges | whole |

With `q` unhedged (first round) 3.3.1-1 was whole on 2 of 3 draws, the in-part draw naming the hedges on `w` and `y`,
which passed 3 of 3 in G1.9i-c. The hedges are the cost of true claims; Haiku reads "in most cases" as weaker than
the row's plain wording. The Opus second judge (`written-3.3-opus.tsv`) sent the same prompt as the tie-break and took
its cached answer.

**Not done.** `aqa-3.3.1-2.b` (most large multicellular organism is lower than every very small or single-celled
organism) has the same shape: its second "every" takes in Valonia. Most large animals (a human is near 30 per metre)
are still lower than Valonia, so it is not plainly false, but a tree with its leaves may not be.

**Route.** Subagents only ($0 API): 1 Haiku selector call, 9 Haiku judge draws (two rounds), 3 Opus tie-break calls.

```bash
uv run python scripts/alevel/emit_written.py && scripts/dev/lake.sh build
uv run python scripts/coverage/select_claims.py run --model haiku --pending P/sel.json
uv run python scripts/coverage/judge.py run --model haiku --out data/alevel/judge/verdicts.tsv --pending P/jh.json
uv run python scripts/coverage/judge.py run --model opus --board AQA --rows 3.3.1-1,3.3.2-1 --draws 1 --out data/alevel/judge/written-3.3-opus.tsv --pending P/jo.json
# model_calls split; one subagent per batch; model_calls fill; rerun until 0 calls wait
uv run python scripts/coverage/g1.py
```

## G1.9i-h: prokaryotes are not all smaller than eukaryotes (3.2.1.2-1 a)

**Answer: no row lost.** G1 unchanged at 98.7 percent (297 of 301). 3.2.1.2-1 is whole on 3 of 3 Haiku draws, as
before, and for the Opus second judge (`written-3.2-opus.tsv`), which notes only that "far" in "far smaller" is not
stated.

**The claim.** `aqa-3.2.1.2-1.a` was false as a universal at both ends. Giant bacteria such as *Thiomargarita* (about 0.75 mm
in *T. namibiensis*, up to about 2 cm in *T. magnifica*) and *Epulopiscium* are larger than many eukaryotic cells,
and the eukaryote *Ostreococcus* (about 1 micrometre) is smaller than many bacteria (*Escherichia coli* is about 1
by 2 micrometres). One `.quant .most` weakens
only the first "every", leaving "most prokaryotic cell is lower than every eukaryotic cell", still false by
*Ostreococcus*; so both are weakened, with a second `.quant .most` inside the first.

| id | before | after |
|---|---|---|
| `aqa-3.2.1.2-1.a` | every prokaryotic cell is lower than every eukaryotic cell in size | most prokaryotic cell is lower than most eukaryotic cell in size |

**Selector.** The changed claim is a candidate for 2 rows (3.2.1.2-1, 3.2.2-2); every row kept its choice. The
candidate lists of 3 rows (3.2.2-2, 3.4.2-5, 3.8.2.2-5) changed order, which the selector's input hash does not see.

**Not done.** `aqa-3.4.1-1.c` and `aqa-3.4.1-3.g`, `.h` (most prokaryotic, mitochondrial or chloroplast DNA is shorter
than every eukaryotic nuclear DNA) have the same second "every": yeast chromosome I is about 230 kb, ciliate
macronuclear chromosomes a few kb, while most bacterial chromosomes are megabases and some plant mitochondrial genomes
over 10 Mb. The textbook claims `cell-structure-and-function-m45429-44` to `-46` and `-61` (fixed size ranges, and the
same unhedged comparison) are chosen for no row.

**Route.** Subagents only ($0 API): 3 Haiku judge draws, 1 Opus second-judge call. The selector needed
`data/alevel/source/spec_verbatim.tsv`, which no checkout had; it was rebuilt from the boards' PDFs as
`data/alevel/README.md` says (`spec.tsv` came out unchanged).

```bash
uv run python scripts/alevel/emit_written.py && scripts/dev/lake.sh build
uv run python scripts/coverage/select_claims.py run --model haiku --pending P/sel.json
uv run python scripts/coverage/judge.py run --model haiku --out data/alevel/judge/verdicts.tsv --pending P/jh.json
uv run python scripts/coverage/judge.py run --model opus --board AQA --rows 3.2.1.2-1 --draws 1 --out data/alevel/judge/written-3.2-opus.tsv --pending P/jo.json
# model_calls split; one subagent per batch; model_calls fill; rerun until 0 calls wait
uv run python scripts/coverage/g1.py
```

## G1.9i-j: the second "every" in A-level comparisons beyond size

**Answer: one row lost, not to the change.** G1 98.7 to 98.3 percent (297 to 296 of 301). 14 claims now carry a
second `.quant .most`; every touched row is whole on 3 of 3 Haiku draws except 3.6.2.2-3, whose draws split (whole,
whole, in part) and whose Opus tie-break says in part on F6: the row's fact says one impulse at a neuromuscular junction
*always* gives a muscle action potential, and the claims say it *usually* needs no summation (`aqa-3.6.2.2-3.f24`, true:
transmission fails in fatigue and myasthenia). That claim was not touched; 3.6.2.2-3 was 3 of 3 before only because no
draw raised it. The in-part draw also left out F7 (more receptors and acetylcholinesterase at the junction), which
`.f28`'s second hedge may have weakened; Opus counts F7 stated. Not tuned back: the hedge is true. 3.6.1.1-5 and
3.6.2.2-1, which split before, are now whole on 3 of 3 draws, so 27 rows split on whole (28 before).

**The claims.** `.quant .most (.less a b q)` reads "most a is lower than every b". Each of the 20 such claims outside
G1.9i-g was checked at the second end, by hand and by three independent Opus judges (a biologist, an examiner and an
adversary, blind to the first reading); the call below follows the majority and a concrete counterexample.

| id | second "every" | counterexample |
|---|---|---|
| `aqa-3.3.4.1-3.h`, `.j` | fails: nested | haemoglobin affinity tracks body size and taxon as much as oxygen or activity: highland deer mice have P50 about 33 mmHg, above horse (24) and most fish; a cat (inactive) about 36 |
| `aqa-3.4.1-1.c` | fails: nested | yeast chromosome I about 230 kb, *Oxytricha* nanochromosomes about 3 kb, against 2 to 6 Mb bacterial chromosomes |
| `aqa-3.4.1-3.g`, `.h` | fail: nested | ciliate nanochromosomes (about 3 kb) are shorter than animal mitochondrial DNA (16 kb) and chloroplast DNA (120 to 160 kb) |
| `aqa-3.4.4-8.k33`, `.k34` | fail: nested | an average-weight newborn with anencephaly or bilateral renal agenesis, against most very light (85 to 90 percent survive) and very heavy newborns |
| `aqa-3.6.1.1-5.f28` | fails: nested | an express saccade or a sprint start (80 to 120 ms) beats the pupil reflex (about 200 ms) and slow-pain withdrawal |
| `aqa-3.6.2.2-3.f28` | fails: nested | endplate acetylcholinesterase deficiency (COLQ) leaves a junction with none |
| `aqa-3.6.3-6.f49` to `.f53` | fail: nested | fast oxidative (IIa) fibres overlap slow fibres in mitochondria, capillaries, fatigue resistance and colour; slow fibres of myoglobin-knockout mice and icefish have no myoglobin and are pale |
| `aqa-3.3.1-1.q` | holds: left | a small cell has a ratio of at least 3/r, far above any large organism's |
| `aqa-3.3.1-1.v` | holds: left | no large organism is smaller than most cells |
| `aqa-3.6.2.2-3.f27` | holds: left | even a myasthenic endplate keeps receptors in numbers far above an interneuronal synapse |
| `aqa-3.7.1-6.k40` | holds: left | within a population males show the trait at q, females at about q squared; a counterexample needs two populations, an artefact of the reading |
| `aqa-3.8.3-2.d`, `aqa-3.8.3-3.e` | holds: left | no bacterium's proteome is harder to read from its genome than most complex organisms' (no splicing on their scale) |

Two calls were not unanimous among the three judges: `.f52` (fatigue: two said holds, with low confidence; nested,
as fast fatigue-resistant units overlap slow ones) and `3.6.1.1-5.f28` (two of three fail). The `text` of 9 claims
now says "usually" (and the DNA exceptions) to match.

**G1.9i-g left alone.** `aqa-3.3.1-2.b`, `aqa-3.3.1-3.l` and `.m` have the same second "every" (a giant single cell
such as *Valonia*), but G1.9i-g also weighs comparing with small cells or saying "animal" (the `text` of `.l`, `.m`
does), a different fix; nesting would not settle that.

**Selector.** Every row kept its choice; 3.4.1-2 was selected again (its input changed; same claims), and 7 rows'
candidate lists changed order.

**Route.** Subagents only ($0 API): 1 Haiku selector call, 27 Haiku judge draws (9 rows: 3.3.4.1-3, 3.4.1-1, -2, -3,
3.4.4-8, 3.6.1.1-5, 3.6.2.2-1, -3, 3.6.3-6), 1 Opus tie-break, and the Opus second judge on the same 9 rows
(`written-3.3-opus.tsv`, `-3.4-`, `-3.6-`; 8 calls, as 3.6.2.2-3's prompt is the tie-break's, so its answer is the same
cached one, not a second opinion): all whole but 3.6.2.2-3. `spec_verbatim.tsv` rebuilt from the boards' PDFs
(`spec.tsv` unchanged).

```bash
uv run python scripts/alevel/emit_written.py && scripts/dev/lake.sh build
uv run python scripts/coverage/select_claims.py run --model haiku --pending P/sel.json
uv run python scripts/coverage/judge.py run --model haiku --out data/alevel/judge/verdicts.tsv --pending P/jh.json
# model_calls split; one subagent per batch; model_calls fill; rerun until 0 calls wait (the Opus tie-break comes in the same file)
uv run python scripts/coverage/judge.py run --model opus --board AQA --rows 3.4.1-1,3.4.1-2,3.4.1-3,3.4.4-8 --draws 1 \
    --out data/alevel/judge/written-3.4-opus.tsv --pending P/jo3.4.json   # and 3.3, 3.6 with their rows
uv run python scripts/coverage/g1.py
```

## G1.9i-g: the second "every" in size comparisons (3.3.1-2 b, 3.3.1-3 l, m)

**Answer: no row lost, two rows steadier.** G1 unchanged at 98.3 percent (296 of 301). 3.3.1-1, -2 and -3 are whole
on 3 of 3 Haiku draws and for the Opus second judge (`written-3.3-opus.tsv`). 3.3.1-1 (1 of 3 before) and 3.3.1-3 (2
of 3) no longer split, so they need no Opus tie-break: 25 rows split on whole (27 before).

**The claims.** `.quant .most (.less a b q)` reads "most a is lower than every b". Each of the three was false at the
second end: a giant single cell such as *Valonia* (about 150 per metre, as a 4 cm sphere) has a lower ratio than a
flat tapeworm (about 2,000), and a very small animal in dormancy (a tardigrade tun, a diapausing egg) barely respires,
so it makes and loses less heat per mass than most large animals. Each now carries a second `.quant .most`, as in
G1.9i-h and G1.9i-j. `.l` and `.m` also now say "animal", as their `text` and the row's F2 ("a small animal") and F3 ("a
small endotherm") do, by the context `taxon := @metazoa` on both ends (as G1.13v made "animal cell" a cell in
Metazoa); no new term. On organisms in general, the claims on heat loss and metabolic rate per mass rest on a count of
small organisms that bacteria dominate, many of them near-dormant in sediments, which nobody has checked.

| id | before | after |
|---|---|---|
| `aqa-3.3.1-2.b` | most large multicellular organism is lower than every very small or single-celled organism in ratio | most large multicellular organism is lower than most very small or single-celled organism in ratio |
| `aqa-3.3.1-3.l` | most large multicellular organism is lower than every very small or single-celled organism in heat loss per mass | most large multicellular organism (in Metazoa) is lower than most very small or single-celled organism (in Metazoa) in heat loss per mass |
| `aqa-3.3.1-3.m` | (the same, in metabolic rate per mass) | (the same, in metabolic rate per mass) |

Comparing with small cells (as `aqa-3.3.1-1.q` does) was not taken: 3.3.1-2 is about organisms, and `.q` already
states the cell comparison for 3.3.1-1.

**Truth check.** Three Opus judges, blind to this reading (a comparative physiologist, an examiner, an adversary),
called all three claims true as written; `.b` with high confidence, `.l` and `.m` medium. The strongest attack (the
adversary, on `.m`): resting mass-specific metabolic rates across life fall in a band of about 0.3 to 9 W/kg
(Makarieva et al. 2008, PNAS), so some cold, resting tiny invertebrates overlap large mammals; but large ectotherms sit
below the band and most large mammals at its low end, so the overlap is a minority of pairs. On `.b`, a mycelium of
fine hyphae beats a large protist such as *Amoeba proteus*, also a minority at both ends.

**Selector.** Every row kept its choice; 7 rows' candidate lists changed order.

**Route.** Subagents only ($0 API): 9 Haiku judge draws, 3 Opus second-judge calls, 3 Opus truth checks.
`spec_verbatim.tsv` rebuilt from the boards' PDFs (`spec.tsv` unchanged).

```bash
uv run python scripts/alevel/emit_written.py && scripts/dev/lake.sh build
uv run python scripts/coverage/select_claims.py run --model haiku --pending P/sel.json
uv run python scripts/coverage/judge.py run --model haiku --out data/alevel/judge/verdicts.tsv --pending P/jh.json
uv run python scripts/coverage/judge.py run --model opus --board AQA --rows 3.3.1-1,3.3.1-2,3.3.1-3 --draws 1 --out data/alevel/judge/written-3.3-opus.tsv --pending P/jo.json
# model_calls split; one subagent per batch; model_calls fill --model haiku|opus; rerun until 0 calls wait
uv run python scripts/coverage/g1.py
```
