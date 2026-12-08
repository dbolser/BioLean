# Program 11b: four rule changes for attacks

Written 2026-11-19. A program of work, not a core change. Nothing in the core changed, and
nothing in program 11 changed: its prototype, its nine case files and `data/stress/11/` are the
frozen baseline. Each of the nine reruns was written by one reader and re-checked, paper by
paper, by a second. This write-up recounts every mark from the files, not from their reports.
A final audit then recounted every mark with a separate script, added the test for fitting at the
end of section 3, and corrected one row of the table there (section 14).

Files: `BioLean/Proto/AttackRules.lean` (the prototype with the four switches),
`BioLean/Stress/Attack2/*.lean` (nine reruns), `data/stress/11b/`, `scripts/stress/attack2_*`.
All ten Lean files are roots of `BioLeanLib`, and the full `lake build` passes (section 13).

## Summary

- **What was done.** Program 11 named four causes for its wrong verdicts. This run tests one rule
  change for each, as a switch, with everything else frozen. All 169 cases were run again under
  the baseline, each switch alone, and all four on. Expected marks were written down first.
- **What happened. It did not help.** No switch, and no mix of switches, raises the count of
  right answers by more than 2 in 169. Several lower it.
- **All 169 cases** (`data/stress/11b/scores.tsv`), right, wrong, silent, cannot state. Baseline
  (program 11's attacks): 94, 29, 38, 8. Reply adds (S1): 94, 30, 37, 8. Re-identification
  refutes (S2): 95, 28, 38, 8. Notice near certain (S3): 95, 28, 38, 8. Net strength (S4): 93,
  30, 38, 8. All four on: 94, 33, 34, 8. All four on has the most wrong answers of any setting
  that was run.
- **The 21 rows where the end year changed today's mark.** The end year is right on 15. Attacks
  were right on 7. Now: S1 7, S2 8, S3 8, S4 7, all four on 9. The best setting picked row by row
  after the fact gives 10. So the gap of 15 against 7 is now 15 against 9.
- **The best mix is S2 with S3: 96, 27, 38, 8.** That is 2 more right and 2 fewer wrong than the
  baseline. It is a fitted answer: it was picked from sixteen mixes after seeing the marks, on
  the cases it was tuned on, and it comes from 9 gains and 7 losses.
- **All of the gain is on the cases the switches were built for.** The switches were chosen after
  program 11 failed on these same cases. 44 of the 169 cases are about the episodes that
  motivated a switch (Slater, GFAJ-1, STAP, the retraction rows, the amyloid trials). On those
  the best mix goes from 17 right to 22. On the other 125 it goes from 77 right to 74. No
  setting beats the baseline on the 125 (end of section 3).
- **Slater is still never refuted.** Not in any year, under any switch, in any of the three
  worlds. In 1978 with S2 he reads 0.371 for and 0.561 against: contested. Three reports and one
  review behind him have no verified attack in print, and they keep him above the line.
- **Why S2 does not settle it.** S2 is the only switch that fixes an end-year row with a real
  paper (STAP, and Boyer's 1962 result). But every verdict it changes, gain or loss, turns on
  the kind of one attack, and the kind is a reader's call that nothing checks. Read Palmer's
  1954 paper as a method attack and S2 does nothing at all in the H. pylori study.
- **Two new faults found.** With S4, two statements that attack each other can swing between two
  verdicts for ever (proved). With S1 and S4 together, a reply that weighs as much as its attack
  cancels it outright, so the last letter in an exchange wins.
- **What matters now.** Adopt S3 as a curation rule: it loses nothing. The case for it is the
  argument (a notice is a record, not a finding), not the marks: it gains one synthetic case and
  no real one. Reject S4. Leave S1 and S2 as switches in the prototype; neither earned a place.
  Keep attacks beside the core and move on to literature import. Dan has seven choices in
  section 12.

## Words used here

Program 11's words stand ([11-attack-and-reinstatement.md](11-attack-and-reinstatement.md)).
The new ones:

| word | meaning here |
|---|---|
| baseline | program 11's attack rules, unchanged. Proved equal to program 11 for every world, year and statement (`opinionAt_baseline`) |
| switch | one rule change that can be turned on alone: S1, S2, S3, S4 |
| setting | the baseline, one switch alone, or all four on. These six were run on every case |
| mix | any of the sixteen ways to turn the four switches on or off. Ten of them were not run |
| kind | what sort of attack it is: method, reidentify, nonreplication, retraction, contradiction, reply. A reader assigns it from the attacking paper |
| the 48 rows | the cases where program 11 also has an end-year mark |
| the 21 rows | the 48 rows minus the 27 where the end year left today's mark as it was |
| dropped, not refuted | an idea history says fell, with no paper in print that attacks it |
| PASS, FAIL, SILENT, INEXPRESSIBLE | right verdict; wrong verdict; no verdict where one is due; the case cannot be stated |

## 1. The question

Program 11 found that attacks get each paper's weight by year right and do not fix verdicts: 29
wrong before, 29 after. It named four causes. Do rule changes for those causes fix the verdicts?
The test set is the 21 rows where an end year changed the answer. All 169 are rerun to count the
right answers lost.

Fixed for this run, not switches (Dan, 2026-11-14): no decay, no end year, no "abandoned"
verdict. An idea dropped with no attack in print stays "unsupported". That is recorded in its
own column and never by changing a case's expected answer. No expected answer was changed.

## 2. The four switches in plain words

| switch | today (program 11) | the new rule | cause it answers |
|---|---|---|---|
| S1, a reply adds | a reply multiplies the attack's strength by (1 − the reply's strength) | a reply is ordinary evidence against the attacking statement. It is fused in as disbelief, so it adds like all other evidence | one review took 98.4 percent off ten trials |
| S2, re-identification refutes | an attack on a paper removes support and adds nothing against | a paper that re-identifies a result, or fails to replicate it, still weakens the old paper, and also counts once against the claim that paper supported. A method attack still only removes support | nothing is refuted by an undercut alone |
| S3, a notice is near certain | a retraction notice is weighed as program 11 entered it, so the retracted paper keeps about 1/5 | the notice is weighed as the `definitional` kind, so the paper keeps about 1/1000 | a retracted paper keeps a residue |
| S4, net strength | an attacker's strength is its belief | its belief minus its disbelief, never below 0 | an attacker disputed one to one still counts 7/17 |

Each attack on a paper gets one kind. Only S2 and S3 read it.

| kind | what the attacking paper says | under S2 |
|---|---|---|
| method | the method could not see it, or was weak | removes support only |
| reidentify | the result was really something else | removes support, and counts once against the claim |
| nonreplication | a direct repeat failed | the same |
| retraction | a notice, or a formal finding of misconduct | removes support only (S3 sets how much) |
| contradiction, reply | set by the aim, not by the reader | as in program 11 |

Six program 11 properties hold for every setting of the switches, proved in
`AttackRules.lean` under program 11's own conditions: no attack means today's core; nothing acts
before its paper exists; an attack on a supporting paper never raises belief; never above the
un-attacked value; a reply never lowers the target; the order of the attacks changes nothing.
No decay holds too (`Rules.forall_opinionAt`).

## 3. Totals by configuration

Right, wrong, silent, cannot state. Every number is a row of `data/stress/11b/scores.tsv`,
written by `scripts/stress/attack2_score.py` from the nine `grid.tsv`.

| configuration | all 169 | the 48 rows | the 21 rows | where the marks come from |
|---|---|---|---|---|
| today's core | 60, 29, 38, 42 | 16, 16, 11, 5 | 0, 11, 5, 5 | program 11 |
| end year | not run on 121 | 31, 5, 12, 0 | 15, 0, 6, 0 | program 11 |
| baseline (attacks) | 94, 29, 38, 8 | 20, 12, 16, 0 | 7, 6, 8, 0 | run |
| S1 | 94, 30, 37, 8 | 20, 12, 16, 0 | 7, 6, 8, 0 | run |
| S2 | 95, 28, 38, 8 | 23, 9, 16, 0 | 8, 7, 6, 0 | run |
| S3 | 95, 28, 38, 8 | 21, 11, 16, 0 | 8, 5, 8, 0 | run |
| S4 | 93, 30, 38, 8 | 19, 13, 16, 0 | 7, 6, 8, 0 | run |
| all four on | 94, 33, 34, 8 | 24, 9, 15, 0 | 9, 6, 6, 0 | run |
| **S2+S3 (the best mix)** | **96, 27, 38, 8** | 24, 8, 16, 0 | 9, 6, 6, 0 | filled in: theorems only |
| S1+S2+S3 | 95, 28, 38, 8 | 24, 8, 16, 0 | 9, 6, 6, 0 | filled in |
| S2+S3+S4 | 95, 28, 38, 8 | 23, 9, 16, 0 | 9, 6, 6, 0 | filled in |
| S1+S3 | 95, 29, 37, 8 | 21, 11, 16, 0 | 8, 5, 8, 0 | filled in |
| S1+S2 | 94, 29, 38, 8 | 23, 9, 16, 0 | 8, 7, 6, 0 | filled in |
| S2+S4 | 94, 29, 38, 8 | 22, 10, 16, 0 | 8, 7, 6, 0 | filled in |
| S3+S4 | 94, 29, 38, 8 | 20, 12, 16, 0 | 8, 5, 8, 0 | filled in |
| S1+S2+S4 | 93, 34, 34, 8 | 23, 10, 15, 0 | 8, 7, 6, 0 | filled in |
| S1+S3+S4 | 91, 34, 36, 8 | 21, 12, 15, 0 | 8, 5, 8, 0 | filled in |
| S1+S4 | 90, 35, 36, 8 | 20, 13, 15, 0 | 7, 6, 8, 0 | filled in |
| best run setting picked case by case | 107, 21, 33, 8 | 27, 7, 14, 0 | 10, 5, 6, 0 | fitted, not a rule |

The last row was corrected at audit. Where no setting is right, the best mark is "no verdict"
if any setting gives it, since a withdrawn wrong answer is better than a wrong one. The first
count took the wrong answer there (107, 26, 28, 8 and 27, 9, 12, 0; `scores.tsv` and the
`best_of_run_settings` column of `marks.tsv` still hold those, for five cases: C9-03, C9-13,
N13, N16, S15). The count of right answers, 107, is the same either way.

**How the ten mixes that were not run are filled in.** Three sources, counted per mix in
`scores.tsv`.

1. *A theorem.* In every study at least one switch has nothing to act on, and is proved to
   change no opinion there whatever the other switches. So a mix often reads as a setting that
   was run: every mix does in four studies, and S2+S3 does on all 169 cases. (In weights10a
   the theorem is that S2+S3 gives the verdicts of all four on, `s2_and_s3_are_enough`.)
2. *Evaluated after the run.* `scripts/stress/attack2_mixes.lean` evaluates the other mixes in
   five studies (336 cells, `data/stress/11b/mixes_evaluated.tsv`). 331 read word for word as a
   run setting does and take its mark. Five are marked by the case's own rule. These are not
   theorems and were not predicted.
3. *Assumed.* A case that no run setting moves is taken as not moved by the mix. 20 cells at
   most per mix. This can fail: junk DNA's JD-13 is right under all six run settings and silent
   under S1+S2.

**Which mix is best.** S2+S3, at 96, 27, 38, 8. No other mix reaches 96 as filled in. If every
assumed cell went the best possible way, S1+S2+S3 and S2+S3+S4 could tie it at 96, through one
case about the kind checker that no rule moves (JD-17).

**Is that a fitted answer? Yes.**

- It is the best of sixteen, picked after the marks were seen, and scored on the same cases.
- The gain is 2 in 169. It is the net of 9 gains and 7 losses.
- S2 changes sign by study. Right answers against the baseline: rivals03 +2, chemiosmosis09
  +1, weights10a +1, neurogenesis +1, H. pylori −2, junk DNA −2, the other three 0.
- Of the 9 gains, 2 are one episode asked twice (R08c, R08c-cycle), 1 is synthetic (S01), 1 is
  a credit to the kind checker and not to the rule (C9-16), and 3 rest on a title or an unread
  paper or a margin of 0.006 (R01, O02u, C9-12). Two stand up on re-check: C9-07 and N11, and
  N11 rests on the kind of one attack.
- Picking the best run setting study by study gives 101 right; case by case, 107. Both are the
  same kind of answer, taken further.

**Fitting: where the gains are** (added at audit). The four switches were not chosen blind.
Program 11 named four causes and, for each, the cases that showed it. Each switch answers one
cause, and is then scored on the same 169 cases, those cases included. So a gain on those cases
is what the switch was built to do, not a test of it. The test is the rest.

The cases about the episodes that motivated a switch, 44 in all:

| switch | the episodes program 11 named for its cause | cases |
|---|---|---|
| S2 | Slater and chemiosmosis: the 19 chemiosmosis09 cases; R08a, R08c, R08c-cycle, R08d; O03, M2. GFAJ-1: B02, R02a, R02b. STAP: R01 | 29 |
| S3 | the retraction rows: the 15 rows where a notice dates the end year (ten in weights10a; R11a, R11b; AM-01, AM-08, AM-10) and S01. Four are already counted under S2 | 16 |
| S1 | one review against ten amyloid trials: AM-20, and AM-04, which asks about the same trials and the same review; JD-19 | 3 |
| S4 | none: it was run because there was no evidence either way | 0 |

Right, wrong, silent, cannot state, on the 44 and on the other 125:

| setting | the 44 | the other 125 | gained on the 125 | lost on the 125 |
|---|---|---|---|---|
| baseline | 17, 14, 12, 1 | 77, 15, 26, 7 | | |
| S1 | 18, 14, 11, 1 | 76, 16, 26, 7 | none | G5 |
| S2 | 21, 12, 10, 1 | 74, 16, 28, 7 | O02u, N11 | H05, H13, JD-22, R05s, JD-04b |
| S3 | 18, 13, 12, 1 | 77, 15, 26, 7 | none | none |
| S4 | 16, 15, 12, 1 | 77, 15, 26, 7 | none | none (C9-09 is among the 44) |
| all four on | 23, 12, 8, 1 | 71, 21, 26, 7 | O02u, N11, G10, JD-03 | H05, H13, R05s, G11, N06, N10, AM-16, S13, S16, JD-20 |
| S2+S3, the best mix | 22, 11, 10, 1 | 74, 16, 28, 7 | O02u, N11 | H05, H13, JD-22, R05s, JD-04b |

- **On the 125 cases that motivated no switch, no setting beats the baseline.** S3 and S4 change
  nothing there. S1 loses 1. S2 and the best mix lose 3 net (2 gained, 5 lost). All four on
  loses 6 net and adds 6 wrong answers.
- **The best mix's whole gain is on the 44**: plus 5 there, minus 3 on the rest, which is the
  plus 2. Seven of its nine gains are on the 44, and five of those seven turn on the same few
  re-identifications of Slater's reports, chiefly the 1964 phosphohistidine papers (R08c,
  R08c-cycle, C9-07, C9-12, C9-16).
- **Even on the named cases the record is poor.** S1: AM-20 is still wrong, JD-19 is still
  wrong; the one gain is AM-04. S2: Slater is still not refuted (C9-04, C9-18), GFAJ-1 still has
  no verdict (R02a, R02b); STAP is the one fix (R01). S3: the 15 real retraction rows read 8
  right before and 8 after; the one gain is the synthetic S01.
- **The split is this audit's reading**, made after the marks were seen, by episode. Read
  narrowly (only the cases program 11 named: AM-20, JD-19; C9-04, C9-18, R02a, R02b, R01; the 16
  retraction rows) there are 20 named cases and 149 others, and the picture is the same: the
  best mix is plus 2 on the 20 (R01, S01) and level on the 149 (7 gained, 7 lost).
- **The 125 are not a clean hold-out either.** They were on the table when the switches were
  chosen, and they share studies and papers with the 44. They are the nearest thing to a test
  that this run holds. A real test needs cases written before the rule is.

## 4. The 21 rows

The rows where the end year changed today's mark. S1 and S4 give the baseline's mark on every
one of them, so they share a column. From `data/stress/11b/marks.tsv`.

| study | case | what it asks | end year | baseline, S1, S4 | S2 | S3 | all on |
|---|---|---|---|---|---|---|---|
| rivals03 | R08a | chemiosmosis, the worked example; the report is illustrative | PASS | SILENT | SILENT | SILENT | SILENT |
| rivals03 | R08c | Boyer's 1962 result, re-identified in 1964 | PASS | SILENT | **PASS** | SILENT | **PASS** |
| rivals03 | R09 | spontaneous generation in 1877 | SILENT | SILENT | SILENT | SILENT | SILENT |
| rivals03 | R09-2013 | the same in 2013 | PASS | PASS | PASS | PASS | PASS |
| rivals03 | R11b | Lesné 2006, retracted in 2024 | PASS | PASS | PASS | PASS | PASS |
| rivals03 | S06 | synthetic: an early artefact | PASS | SILENT | SILENT | SILENT | SILENT |
| chemiosmosis09 | C9-04 | Slater refuted by 1978 | SILENT | FAIL | FAIL | FAIL | FAIL |
| chemiosmosis09 | C9-05 | the reassigned reports stop supporting Slater | PASS | PASS | PASS | PASS | PASS |
| chemiosmosis09 | C9-06 | the 1964 papers refute one candidate, not the hypothesis | PASS | PASS | **FAIL** | PASS | **FAIL** |
| chemiosmosis09 | C9-10 | Pinchot 1960 and 1962 | PASS | FAIL | FAIL | FAIL | FAIL |
| chemiosmosis09 | C9-11 | Griffiths and Chaplain 1962: nobody attacks it | PASS | FAIL | FAIL | FAIL | FAIL |
| chemiosmosis09 | C9-18 | what it takes to pass the exit at 1978 | SILENT | FAIL | FAIL | FAIL | FAIL |
| weights10a | R02b | GFAJ-1, asked in 2026 | SILENT | SILENT | SILENT | SILENT | SILENT |
| weights10a | R01 | STAP cells, asked in 2026 | PASS | SILENT | **PASS** | SILENT | **PASS** |
| weights10a | R03 | Hwang's papers, asked in 2007 | PASS | PASS | PASS | PASS | PASS |
| weights10a | O01 | 46 against 48 chromosomes in 1960 | SILENT | FAIL | FAIL | FAIL | FAIL |
| weights10a | O01u | the same, with the 1956 papers as the undercut | SILENT | SILENT | SILENT | SILENT | SILENT |
| weights10a | O03 | chemiosmosis as one claim in 1974 | PASS | SILENT | SILENT | SILENT | SILENT |
| weights10a | S01 | synthetic: 25 retracted papers and nothing else | PASS | FAIL | FAIL | **PASS** | **PASS** |
| amyloid | AM-08 | Lesné 2006 as an item, by year | PASS | PASS | PASS | PASS | PASS |
| amyloid | AM-10 | program 03's one-claim record in 2025 | PASS | PASS | PASS | PASS | PASS |
| | **right** | | **15** | **7** | **8** | **8** | **9** |

- **Three rows gained, one lost.** S2 gains R08c and R01 and loses C9-06. S3 gains S01.
- **Of the 8 end-year fixes attacks missed, 3 are recovered** with all on: R08c, R01, S01. One
  of the 7 they had is lost (C9-06).
- **The 5 still missing have no paper to attack with.** R08a and S06 (an illustrative and a
  synthetic item), C9-10 and C9-11 (reports nobody refuted in print), O03 (one report nobody
  answered keeps half its weight).
- **All three gains are on cases program 11 named for the cause the switch answers** (added at
  audit): the 1964 re-identification (R08c), STAP (R01), and the 25 retracted papers (S01,
  synthetic). Sixteen of the 21 rows are about an episode that motivated a switch. On the other
  five (R09, R09-2013, S06, O01, O01u) no setting moves anything.
- **9 is the generous count.** R08c's own expected answer says the 1964 paper "should add no
  disbelief of its own", and S2 passes it by adding that disbelief (section 12, choice 7). Held
  to that clause, all four on is right on 8, not 9. With a real paper, and with no clause
  broken, the only end-year row the switches recover is STAP.
- **The end year was run again on the same records** for these rows, in Lean, and every mark
  equals program 11's (`end_year_rows.tsv` in each study). One caveat stands from program 11:
  for the weights10a supersession rows it repeats program 10a's own computation.

## 5. A verdict per switch

Counts are from `data/stress/11b/moves.tsv`, one switch alone against the baseline.

| switch | verdict | gained | lost | wrong answer withdrawn | new wrong answer | on the 21 rows |
|---|---|---:|---:|---:|---:|---|
| S1, a reply adds | **unclear** | 1 | 1 | 1 | 1 | no change |
| S2, re-identification refutes | **unclear, leaning reject** | 8 | 7 | 4 | 0 | 2 gained, 1 lost |
| S3, a notice is near certain | **adopt, on thin evidence** | 1 (synthetic) | 0 | 0 | 0 | 1 gained |
| S4, net strength | **reject** | 0 | 1 | 0 | 0 | no change |

### S1, a reply adds: unclear

- **Cases.** Gained AM-04 (the amyloid hypothesis in 2020 reads contested, as expected). Lost
  G5 (the replies to Fisher give Mendel's paper back half its lost weight, where the case asks
  for most). Wrong answer withdrawn: S15. New wrong answer: N16 (leave one paper out and adult
  neurogenesis in humans reads established in 2026).
- **It had little to act on.** In rivals03, chemiosmosis09 and H. pylori no scored world holds a
  reply that matters; there S1 is the baseline, proved in the last two.
- **It does not do what decision 1 hoped.** One review took 98.4 percent off ten failed trials.
  With S1 it takes 60 percent (AM-20, still FAIL under every setting). A reply now divides the
  attack's count by one plus its own count, so it is still not additive
  (`reply_adds_divides`).
- **"A reply restores less, never more" is false.** Along a chain of three, S1 leaves the
  target higher than program 11 does: 0.755 against 0.741 (`Example.s1_three_links`).
- **Why not reject.** It is the simpler rule, it loses no property, and its one loss is a soft
  mark against a soft expected answer.
- **Its one gain is on the case it was built for** (added at audit). AM-04 asks about the same
  ten trials and the same review as AM-20. And it holds for the one year asked. Under S1 the
  amyloid hypothesis reads contested from 2013 to 2020 and then refuted in 2021, a year no case
  asks about (`cascade_timelines`); AM-01 expects contested up to today. The baseline has its
  own wrong years there: established in 2012 and 2013.

### S2, re-identification refutes: unclear, leaning reject

- **Gained (8).** R08c and R08c-cycle (one episode, asked twice), C9-07, C9-12, C9-16, R01,
  O02u, N11.
- **Lost (7).** C9-06, C9-17, H05, H13 and JD-22 become wrong. R05s and JD-04b become silent.
- **Wrong answers withdrawn (4).** C9-03, C9-13, N13, S15: a wrong verdict becomes no verdict.
- **It is the only switch that reaches a real end-year row.** STAP reads refuted at 0.812
  (R01). Boyer's 1962 result lets chemiosmosis read established in 1974 at 0.811 (R08c).
- **But each gain is thin.** R08c passes by 0.011, fails on the fuller record, and only gives
  back a refuting item that program 03's first record already had
  (`S2_gives_back_program_03_two_sided_record`). Its own expected answer says the 1964 paper
  "should add no disbelief of its own"; read strictly it is a FAIL. C9-12 passes by 0.006 and
  falls to any of three small changes. R01 rests on a paper title. O02u is carried by textbook
  sentences that inherit a kind judged for two unread 1956 papers. C9-16 is the checker's work.
- **Every changed verdict is one kind deep.** H. pylori: read Palmer's two attacks as method
  and S2 is program 11 exactly, in every world and year (`palmer_method_is_program11`). Junk
  DNA: read one comment as method and S2 is the baseline; read one critique as a
  re-identification and all on scores 11 right, not 10 (`flipped_marks`). Mendel: read Fisher
  1936 as a re-identification and 22 of 125 verdicts change, with the laws unsupported from 1936
  to 2000 (`kind_flips`). No checker can tell which reading is right.
- **It counts statements, not papers.** "Once" means once per attacking statement at its full
  strength. In O02u one "failed replication" weighs 14 papers, 12 of them textbook items
  (`chrom_48_what_refutes`).
- **It lands on the wrong claim** when the disputed paper is filed under a broader one: Green
  and Ewing dispute an extra 4 percent and S2 counts them against "5 to 15 percent" (JD-04b).
- **A null result has no good kind.** "Palmer used no silver stain" is a method attack on a
  null result. There, "the method could not see it" and "the result was something else" are
  the same sentence. One word on that one attack decides H05 and H08 (`answer_reidentify`).
- **No double count was found** in any S2 gain. A guard added at review stops it in the one
  world where a paper is entered both ways (C9-16).
- **But S2 is itself one paper used twice, on purpose** (added at audit). The paper takes the
  old report's support away and then counts against the claim. In R08c that is exactly Mitchell
  1964 entered a second time by hand as a refuting item (`S2_is_one_paper_entered_twice`). So
  "no double count" here means only: not a third time.
- **Outside the episodes it was built for, S2 loses** (added at audit; end of section 3). On the
  29 cases about Slater, GFAJ-1 and STAP it goes from 10 right to 14. On the other 140 it goes
  from 84 to 81: O02u and N11 gained; H05, H13, JD-22, R05s, JD-04b lost.
- **Which switch fixes STAP depends on where one paper is filed.** With Konno 2015 as an attack
  on the two papers (program 11's layout) S2 refutes STAP and S3 does not. With it as a refuting
  item of the claim (10a's layout) S3 refutes and S2 does nothing (`stap_other_layout`).
- **Harm that no mark shows.** Human SCNT reads contested in 2013, because the paper that showed
  Hwang's line was parthenogenetic now counts against the true claim (`scnt_contested_2013`).
  In neurogenesis the rival "none in human" rises from 0.200 to 0.453 in 2026 with no new paper
  for it (`rivalry_nums_2026`).

### S3, a notice is near certain: adopt, on thin evidence

- **Gained S01**, which is synthetic: 25 retracted papers and nothing else read 0.017, not
  0.802 established. Nothing is lost in any study.
- **That is all the marks give it** (added at audit). S01 and STAP are the cases program 11
  used to state this cause, and program 11 had already shown what the `definitional` kind does
  (`notice_kind_gfaj`). On the 15 real rows where a retraction notice dates the end year, S3
  alone changes no mark: 8 right before, 8 after, against the end year's 10. On the other 153
  cases it changes nothing, and in six studies it cannot. So the run confirms a choice of
  weight. It does not test a new rule.
- **The fix is pinned and is right for the right reason.** `grid_S3` and
  `residues_no_longer_establish` (weights10a): each retracted paper keeps 7/10000 and the claim
  reads 175/10168. The notice removes the paper; nothing is added against, so nothing can be
  counted twice.
- **The Lesné retraction, year by year.** 7/10 in 2021, 7/25 in 2022 and 2023, 7/10015 from 2024
  (AM-08). The end year leaves the paper whole until 2024. Program 03's record comes out at the
  end year's numbers to four decimals, with no date typed (AM-10). Both cases are right under
  the baseline too (7/65 from 2024): S3 moves the number, not the mark.
- **What was run is not quite the curation rule.** The prototype finds the notice by the
  attack's kind and re-weighs it for that one attack. Entering the notice as `definitional` in
  the record would also make the notice statement near certain wherever else it is used. That
  was not run. `definitional` means "true by definition", which a notice is not; a clean
  version is a new evidence kind, one line in the core's weight table.
- **It is not enough alone.** STAP stops at 0.799 against, just short of refuted (R01 under
  S3; in 10a's layout S3 alone does refute it, see S2 above). GFAJ-1 stops at 2/3 against
  (R02b). The c-kit claim, nine of ten papers retracted, is still contested (D01). The oligomer claim still reads established in 2024 and 2025, because four papers built
  on the retracted one are attacked by nobody (AM-07).
- **One condition.** The notice must be named when the attacking statement holds more than the
  notice. Otherwise a 2022 news report is weighed as a 2024 notice, and the paper falls two
  years early. The checker now refuses that (`Example.s3_names_the_notice`).
- It has nothing to act on in six of the nine studies (no retraction there), proved.

### S4, net strength: reject

- **Alone it loses C9-09 and gains nothing.** The lipoic acid attacker has one paper each way,
  so its strength is 0 and Griffiths 1976 keeps its full weight, where the case asks for some
  loss. In sirtuins, rediscovery and weights10a it changes no number alone: no attacker has
  anything counted against it until S1 puts it there.
- **With S1 it cancels attacks outright.** A reply as heavy as its attack leaves strength
  exactly 0. Six right answers go that way with all on: N06, N10, S13, S16, G11, JD-20. A
  seventh, AM-16, goes because a contested claim has net strength 0 and can no longer answer
  anything. The three it gains (G10, AM-01, JD-03) come from attacks dropping to exactly 0 in
  the same way, and are right for the wrong reason. S1+S4 with nothing else is the worst of
  the sixteen mixes as filled in: 90, 35, 36, 8.
- **It breaks cycles.** Two statements that contradict each other read established on every
  even round and contested on every odd round, for ever (`Example.s4_alternates`, proved for
  every round). On real data: H13 with all on (`H13_all_alternates`), and neurogenesis encoding
  B in 2018. In program 11 the rounds close in on one answer.

## 6. Right answers lost

A baseline PASS that is no longer a PASS, by setting (`moves.tsv`).

| setting | lost | cases |
|---|---:|---|
| S1 | 1 | G5 |
| S2 | 7 | C9-06, C9-17, H05, H13, JD-22 (now wrong); R05s, JD-04b (now silent) |
| S3 | 0 | |
| S4 | 1 | C9-09 |
| all four on | 13 | C9-06, C9-09, C9-17, H05, H13, N06, N10, S13, S16, JD-20 (now wrong); R05s, G11, AM-16 (now silent) |
| S2+S3, the best mix | 7 | the same seven as S2 |

- **C9-06** is lost by design. The case says the 1964 papers re-assign one candidate and are
  not evidence against a chemical intermediate as such. S2 counts them against the whole
  hypothesis. The rule and the expected answer disagree.
- **H05** is a judgement call. The verdict word does not change; belief in 1984 falls from
  0.762 to 0.706, the wrong direction in the year the organism was cultured.
- **R05s.** Resveratrol goes from contested to unsupported: belief 0.231, which is 0.019 under
  the line. The kind is right; the rule does it.
- **All four on also adds 4 wrong answers net** (29 to 33). It is worse than the baseline.
- **Every lost right answer is in the table** (checked at audit against the nine grids). One
  new wrong answer is not a lost right answer and so is not in it: N16 under S1, which had no
  verdict before.

## 7. What is still unsolved, and why

- **Slater.** Never refuted in any year, world or setting (`S_never_refuted_s2`; the widest
  world by `#guard`). 1978: baseline 0.507 for and 0.400 against; S2 0.371 and 0.561; all on
  0.391 and 0.543. All contested (C9-04). S2 does pull his belief under 1/2. It cannot go
  further: four of his seven reports have a verified attacker; the other three have none that
  is verified, and the 1962 review has none at all. Those four items alone read established
  (9/11). The one
  "Slater refuted" the first reader saw, in the widest world, went away when one doubtful kind
  was corrected at review.
- **Chemiosmosis in 1978.** Still no verdict: 0.774 with S2 (C9-03), which is a wrong
  "contested" withdrawn, not a right answer. It reads established in 1977 only, by 0.006.
- **Ideas with no paper against them.** Section 8. No rule about attacks can reach them.
- **Supersession.** 48 chromosomes still reads contested in 1960 under every setting (O01).
- **GFAJ-1 is still never refuted** (R02b: 0.749 against with all on).
- **"Contested" is still out of reach in sirtuins.** S2 adds the disbelief, but the same papers
  take the support away first, so belief falls under 1/4 (S04: 1/16 for, 5/8 against).
- **One review still decides a verdict.** Amyloid: 60 percent of ten trials under S1, 75.9
  percent with all on (AM-20). Leave that one review out and the hypothesis reads refuted.
- **Disputes over a definition.** The 8 cases that cannot be stated still cannot.
- **Where a paper is filed.** S12 fails under every setting because a reply that concedes the
  attack is entered as an answer to it. With it left out, every setting passes
  (`conceding_reply_out_2011`). That is program 11's cause 4. No switch here was aimed at it.

## 8. Dropped, not refuted

Ideas history says fell, with no attacking paper in print. From each study's `dropped.tsv`;
the flag is the last column of `marks.tsv`. Nine cases are flagged "yes" and nine "partly".
**No setting gets any of the nine "yes" cases right** (0 of 9 under every setting).

| case | the idea | what every setting gives | does "unsupported" read as honest? |
|---|---|---|---|
| R08a | Slater's intermediate in the worked example; its one report is illustrative | 1974: unsupported (1/7, 5/7); chemiosmosis also unsupported | for the dropped idea yes; for the winner no |
| R03a | Golgi's reticular theory in 1955 | unsupported (1/6, 2/3); the neuron doctrine also unsupported | the same |
| S06 | synthetic early artefact | unsupported for both | not applicable |
| C9-10 | Pinchot 1960 and 1962 | each keeps 1/2 inside Slater's hypothesis | alone yes; inside Slater no |
| C9-11 | Griffiths and Chaplain 1962 | keeps 1/2 in every year | the same |
| C9-19 | the 1962 review of those reports | keeps 3/5; nothing attacks a review when its reports fall | no: with the three un-attacked reports it reads established |
| C9-13 | Maloff 1978, a dissent against chemiosmosis the field passed over | counts against chemiosmosis in full, for ever | no: "unsupported" lands on the idea that won |
| O03 | the 1965 reports of an isolated intermediate (illustrative) | chemiosmosis unsupported at 15/19 in 1974 | honest about this record, not about history |
| M5 | McClintock's control theory | unsupported at (0, 0) in 1951 and in 2026 | only partly: the same word and number before and after it was dropped |

Partly (nine): Slater's hypothesis as a whole (C9-04), 48 chromosomes (O01, O01u), spiral
bacteria before Palmer (H01, H09, H10), the oligomer claim (AM-06, AM-07), "the Rous agent is
not a virus" (inside R6).

Two things to take from this. "Unsupported" is honest for the dropped idea standing alone. It
is not honest for the rival that won, which also reads unsupported, and it does not happen at
all when the dropped papers sit inside a larger claim: there they go on counting.

## 9. How good the predictions were

- **877 of 880 marks were predicted right** (`scores.tsv`, last row; 169 cases under five new
  settings, plus S1+S2+S3 in two studies).
- **That number flatters.** 824 of the 880 marks are the baseline's mark. The mark moved in 56
  cells, and 53 of those were predicted. A move was predicted in 55 cells, and 53 were right.
- **The three misses** are all in neurogenesis: N13 under S2 and under S1+S2+S3 (predicted
  PASS, got SILENT) and N16 under S1 (predicted SILENT, got FAIL).
- **They are not blind forecasts.** The rules are deterministic, and the reasoning column holds
  exact fractions: the predictions are the rules worked by hand. In neurogenesis they agree with
  the evaluator to two decimals even in the world with a cycle, which cannot be done by hand.
  File times put each `predicted.tsv` before the first Lean run of its study; that cannot be
  proved from the files. At audit the predicted mark in every grid row was compared with the
  nine `predicted.tsv`: all 880 agree, and none of those files is dated after 2026-11-14 11:10.
- **What they do show.** The evaluator does what the rule descriptions say. They do not show
  that anyone foresaw the result.

## 10. What each switch would cost in the core

Nothing is proposed for the core now. If attacks move in later (program 11, section 7), this is
what each switch adds to that cost.

| switch | new in the core | what is lost | status |
|---|---|---|---|
| S3 | nothing. `definitional` is already an evidence kind. It is a curation rule: enter a retraction notice as `definitional`, and name which item is the notice | nothing. Proved inert where there is no retraction (`Rules.s3_inert`) | adopt as curation |
| S1 | one line in the strength rule: fuse the reply in as disbelief (`Opinion.against`, `fuse`; no new operator) | nothing among the six properties. "A reply restores less, never more" is not a theorem | not adopted |
| S2 | a kind on every attack on a paper, curated; a checker that the kind fits the aim; a guard against counting one paper twice | by design, "an undercut adds no disbelief": disbelief can pass its un-attacked value. A cycle of re-identifications between strong papers may never close (`Example.s2_cycle_stays_open`) | not adopted |
| S4 | one line: read strength as belief minus disbelief | a cycle no longer closes in on one answer (`Example.s4_alternates`). A contested claim can no longer defend anything (AM-16) | rejected |

The prototype with all four switches is 2,929 lines, against 2,332 for program 11's. Most of the
difference is the proofs that the six properties hold for every setting.

## 11. Limits

- **The marks are judgement**, as in program 11. Soft marks that a reader could move: R08c under
  S2 (PASS on the verdicts, FAIL on its own clause), H05 under S2, G5 under S1, G11 with all on
  (SILENT or FAIL), N13 under S2 (SILENT or FAIL), C9-16 under S2 (credited to S2; the checker
  did it), S12 under S1 (59 percent kept against a line of half). None changes a verdict here.
- **The kinds are judgement, and they decide S2.** The second readers changed two kinds: the
  lipoic acid attack in chemiosmosis09 (nonreplication to method) and Monaghan and Corcos 1987
  in rediscovery (reidentify to method). Neither moved a mark. Several kinds rest on a title or
  on a later paper: Mitchell 1964, Konno 2015, the 1956 chromosome papers, Palmer 1954.
- **The cases are program 11's.** 169 rows are not 169 questions; the same episode is asked in
  several studies. Many were written to probe program 11, not these rules.
- **The frozen baseline was checked by file times and content, not by git.** Program 11's files
  have never been committed. Every one is dated 2026-11-14 05:26 or earlier; the first 11b file
  is dated 10:50. The script stops if a grid's baseline is not program 11's attack mark; all 169
  agree. `git diff --stat` on those paths prints nothing, and would print nothing if they had
  changed, because git does not track them. One check of content does exist for the Lean files:
  lake wrote a hash of each source into its build trace on 2026-11-14 between 05:00 and 05:07.
  At audit the hash of each of the ten frozen Lean files was computed again with lake's own
  function, and all ten equal the trace. The full build also replayed those ten modules and
  compiled none. `data/stress/11/` has file times only.
- **The switches were fitted to these cases.** They were chosen after program 11's failures on
  the same 169. The end of section 3 splits the gains accordingly: none survives outside the
  cases the switches were built for.
- **Ten of the sixteen mixes were not run as cases.** Section 3 says how each is filled in. The
  evaluated cells are `#eval` output, not theorems. Up to 20 cells per mix are assumed.
- **The end-year comparison is still not like for like** (program 11, section 4.10).
- **Cycles.** With S4 or S2 a world with a cycle may have no well-defined verdict. The
  prototype reports it (`Rules.flipsAt`); it does not fix it.
- **Speed.** Inside the full build the nine case files took from 2 min 40 s (rivals03) to 33
  min 40 s (neurogenesis). The largest needed about 20 GB of memory.

## 12. Open choices for Dan

Recommendation first: **adopt S3 as a curation rule, reject S4, leave S1 and S2 switched off,
and stop tuning attack rules.** The rows still missing have no paper to attack with. That is a
fact about the record, and the next gains are in literature import (milestone 8).

| # | choice | options | what the cases say |
|---|---|---|---|
| 1 | S3 | adopt as a curation rule (recommended); or drop retracted papers at import, as 10a advised | nothing lost; one synthetic case gained and no real one (the 15 real retraction rows: 8 right before and after); the Lesné numbers by year match the end year's |
| 2 | S4 | reject (recommended) | loses one alone, breaks cycles, and with S1 lets the last reply win |
| 3 | S2 | (a) drop it; (b) keep it switched off until a kind can be assigned by a written rule that two readers apply the same way; (c) one more test that counts per paper, not per statement | 8 gained, 7 lost, and every one turns on a single kind |
| 4 | S1 | (a) keep multiplying; (b) adopt "adds", as the simpler rule; (c) a rule that subtracts counts, which is the only one that stops one review outweighing ten trials | no evidence either way in the marks: 1 gained, 1 lost. (b) still removes 60 percent |
| 5 | The exit test "Slater refuted" | (a) keep it and accept it fails; (b) restate it as "Slater not established, chemiosmosis ahead"; (c) wait for a rule that can reach un-attacked reports | no rule here reaches three reports and a review nobody attacked. Provisional decision 5 (they stay "unsupported") holds only for an idea standing alone |
| 6 | A null result that is later explained | no kind fits "your method could not have seen it" when the old result was a null | one word on one attack decides two H. pylori cases |
| 7 | R08c's expected answer | it says the 1964 paper "should add no disbelief of its own"; S2 passes it by adding that disbelief | decide which stands. Not re-marked here |

Smaller, with a default if Dan says nothing:

- **Keep `AttackRules.lean` as the prototype** and treat `Attack.lean` as its baseline setting.
  They are proved equal.
- **Cycles.** Keep rivals as a `Rivalry` read once, as program 11 advised. With S4 or S2 the
  case for that is stronger.

## 13. Files and checks

- **Prototype.** `BioLean/Proto/AttackRules.lean`: 2,929 lines, 163 theorems, imports only
  `BioLean.Proto.Attack`.
- **Reruns.** `BioLean/Stress/Attack2/`: `Rivals03.lean` (62 theorems), `Chemiosmosis09.lean`
  (64, and 42 `#guard`s), `Weights10a.lean` (44), `Hpylori.lean` (83), `Rediscovery.lean` (57,
  2 `#guard`s), `Neurogenesis.lean` (67, 5 `#guard`s), `Amyloid.lean` (62), `Sirtuins.lean`
  (65), `Junkdna.lean` (77). 581 theorems. No `sorry`, no `axiom`, no `native_decide` in any of
  the ten files (checked by grep).
- **Build.** All ten are roots of `BioLeanLib` in `lakefile.toml`. A full `lake build` on
  2026-11-19 completed with exit 0: 3,224 jobs, 33 min 48 s. The nine case files were compiled
  from source; the prototype was already built and was replayed. Nothing needed fixing. The
  only two warnings are about `BioLean/Belief.lean` (a Mathlib module-system notice). A second
  `lake build` straight after: exit 0, 9 s, all from the cache. A third at audit (18:45): exit
  0, "Build completed successfully (3224 jobs)", 9 s, every module replayed and none compiled,
  the same two warnings.
- **Data.** `data/stress/11b/<study>/`: `attack_kinds.tsv` (every attack's kind, with the
  sentence behind it), `predicted.tsv` (marks written before the run), `grid.tsv` (every case
  under every setting), `end_year_rows.tsv`, `dropped.tsv`. Some studies add tables on what
  changes when a doubtful kind is read the other way.
- **Scores.** `scripts/stress/attack2_score.py` reads the nine `grid.tsv`, the nine
  `dropped.tsv` and program 11's `marks.tsv`, and writes `data/stress/11b/scores.tsv` (the
  counts), `marks.tsv` (one row per case) and `moves.tsv` (which cases moved, by switch). Run:
  `uv run python scripts/stress/attack2_score.py`.
- **Mixes.** `scripts/stress/attack2_mixes.lean` is a script, not a module and not a build
  root. `lake env lean scripts/stress/attack2_mixes.lean > /tmp/mixes.txt` takes about 75 s;
  `attack2_score.py --mixes /tmp/mixes.txt` then writes `mixes_evaluated.tsv`.
- **Not re-checked for this write-up.** No paper was re-read. The per-case numbers in sections 5
  to 8 are quoted from each `grid.tsv` and the theorem names from the Lean files and the second
  readers' notes. The marks, the totals and the mixes were recounted.

## 14. Audit, 2026-11-19

A last reader went through this write-up as a sceptic, looking for the overclaim. What was done,
what was found, what was changed.

**Recount.** Every mark was counted again from the nine `grid.tsv` and program 11's `marks.tsv`
with a separate script, not `attack2_score.py`.

- All 169 baselines equal program 11's attack mark. The totals for the six run settings, the 48
  rows, the 21 rows, the per-study counts, the moves, the lost right answers, the dropped rows
  and the prediction tally (877 of 880; 56 moved, 53 predicted) all agree with this write-up.
- The sixteen mixes agree too. The 336 evaluated cells were produced again by running
  `attack2_mixes.lean` and are identical. For the best mix in weights10a, where the theorem
  pins verdicts, the numbers were also compared: S2+S3 and all four on differ in one case
  (R05, no verdict under both), so the marks are the same.
- **One row was wrong**: "best run setting picked case by case". Corrected in section 3.
- Theorem counts (163 and 581), line counts and `#guard` counts are as stated. Every moved case
  has a theorem that pins the new reading, and every theorem named in this write-up exists.

**Fitting.** Added at the end of section 3, with a line each in the summary, section 4, section
5 and section 11. In short: the net gain of every setting is on the 44 cases about the episodes
the switches were built for. On the other 125 nothing beats the baseline.

**The one "adopt" (S3).** The fixed case is pinned (`grid_S3`, `residues_no_longer_establish`),
is right for the right reason, and cannot be a double count. But it is one synthetic case, and
it is one of the cases that motivated the switch. On the 15 real retraction rows S3 changes no
mark. The verdict now reads "adopt, on thin evidence". Nothing else was marked "adopt".

**Things this write-up left out, now added to section 5.** S2 is itself one paper used twice,
by design. Which switch fixes STAP depends on where one paper is filed. Two harms of S2 that no
mark shows. S1's one gain is on the case it was built for, and S1 reads the amyloid hypothesis
refuted in 2021.

**The frozen baseline.** Untouched, as far as can be checked. `git diff --stat` on
`data/stress/11`, `BioLean/Stress/Attack` and `BioLean/Proto/Attack.lean` prints nothing, but
that proves nothing: none of them is tracked. No file there is dated after 2026-11-14 05:26.
The ten Lean files match the hashes in their build traces of that morning (section 11).

**Build.** `lake build` once more: exit 0, 3,224 jobs, 9 s, all replayed (section 13).

**Four questions, answered plainly.**

- **Do the new rules close the gap to the end year?** No. On the 21 rows the end year is right
  on 15 and attacks on 7; with all four switches it is 9, or 8 if R08c is held to its own
  expected answer. The three rows recovered are the three the switches were aimed at, one of
  them synthetic, and one right answer is lost to get them. The five rows still missing have no
  paper to attack with; the end year has them only because someone typed a date.
- **Which switches to keep?** Keep S3, as a way to enter a retraction notice, knowing the marks
  barely support it. Reject S4: it loses a case alone and breaks cycles. Do not adopt S1 as
  built: it does not do what it was for (one review still takes 60 percent off ten trials) and
  adds a new wrong answer. Do not adopt S2: outside the cases it was built for it loses more
  than it gains, and every verdict it moves hangs on one reader's word for one attack. Both can
  stay in the prototype, switched off, as section 12 says.
- **What is still unsolved, and can a rule about attacks reach it?** Mostly no. Three of the
  reports behind Slater (Pinchot 1960 and 1962, Griffiths and Chaplain 1962), the 1962 review
  and the worked examples (R08a, S06, O03) have no verified paper against them, so no rule
  about how an attack counts can touch them. A rule that carried an attack on a report through
  to the review that cites it would reach the review, not the three reports. GFAJ-1 has three counts against where "refuted" takes four: that is the
  weights. Disputes over a definition need an aim that can pick out a term. Where a paper is
  filed is curation. Only "one review outweighs ten trials" is still a rule about attacks, and
  the rule that would fix it (subtract counts) was not run.
- **The next most useful step.** Stop tuning attack rules on these 169 cases; any further gain
  on them is fitting. Go to literature import (milestone 8), and decide at import the two things
  this run showed to matter more than any rule: where a paper is filed, and what kind an attack
  is. Before any new rule is tried, write its test cases first, on episodes not used here.
