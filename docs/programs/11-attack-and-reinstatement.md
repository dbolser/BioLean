# Program 11: attacks, not an end year

Written 2026-11-14. A program of work, not a core change. Nothing in the core changed (the core
is the modules directly in `BioLean/`). The prototype and its nine case studies sit outside it.
Every case study was written by one reader and then re-checked, paper by paper, by a second.
A third reader then audited this write-up (section 12): the marks were recounted, each claim was
checked against a theorem, and section 4.10 was added on whether the comparison with the end
year is fair. It is not like for like.

Files: `BioLean/Proto/Attack.lean` (the prototype), `BioLean/Stress/Attack/*.lean` (nine case
studies), `data/stress/11/`, `scripts/stress/attack_*.py`. All ten Lean files are roots of
`BioLeanLib`, and the full `lake build` passes (section 10).

## Summary

- **What was done.** Dan rejected the end year on `Evidence` as arbitrary (2026-11-14). His design
  instead: a paper stops counting because another statement attacks it, never because of a date.
  That design is built as a prototype and run on nine case studies: 169 cases, 537 record rows,
  188 attack rows. Each case has three marks: today's core, the end year (where programs 03, 09
  and 10a emulate one), and attacks.
- **What happened.** Attacks get the timing and the per-paper story right, with no date field.
  They do not get the verdicts right.
- **All 169 cases** (`data/stress/11/scores.tsv`): today's core is right on 60, wrong on 29,
  silent on 38, and cannot state 42. With attacks: right on 94, wrong on 29, silent on 38, cannot
  state 8. So 34 more are right, mostly cases that could not be stated before. The number wrong
  did not fall: 17 wrong answers went and 17 new ones came. On the 127 cases today's core can
  state, attacks are right on 69 (today 60) and wrong on 21 (today 29). The other 8 wrong answers
  are cases that could not be stated before.
- **Against the end year** (the 48 cases where both were run): the end year is right on 31,
  wrong on 5, silent on 12. Attacks are right on 20, wrong on 12, silent on 16. Attacks do better
  in 3 cases and worse in 19. In none of the 3 do attacks reach a right verdict that the end year
  missed: two are checks of one paper's weight, one turns a wrong verdict into no verdict.
- **That comparison is not like for like** (section 4.10). In 27 of the 48 the end year leaves
  today's mark as it is. On the 21 where it did change the mark, the end year is
  right on 15 and attacks on 7. Twelve end-year marks are copied from an earlier program and not
  re-run. An end year could be typed onto an item that is not a paper; an attack needed a paper.
  Where the end year's date is itself the year of a retraction notice (15 rows), the two are
  close: 10 right against 8.
- **Sources.** Of the 188 attack rows, 133 are marked verified. The other 55 are marked partly
  verified, second hand or unverified, or cite no paper at all (probes). Every row says which.
- **Why the verdicts fail.** Four causes, each seen in several studies. (1) An undercut removes
  support and adds no disbelief. So an overturned idea ends "unsupported" unless a rival or a
  contradiction supplies the disbelief. That happens in three cases (H16, R09-2013, N03b). It
  does not happen for Slater, who is still never refuted, nor for STAP or GFAJ-1. (2) Weights
  are below 1, so a retracted paper keeps a fifth of its weight, as the notices are entered
  here. (3) A reply multiplies while evidence adds: one review takes 98.4 percent off ten
  trials. (4) Where a paper is entered (item, attack or reply) is the curator's choice, and it
  decides the verdict.
- **What matters now.** Keep attacks as a prototype beside the core. Do not move them in yet. Dan
  has five choices to make first (section 9); four of them are the causes above.

## Words used here

| word | meaning here |
|---|---|
| opinion | belief b, disbelief d, uncertainty u, summing to 1 (`Belief.lean`) |
| verdict | established (b at least 4/5), refuted (d at least 4/5), contested (both at least 1/4, checked first), unsupported (anything else) |
| end year | the rejected idea: a year on an evidence item after which it stops counting. Programs 03, 09 and 10a each emulated one |
| attack | a `Statement` in its own right (claim, papers, opinion) plus an aim |
| aim | what an attack points at: one evidence item, a whole statement, or another attack |
| undercut | an attack on one evidence item: "that paper's result was an artefact, a misidentification, retracted, or used a poor method" |
| contradiction | an attack on a whole statement: "that claim is false" |
| reply | an attack on an attack: "that attack does not apply". It restores the first target |
| strength | how much an attack counts, 0 to 1: the belief in the attacking statement, lowered by any replies to it |
| un-attacked value | what a statement's own evidence gives with no attack in play. This is today's core |
| world | a list of statements, the attacks between them, and any rivalries (`World`) |
| round | one pass that recomputes every attack's strength from the pass before |
| cycle | attacks that feed each other in a loop, for example two statements that contradict each other |
| sourced | the attack cites a real paper, checked on Europe PMC, whose text was read for its direction |
| PASS, FAIL, SILENT, INEXPRESSIBLE | right verdict; wrong verdict; no verdict where one is due; the case cannot be stated |

## 1. The question

Evidence never stops counting (STATUS, learned 2 and 17). An overturned idea is never refuted,
because its old papers keep voting. Programs 03, 09 and 10a each proposed an end year on an
evidence item (X12 in `../formal-system.md`). Dan rejected that on 2026-11-14: a date is
arbitrary, and somebody has to type it in.

The question for this program: **can attacks with real sources do the end year's job?** And what
do they do that an end year cannot?

## 2. The design

### 2.1 In plain words

- A paper stops counting because of another statement, never because of a date.
- An attack is a statement like any other. It has a claim, papers and an opinion of its own.
- The target is weakened in proportion to how strongly the attack is believed. A weak attack
  weakens a little. An attack whose only paper is a conjecture (kind `hypothesis`, weight 0)
  changes nothing.
- An attack on an attack restores the first target, up to its un-attacked value and never above.
- Timing needs no new field. An attack counts only once its own papers are published, because
  `Statement.asOf` already drops unpublished items.
- No decay, no half-life, no "abandoned" verdict. An idea nobody attacks and nobody builds on
  stays exactly as it is. That is what allows rediscovery.

### 2.2 The operators

No new opinion operator is used: only `discount`, `against` and `fuse` from the core.

| what | rule | core operator |
|---|---|---|
| strength of an attack | belief of the attacking statement's effective opinion, times (1 − strength) of each reply aimed at it | `discount` |
| undercut | the item's opinion is multiplied by (1 − strength) of each attacker. Belief and disbelief both shrink; the loss becomes uncertainty. No disbelief is added | `discount` (`weaken`, `keep`) |
| contradiction | the opinion (0, strength, 1 − strength) is fused into the target, as `Rivalry` does with a rival. Every item keeps its weight | `against`, `fuse` |
| reply | the attacked attack's strength is multiplied by (1 − strength) of the reply | `discount` |
| effective opinion | fuse the published items, each undercut first; then fuse in each contradiction | `effOn` |

Types: `Aim` (item, statement, attack), `Attack` (id, statement, aim), `World` (statements,
attacks, rivalries). The evaluator is `World.opinionAt w year s`.

**Rounds.** Round 0 has every strength at 0. Each round recomputes every strength from the round
before. The default is one round more than the number of attacks. With no cycle that is exact
(`World.opinionAtN_of_layered`). With a cycle the answer depends on the number of rounds, so the
prototype gives a proved interval instead (`World.bracketAt`).

### 2.3 A small example (synthetic, pinned in the prototype)

A claim T has two papers of weight 7/10, from 1990 and 1995.

| year | what is in play | belief in T | pin |
|---|---|---|---|
| from 1995 | T's two papers | 14/17 = 0.824, established | `Example.T_alone` |
| 2000 | a paper says the 1990 result was an artefact (strength 7/10) | 616/853 = 0.722, unsupported | `Example.T_attacked` |
| 2005 | a meta-analysis says the artefact claim does not apply | 4396/5443 = 0.808, established | `Example.T_restored` |

The 1990 paper weighs 7/10, then 21/100 (7/10 times 3/10), then 651/1000 (`Example.T_items`).
It never goes above 7/10. The verdicts by year are pinned in `Example.T_timeline`.

## 3. What is proved

All in `BioLean/Proto/Attack.lean`: 161 theorems, no `sorry`, no axiom, closed by proof or by
`decide +kernel`. They hold for any weights and any world unless a condition is named.

| property | theorem | condition |
|---|---|---|
| no attacks: exactly today's core | `World.opinionAt_of_no_attacks`, `World.opinionAtN_of_not_aimed` | none |
| an attack does nothing before its papers are published | `World.strength_of_unpublished`, `World.opinionAt_before` | none |
| an attack of strength 0 does nothing | `World.opinionAtN_of_strength_zero` | none |
| no decay: an opinion changes only in a year when a paper appears, on the statement or on an attacker | `World.forall_opinionAt` | none |
| never above the un-attacked value | `World.opinionAt_belief_le` | undercuts hit only supporting items of the statement (`World.spares`, decidable) |
| never above what the supporting papers alone give | `World.opinionAt_belief_le_unopposed` | none |
| a reply never lowers the first target | `World.reinstate_sided`, `World.reinstate_of_defends` | every attack that bears on the target is on one side only (`World.defends`, decidable) |
| the order of the attacks changes nothing | `World.opinionAt_perm` | none |
| a cycle has an interval: even rounds bound belief from above, odd rounds from below | `World.opinionAtN_between`, `World.fixed_opinion_between` | undercuts spare refuting items of the statement and of every attacker (`World.spares`, `World.sparesAttackers`) |
| a contradiction by an undisputed statement weighs exactly what its papers would as refuting items | `neg_against_of_supports`, `neg_against_le_pos` | none |
| a rivalry read on top never raises a rival | `World.rival_belief_le` | none |

Two conditions are real, not technical. Both have pinned counterexamples in clean worlds with no
cycle:

- **A reply can lower the target.** When one statement both attacks T and attacks another
  attacker of T, answering it takes T from 0.668 to 0.359 (`Example.attacker_also_defender`).
- **An undercut can raise a belief above the statement's own evidence.** Undercutting a
  refuting item does it: 7/29 becomes 0.633 (`Example.refutation_undercut`). This is wanted (a
  refutation that was an artefact should stop voting), but it is why "never above" has a
  condition.

## 4. The case studies

Marks are PASS, FAIL, SILENT, INEXPRESSIBLE, in that order, recounted from each `cases.tsv` by
`scripts/stress/attack_score.py` into `data/stress/11/scores.tsv`. The end-year column counts
only the cases where a program emulated one; the rest are "n/a".

| study | kind | cases | today's core | end year | attacks | headline |
|---|---|---:|---|---|---|---|
| rivals03 | port of program 03 | 13 | 3, 1, 7, 2 | 7, 0, 3, 0 (10 cases) | 5, 0, 8, 0 | Of the four passes the end year added in program 03, one survives on a real paper: the 2024 retraction |
| chemiosmosis09 | port of program 09 | 19 | 3, 8, 4, 4 | 6, 2, 5, 0 (13 cases) | 8, 9, 1, 1 | Slater is still never refuted. With each paper entered once, chemiosmosis is never established: worse than today |
| weights10a | port of program 10a | 19 | 8, 7, 2, 2 | 12, 3, 4, 0 (19 cases) | 7, 4, 8, 0 | Timing right, verdicts not. No attack produces "refuted" where today's core does not |
| hpylori | attack, then reinstatement | 18 | 7, 2, 1, 8 | not run | 15, 3, 0, 0 | The curve works: 1/2, then 1/4 after Palmer 1954, then 3/8 from 1983. Half comes back |
| rediscovery | ideas nobody attacked | 22 | 15, 1, 2, 4 | 2, 0, 0, 0 (2 cases) | 16, 2, 3, 1 | No decay holds. But "ignored, not attacked" is true for only one stretch of three histories |
| neurogenesis | a live dispute | 18 | 8, 2, 3, 5 | not run | 10, 1, 4, 3 | Macaque: old studies stop counting because two 1999 papers say why. Human: attacks never change the verdict |
| amyloid | a live dispute, a retraction | 20 | 6, 6, 2, 6 | 3, 0, 0, 0 (3 cases) | 12, 4, 3, 1 | The retraction works as an attack. The verdicts turn on which objection has a reply on record |
| sirtuins | attack and answer, three deep | 17 | 8, 1, 2, 6 | 1, 0, 0, 0 (1 case) | 11, 2, 4, 0 | The per-paper history is right. A claim disputed only by undercuts can never read "contested" |
| junkdna | a dispute over a definition | 23 | 2, 1, 15, 5 | not run | 10, 4, 7, 2 | The data dispute can be stated. The dispute over what "functional" means cannot |
| **all** | | **169** | **60, 29, 38, 42** | **31, 5, 12, 0 (48 cases)** | **94, 29, 38, 8** | |
| the 48 cases with an end year | | 48 | 16, 16, 11, 5 | 31, 5, 12, 0 | 20, 12, 16, 0 | |

How marks moved (`data/stress/11/moves.tsv`):

- **Today to attacks, 169 cases.** 94 marks are the same. Gained: 25 INEXPRESSIBLE, 10 FAIL and
  9 SILENT became PASS. Lost: 4 PASS, 5 SILENT and 8 INEXPRESSIBLE became FAIL; 6 PASS became
  SILENT. Neither: 7 FAIL and 1 INEXPRESSIBLE became SILENT. 12 cases are FAIL both ways.
- **The 127 cases today's core can state.** Today 60, 29, 38. With attacks 69, 21, 37.
- **The 42 cases it cannot state.** With attacks 25 PASS, 8 FAIL, 1 SILENT, 8 still not stateable.
- **End year to attacks, 48 cases.** 26 marks are the same. Attacks better in 3 (C9-08, C9-09,
  R02a). Attacks worse in 19: 4 PASS became FAIL, 9 PASS became SILENT, 6 SILENT became FAIL.
- **Program 03's own 41 cases**, with the nine ported ones re-marked: entered once 22, 1, 15, 3;
  with a withdrawal year 26, 0, 13, 2; with sourced attacks 23, 0, 16, 2.

Read the counts with care.

- Many cases were written to probe the prototype, so today's core cannot state them by design.
- The three ported studies (51 cases) re-ask questions of 03, 09 and 10a.
- The 169 rows are not 169 separate questions. The same episode is asked in more than one study:
  the Lesné 2006 retraction (R11a, R11b, R11-news, AM-08, AM-10), the phosphohistidine reports
  (R08c, R08d, C9-05, C9-06), the worked chemiosmosis example with its illustrative 1965 report
  (R08a, O03, M2), resveratrol (R05 and R05s in weights10a, S04 and S05 in sirtuins). Three
  questions are asked twice with two ways of entering the attack (O01 and O01u, O02 and O02u,
  R05 and R05s).
- Where the three worlds of chemiosmosis09 differ, its mark follows the strictest (verified
  attacks only).

### 4.1 rivals03: program 03's withdrawal cases

`BioLean/Stress/Attack/Rivals03.lean`, 71 theorems. Four scored attacks, three with a verified
Europe PMC record.

- **The retraction works.** Lesné 2006 goes from 7/10 to 7/50 in 2024, and 2025 stays contested
  (R11b). No date was typed.
- **One paper is not enough for Boyer's 1962 result.** Mitchell 1964 halves it (1/2 to 1/4). 1974
  then reads 15/19 = 0.789, short of 4/5 by 0.011 (R08c). One weight step up gives exactly 4/5
  (`R08c_kind_step`).
- **Two of the four passes the end year added had no real paper to cite.** One withdrawn item is
  illustrative (R08a), one is synthetic (S06). They are left alone, so both stay SILENT. This is
  a difference in the entry rule, not in the mechanism (section 4.10).
- **The one FAIL goes.** Spallanzani 1765 weakens Needham 1748 from its own date (R09). It has no
  PMID and rests on two secondary sources.
- **A reply from the record.** Needham answered in 1769. As a polemic it weighs 0 and moves
  nothing. Given the weight of an experiment, the 2013 pass is gone (`R09Reply_if_it_had_weight`).

### 4.2 chemiosmosis09: the real record

`BioLean/Stress/Attack/Chemiosmosis09.lean`, 43 theorems and 29 `#guard`s. Three worlds: STRICT
(6 attacks, all verified), ALL (9), BLANKET (16, of which 7 read one sentence of the 1978 Nobel
speech as seven attacks).

- **Slater is not refuted in any year** with sourced attacks (`S_never_refuted`). In 1978 he
  reads contested: 0.507 for, 0.400 against (C9-04).
- **Chemiosmosis is never established** (`C_never_established`). In 1978 it reads contested,
  0.647 for and 0.315 against, where today's core says 0.719 and 0.239 (C9-03). Worse than today.
- **Why.** The two 1964 papers were Slater's only refuting items. Moved onto an attacker, they
  stop counting against him. On his own evidence he goes from unsupported (5/7) to established
  (353/423 = 0.834) in 1974 (C9-07, `S_own_1974`).
- **Per-paper weights are right.** The two phosphohistidine reports go 1/2 to 1/6 from 1964
  (C9-05). Painter and Hunter 1970 goes 1/2, 1/4, 1/8 (C9-08). Griffiths 1976 loses some weight,
  not all (C9-09). The end year gets the last two wrong.
- **Nobody attacked Griffiths and Chaplain 1962.** No refuting paper was found, so it keeps 1/2
  for ever (C9-11).
- "Slater refuted" appears only with unverified material (C9-18).
- **"Worse than today" comes from entering each paper once.** Leave the two 1964 papers on
  Slater as refuting items and use them as the attacker too. Then 1978 reads chemiosmosis 0.749
  for and 0.207 against, Slater 0.429 for and 0.493 against. That is better than today's core
  on both (0.719 and 0.239; 0.535 and 0.401). It is still no verdict on chemiosmosis and no
  refutation of Slater, and each of the two papers counts twice (`double_count_unreported`).
- **Both theorems are about single entry.** Program 09 also had dual entry: seven experiments
  that tell the rivals apart are entered against Slater as well, so they count twice. With dual
  entry and the six verified attacks, 1978 reads chemiosmosis 0.788 for and 0.166 against (no
  verdict) and Slater 0.309 for and 0.634 against (contested, not refuted): `dual_entry_1978`.
  Chemiosmosis is then established in 1977 only, which program 09 already found for dual entry
  with no attacks. So there too the attacks change no verdict. The decimals and the 1977 year
  are `#guard` checks, not kernel theorems.

### 4.3 weights10a: retraction and supersession

`BioLean/Stress/Attack/Weights10a.lean`, 86 theorems. 24 of 29 attack edges cite a verified
paper; 16 of those are retraction notices, verified by the Europe PMC link only.

- **Timing is right and the past is never rewritten.** Proved for MMR before 2004
  (`mmr_untouched_before_2004`) and for chemiosmosis before 1974 (`m2_untouched_before_1974`).
- **On the 11 retraction cases, attacks and a dated end year agree in 8**
  (`end_year_against_attacks`). Before the notice both equal today's core.
- **Attacks better in one.** GFAJ-1 asked in 2012: Basturea 2012 offers another explanation of
  the growth. It is not a retraction, so an end year cannot hold it (R02a).
- **The end year better in two.** STAP: refuted at 5/6 under an end year, unsupported at 0.777
  with attacks, because each retracted paper keeps a residue (R01). And 25 retracted papers with
  nothing else read "established" at 0.802 (S01, synthetic, `residues_establish`).
- **Supersession is not fixed.** 46 against 48 chromosomes is contested for 18 years, 1956 to
  1973, until a history paper (Kottler 1974) can be cited as the attack (O01).
- **Where the reply goes decides the verdict.** Resveratrol: "unsupported" when Hubbard 2013 is a
  reply, "contested" when it is a supporting item (`resv_five_readings`, R05 and R05s).

### 4.4 hpylori: attack, then reinstatement

`BioLean/Stress/Attack/Hpylori.lean`, 51 theorems. Four attacks in the main world.

- **The curve the design asks for.** Each early report (Doenges 1938, Freedberg and Barron 1940)
  weighs 1/2 in 1940, 1/4 after Palmer 1954, 3/8 from 1983 when Warren's letter answers Palmer.
  Never above 1/2 in any year (`early_never_above`).
- **No decay.** Belief is 2/5 in every year from 1954 to 1974 (`no_decay`, H03).
- **Reinstatement is half.** One answering paper gives back its own weight and no more: half of
  the lost 1/4 (H08, `half_restored`).
- **The rivalry result is robust.** With the eradication trials undercutting the best acid
  paper, H. pylori is established and stress-driven acid refuted in 1994 and 2005 (H16). Today's
  core is silent there.
- **The 1984 flip is an accident of the record.** One more real 1984 paper moves it
  (`second_confirmation_1984`).
- **Palmer's own paper was not read.** Its two attacks rest on what later papers say about it.

### 4.5 rediscovery: ideas nobody attacked

`BioLean/Stress/Attack/Rediscovery.lean`, 63 theorems. Rous 1911, McClintock, Mendel.

- **No decay holds.** Mendel reads 7/10 in every year from 1866 to 1899, and is established in
  1900 when three papers confirm it (G1, G2).
- **But the story is mostly wrong.** Rous published again in 1919; maize transposition has
  papers in 1970 and 1974; Mendel's laws were attacked in print in 1902 (Weldon). Two of the
  three "ignored" stretches were gaps in the record first entered.
- **The laws now hang on one reply.** With Weldon 1902 and Fisher 1936 entered, the laws stay
  established only because Bateson answered Weldon in 1902. Leave that reply out and they read
  unsupported from 1936 to 2000 (G9, `leave_one_attack_out`).
- **"Ignored" cannot be said.** An un-attacked statement keeps its verdict, with no sign that
  the field had walked away (R5).
- **An idea that fell with no attacking paper stays.** McClintock's control theory (M5).

### 4.6 neurogenesis: a live dispute

`BioLean/Stress/Attack/Neurogenesis.lean`, 51 theorems. 24 attack edges, 22 fully verified.

- **Macaque: the clearest result for the design.** Two 1999 papers say why the 1985 and 1988
  studies missed new neurons. Entered as undercuts, those studies fall from 7/10 to 7/40, and the
  claim is established from 2001 (N03b). Today's core never gets there. In 1999 itself the claim
  is at 0.766, so that year is SILENT (N03a).
- **Human: attacks never change the verdict.** Today's core and attacks agree in every year:
  contested from 2018 to 2025, no verdict in 2026 at 0.727 for and 0.200 against (N11).
- **A cycle declares a winner.** Enter the two camps as statements that contradict each other,
  and "occurs" reads established in 2025 and 2026 (N13). As one claim, or as a `Rivalry` read
  once, there is no winner.
- **A thread four attacks deep.** Boldrini 2018 weighs 0.50, 0.20, 0.38, 0.27, 0.34 as each
  letter is added (`A_four_deep`). Where the curator stops reading decides the number.
- **A critique of a method cannot be aimed.** "DCX is not specific" bears on five studies; an
  aim picks one (N17).

### 4.7 amyloid: a live dispute with a retraction

`BioLean/Stress/Attack/Amyloid.lean`, 56 theorems. 22 attack edges, all citing a verified paper;
in 15 the paper itself makes that attack on that target.

- **The retraction works, and builds up.** Lesné 2006 weighs 7/10 to 2021, 7/25 from the 2022
  image report, 7/65 from the 2024 retraction (AM-08). The broad hypothesis does not move at all
  (AM-09).
- **A reply strips too much.** One narrative review takes the attack from ten failed trials from
  122/125 to 244/625. As evidence against the hypothesis that is 98.4 percent removed, and the
  verdict goes from refuted to established (AM-20).
- **So the verdict turns on which objection has a reply on record.** The hypothesis reads
  unsupported in 2026 where contested is expected (AM-01). One more sourced reply makes it
  established (`preclinical_trials_answered`). Any one of 6 of the 22 attacks left out changes
  its verdict (AM-18).
- **Size cannot be said.** "Real but too small to matter" has no form (AM-13).

### 4.8 sirtuins: attack and answer, three deep

`BioLean/Stress/Attack/Sirtuins.lean`, 65 theorems. 16 attacks.

- **The per-paper history is right.** Howitz 2003 weighs 1/2 in 2003, 1/6 in 2005, 1/8 in 2009,
  1/10 in 2010, 2/5 from 2013. Never above 1/2 (S02, S03).
- **A claim disputed only by undercuts can never read "contested".** The attacks here are
  undercuts and replies, and neither adds disbelief (`never_contested`). The two enzyme claims
  and the worm claim read unsupported where the reviews say contested (S04, S05, S06, S14).
- **A new wrong "established".** The fly claim reads established at 0.804 from 2013 (S15). The
  same paper entered as an answer and not as support gives 0.653 (`bauer_as_answer`).
- **A reply hands back the wrong weight.** Every answer to Burnett 2011 disputes his null result,
  yet it restores weight that his other finding took, which nobody disputes (S12).
- **Reinstatement holds here.** All eight answering attacks pass `World.defends` (S17).

### 4.9 junkdna: a dispute over a definition

`BioLean/Stress/Attack/Junkdna.lean`, 49 theorems. 11 attacks in the main world.

- **The data part can be stated.** The claim "80 percent of the genome is functional" reads 0.043
  for and 0.584 against in 2023; today's core says 0.500 and 0 (JD-03). Direction is right in
  every year from 2014.
- **It is never refuted.** Disbelief peaks at 0.706 in 2017. The verdict word is "unsupported"
  in every year (JD-03, SILENT).
- **The definition part cannot be stated.** The critics attack what ENCODE meant by
  "functional". An aim is an item, a statement or an attack, never a term inside a claim (JD-08).
  The nearest encoding is wrong both ways (JD-10).
- **The year of the critiques makes things worse.** In 2013 one review takes 60 percent off the
  contradiction, and disbelief falls from 0.692 to 0.280. It passes its 2012 value only in 2017
  (JD-19).
- **One missing paper moved the result more than any re-weighting** (JD-20, JD-22).

### 4.10 Is the comparison with the end year fair?

Not fully. It is the same 48 rows, and in 36 of them the same statements. But the entry rule
differs, 12 end-year marks are copied from another record, and in 27 rows the end year does
nothing to the mark. Some of the differences favour the end year and some favour attacks. Each
count below is from `data/stress/11/marks.tsv`.

- **In 27 of the 48 rows the end year leaves today's mark as it is.** On those 27: today and
  the end year 16, 5, 6; attacks 13, 6, 8. Five attack losses there (C9-07, O02u, R05, S05,
  AM-01) are cases today's core gets right. Attacks lose them against today's core, by
  re-entering refuting papers as undercuts and replies.
- **On the 21 rows where the end year changed today's mark** it is right on 15 and silent on 6.
  Attacks are right on 7, wrong on 6, silent on 8. This is the most direct count of "did
  attacks do the end year's job". The 7: C9-05, C9-06, R09-2013, R11b, R03, AM-08, AM-10. Three
  of those are the one Lesné retraction.
- **36 rows run both in Lean on the same statements; 12 do not.** rivals03 imports program 03's
  statements and pins the three readings side by side (the `*_three_ways` theorems, 10 rows).
  chemiosmosis09 uses program 09's statements and pins its end-year numbers in the same file
  (`timeline_end_year`, `end_year_numbers`, 13 rows). weights10a re-runs a dated end year for 13
  rows, and the papers added at review (three STAP replications, the Cochrane review) went to
  both sides (`end_year_against_attacks`). The other 12 end-year marks are copied, not re-run:
  six supersession rows from 10a's results (O01, O01u, O02, O02u, O03, M2), and six rows in
  amyloid, sirtuins and rediscovery that quote program 03 or 10a on its own smaller record. For
  AM-01 the end-year mark is program 03's seven-paper statement asked in 2023 and 2025; the
  attack mark is a far larger record asked in 2026.
- **The attack worlds hold attacking papers the earlier programs did not have.** Basturea 2012,
  Kottler 1974 and Kim 2007 (added at review in weights10a); Spallanzani 1765 and Palay 1956
  (rivals03). An end year has no place for such a paper, so this is the design, not a thumb on
  the scale. In the 48 rows they carry one PASS that the end year also has (R09-2013, through
  Spallanzani) and one FAIL turned SILENT (R02a, through Basturea).
- **Attacks also lost papers.** In chemiosmosis09 each paper is entered once, so the two 1964
  papers left Slater's refuting items when they became an attack. Four of the 19 losses come
  from that move (C9-03, C9-07, C9-12, C9-13) and it adds to two more (C9-04, C9-18).
- **The entry rule differs.** An end year could be typed onto anything: an illustrative item
  (R08a), a synthetic one (S06), reports nobody refuted in print (C9-10, C9-11, by the blanket
  date 1978). An attack needed a real paper. Those four losses are the design working as Dan
  asked, not the mechanism failing.
- **Not every end year was typed by hand.** In 15 rows the date is the year of a retraction
  notice, the same source the attack uses (ten in weights10a; R11a, R11b; AM-01, AM-08, AM-10).
  On those 15 the end year is right on 10, wrong on 3, silent on 2; attacks are right on 8,
  wrong on 2, silent on 5. On the 11 rows pinned in one theorem the verdicts agree in 8.
- **Some "correct" answers suit one side.** The rows from 03 and 10a were written when the end
  year was the proposal. C9-08 asks for a paper's weight to fall in 1971, seven years before the
  typed date. C9-09 asks for it to fall part of the way, which a removal cannot do; its end-year
  mark was changed from PASS to FAIL at review for that reason.

So "31 right against 20" overstates the gap, and the direction still holds on every cut: 15
against 7 where the end year did something, 10 against 8 where its date came from a notice.

## 5. Where sourced attacks beat the end year

Only points 2 and 4 show as marks in the head-to-head, in three cases. In none of the three do
attacks reach a right verdict the end year missed. The other points are properties of the
design, proved or pinned, not scores.

1. **Nobody types a date.** The year comes from the attacking paper. An attack never acts before
   its paper exists (proved, section 3), so the past is never rewritten. For a retraction an end
   year can take its date from the notice as well, and the emulation here did. So this is an
   advantage over the dates typed by hand: R08a, S06, the blanket 1978 date in program 09, and
   10a's supersession table.
2. **It can be partial.** A disputed attacker takes some weight, not all. Griffiths 1976 goes
   from 1/2 to 1/3; the end year removes it (C9-09). Painter and Hunter 1970 falls in two steps;
   the end year leaves it whole until 1978 (C9-08). Both are weights of one paper, not verdicts.
3. **It builds up.** Lesné 2006 loses weight in 2022 on the image report and more in 2024 on the
   retraction (AM-08). An end year is one step.
4. **An attack need not be a retraction.** Basturea 2012 explains the GFAJ-1 growth another way
   (R02a): a wrong "contested" becomes no verdict, not "refuted". Two 1999 papers say why the
   old macaque studies missed new neurons (N03b); no end year was run there. No notice exists
   for either.
5. **It can be undone.** A reply restores the target, and never above its un-attacked value: the
   H. pylori reports (H05), Howitz 2003 (S03), Mendel 1866 after Fisher (G5). An end year cannot
   say "that withdrawal was wrong".
6. **It names its source.** Every row of every `attacks.tsv` says what it cites and how that was
   verified. 133 of the 188 rows are marked verified. The other 55 are partly verified, second
   hand, unverified, or cite no paper (the Nobel speech, synthetic and illustrative probes,
   rivalries rewritten as attacks). A hand-typed withdrawal year cites nothing.
7. **It can state more.** 25 cases that today's core cannot state are right with attacks. The
   end year was run on four of them (R11b, C9-06, R03, AM-10) and is right on all four, so this
   is a gain over today's core, not a shown gain over the end year.

## 6. Where they fall short

1. **Ideas nobody attacked.** History says the idea fell, and no paper says so. It then stays
   for ever. Griffiths and Chaplain 1962 (C9-11); McClintock's control theory (M5); Golgi 1873,
   where the paper that contradicts it comes after both years asked (R03a); 48 chromosomes for
   18 years (O01); vagotomy as support for the acid view of ulcers. The end year passes C9-11
   only because a curator typed 1978.
2. **Disputes over definitions.** An aim cannot pick out a term inside a claim. "Functional"
   (JD-08, JD-10); whether the Rous agent is a virus (R6); how much neurogenesis, not whether
   (N15); a real effect too small to matter (AM-13).
3. **Nothing is refuted by an undercut alone.** It removes support and adds no disbelief. Slater
   is never refuted (C9-04). GFAJ-1 is never refuted in any reading (`gfaj_never_refuted`). No
   attack produces "refuted" in any weights10a case where today's core does not. And moving a
   refuting paper onto an attacker removes the target's disbelief, which made Slater established
   on his own evidence (C9-07). An attack does lead to a new "refuted" in three cases, each time
   because a rivalry supplies the disbelief once the undercut has removed the support: the acid
   view of ulcers (H16), spontaneous generation in 2013 (R09-2013), "no neurogenesis in macaque"
   (N03b).
4. **A retracted paper keeps a residue.** Every weight is below 1. A notice entered as
   `curatedDb` (4/5) leaves a fifth. It costs STAP its "refuted" (R01). Entered as `definitional`
   it leaves a thousandth (`notice_kind_gfaj`), so this one is a choice of kind, not of design.
5. **A reply takes off too much.** Replies multiply; evidence adds. One review removes 98.4
   percent of ten trials (AM-20). In junk DNA the year of the critiques lowers disbelief (JD-19).
6. **Where a paper goes decides the verdict.** The same paper as a supporting item, as an attack
   or as a reply gives different verdicts: Hubbard 2013 (`resv_five_readings`), Bauer 2009
   (`bauer_as_answer`). Nothing in Lean checks the choice. `World.problems` checks only that the
   ids resolve.
7. **An aim is too coarse or too fine.** It cannot hit a method used by many papers (N17,
   JD-18), part of a paper (C9-14), a class of reports (the Nobel sentence, entered as seven
   attacks), or a review that rests on undercut reports (C9-19).
8. **Verdicts hang on single entries.** Leaving out one attack flips a verdict in amyloid (6 of
   22, AM-18), neurogenesis in 2025 (5 of 20, N16), sirtuins (`single_attack_flips`) and Mendel
   (G9). Moving one paper's weight one step matters less than which papers are entered.
9. **A reply is not always safe.** It can lower the target when one statement is on both sides
   (`Example.attacker_also_defender`). `World.defends` says when the guarantee holds.
10. **Cycles.** Two statements that contradict each other as attacks give a verdict that depends
    on the number of rounds, and can declare a winner in a live dispute (N13, C9-15).
11. **The same paper counted twice goes unseen.** As a refuting item and as an attacker's
    evidence, or as undercut and contradiction (C9-16, H12). `World.problems` and `World.notes`
    report nothing.
12. **Years are too coarse.** The STAP papers appeared in January 2014 and were retracted in
    July 2014, so no year shows the claim un-attacked (`stap_never_seen_unattacked`). Also N14.
13. **An ignored attack counts in full.** Spallanzani 1765 and Fisher 1936 were both overlooked
    for decades. The prototype counts each from its publication year.

## 7. What moving it into the core would cost

**New.** Three types (`Aim`, `Attack`, `World`) and the evaluator, about 150 lines by the
prototype's own estimate. No field on `Evidence` or `Statement`. No new opinion operator.

**Core theorems lost or restated.**

| core theorem or invariant | what happens | where shown |
|---|---|---|
| monotone: adding a statement never removes a derivation (`../formal-system.md`, "Words used here" and section 5) | **not broken as the core words it:** no rule changed and a derivation does not read a world, so no derivation is removed. **What is lost** is that a statement's opinion rests on its own papers and its rivals only: adding a separate statement lowers a belief and takes away a verdict. If `Derivation.Established` is made to read a world, an established conclusion can be removed that way too | `Example.adding_lowers`, `Example.not_monotone` (belief); `Example.T_timeline` (the verdict: established in 1999, unsupported in 2000) |
| `Statement.forall_opinionAt`: an opinion changes only in the statement's own evidence years | **false as stated** for the effective opinion. Restated with the attackers' years added | `Example.forall_opinionAt_fails`; `World.forall_opinionAt` |
| `Statement.opinionAt_of_le`: once every item is published, the opinion in that year is the opinion | fails for the effective opinion: it needs the attackers' papers published too. **Not restated in the prototype**, which has no undated effective opinion | `Example.T_timeline` (both papers of T are out by 1995; the opinion still changes in 2000 and 2005) |
| `Opinion.belief_le_fuse_of_supports`: support never lowers belief | the operator law is untouched. As a statement about the record it **fails**: a supporting paper added to an attacker lowers the target | `Example.support_elsewhere_lowers`; `belief_le_fuse_weakened_support` |
| `Rivalry.belief_le`: a rivalry never raises a rival above its own evidence | **restated.** True against the effective opinion. Against a rival's own evidence it fails when a refuting item is undercut | `Example.rival_above_own`; `World.rival_belief_le`, `World.rival_belief_le_own` |
| `Derivation.opinion`, `Derivation.Established`, `Derivation.axioms` | derivations do not see attacks today. `axioms` would have to list the attacks a conclusion rests on. This is a reading of the code, with no theorem behind it | prototype header, point 2 |

**Kept unchanged.** Every law in `Belief.lean` (`uncertainty_pos`, the `fuse`, `chain`, `weakest`
and `discount` laws), since no operator is new. Coverage and `generalize`. The M2 exit theorems
`contested_1965` and `settled_1974` still hold with an attack in the world, on the repo's
encoding (`m2_contested_1965`, `m2_settled_1974` in `Weights10a.lean`).

**Cheaper than it looks for derivations.** `Derivation.opinionWith` already takes the opinion of
each literature leaf as an argument. So `d.opinionWith (w.opinionAt y) (·.opinionAt y)` reads a
derivation through a world with no core change. Checked in a scratch file on the worked example
(14/17, 616/853, 4396/5443, the three pinned numbers), and checked again at audit: three
theorems closed by `decide +kernel`. It is a derivation of one leaf only, and it is not pinned
in the repo.

**Other costs.**

- An aim is curation, like membership of a rivalry. Lean checks that ids resolve, not that the
  attacker is about its target. `Claim` cannot say "that result was an artefact", so attackers
  carry placeholder claims.
- `Rivalry` either stays and is read over effective opinions (`World.rivalOpinionsAt`), or
  becomes mutual contradiction. One round of that is today's `Rivalry`
  (`Example.rivalry_is_round_one`); more rounds is a cycle (section 6, point 10).
- The withdrawal emulations in programs 03, 09 and 10a (`withdrawAt`, `retiredIn`) would be
  re-run as attacks. This program did that, and the marks are lower (section 4).
- Speed. Inside the full build the nine case files took 37 s (rivals03) to 6 min 39 s
  (neurogenesis) each. The slow parts are leave-one-out and weight sweeps over worlds of 20 or
  more attacks.

## 8. Limits

- **The marks are judgement.** Each "correct" answer was checked against a review where one could
  be read, but not all could. Several are soft; each `cases.tsv` says which.
- **Each record is a sample.** In every study the second reader found missing papers or weak
  aims, and the added papers moved verdicts (each Lean file's header lists what its review
  changed). A third reader would likely find more.
- **Many attacking papers were not read in full.** No retraction notice in weights10a has an
  abstract. Palmer 1954, Mitchell 1964 and Fisher 1936 are known through later papers. Each
  `record.tsv` has a `verified` column; anything not verified is marked there.
- **Evidence kinds are a mapping.** No kind fits a retraction notice, a letter, a news report or
  a critique with no data. The choices move numbers and, in a few cases, verdicts.
- **The end-year column is thin.** Only 48 of 169 cases have one, almost all in the three ported
  studies, and those cases were first written around an end year.
- **Cycles.** The interval is proved valid, not proved to close. It closed on every example
  tried.
- **Two checks are sound, not complete.** `World.defends` false means no guarantee, not that the
  target must fall. `World.layered` likewise.
- **Derivations were not run through a world** in any case study.

## 9. Open choices for Dan

Recommendation first: **keep attacks beside the core for now, and use them for what they do
well**, which is the weight of a single paper by year, with a named source. Choices 1, 2, 3
and 5 below are the reasons the verdicts fail. They need an answer before a core move.

| # | choice | options | what the cases say |
|---|---|---|---|
| 1 | How does an idea become refuted? | (a) accept "unsupported" as the word for an idea that lost its support, and re-mark; (b) a curation rule: a failed replication is a contradiction, not an undercut; (c) something new | an undercut never adds disbelief. Slater, GFAJ-1 and STAP are never refuted. Three ideas are, each through a rivalry (H16, R09-2013, N03b) |
| 2 | How much should a reply take off? | (a) keep: multiply by 1 − strength; (b) enter a reply as evidence against the attacking statement, so it adds; (c) cap it | (a) lets one review remove 98.4 percent of ten trials (AM-20) |
| 3 | What kind is a retraction notice? | `curatedDb` (leaves 1/5); `definitional` (leaves 1/1000); a new kind; or drop retracted papers at import, as 10a advised | as `definitional` GFAJ-1 matches the dated end year to three decimals (`notice_kind_gfaj_record`) |
| 4 | Strength of a disputed attacker | belief (as built, and as `Rivalry` reads a rival), or belief minus disbelief | an attacker disputed one paper to one has strength 7/17, not 0 (`Example.contested_attacker`) |
| 5 | Rules for where a paper goes | write curation rules as program 03 did for rivals: each paper once; a reply paper is a reply, not support; one finding per attacking statement | placement decides verdicts in weights10a, sirtuins and amyloid |

Smaller ones, each with a default if Dan says nothing:

- **Rivals.** Keep `Rivalry` read once over effective opinions. Do not enter rivals as mutual
  contradictions: that makes a cycle and can declare a winner (N13).
- **Undercutting a refuting item** may raise belief above the statement's own evidence. Kept,
  with the proved ceiling.
- **A wider aim** (a method, a class of items, a term in a claim). Not built. It is the only
  route to the definition disputes.
- **Ideas nobody attacked.** The design says they stay. The cases show five where history moved
  on before any paper said why (section 6, point 1). No fix is proposed here.

One thing to say plainly, once. Where both were run, the end year scores higher than attacks
(31 right against 20; 15 against 7 on the rows where the end year did anything). The comparison
is not like for like (section 4.10), but no fairer cut reverses it. That is not a reason to
bring the end year back: where it wins most clearly its dates were typed in, and that is what
Dan rejected. Where its date came from a retraction notice the two are close (10 against 8).
But it does show that attacks alone do not yet replace it for supersession, where the field
moved on and no paper names the old one.

## 10. Files and checks

- **Prototype.** `BioLean/Proto/Attack.lean`: 2,332 lines, 161 theorems, namespace
  `BioLean.Proto.Attack`, imports only `BioLean.Rivalry`.
- **Case studies.** `BioLean/Stress/Attack/`: `Rivals03.lean` (71 theorems),
  `Chemiosmosis09.lean` (43, and 29 `#guard`s), `Weights10a.lean` (86, 2 `#guard`s),
  `Hpylori.lean` (51), `Rediscovery.lean` (63), `Neurogenesis.lean` (51, 6 `#guard`s),
  `Amyloid.lean` (56), `Sirtuins.lean` (65), `Junkdna.lean` (49). 535 theorems in all. No
  `sorry`, no `axiom`, no `native_decide` in any of the ten files (checked by grep).
- **Build.** All ten are roots of `BioLeanLib` in `lakefile.toml`. A full `lake build` on
  2026-11-14 completed with exit 0: 3,214 jobs, 7 min 14 s. Its only two warnings are about
  `BioLean/Belief.lean` (a Mathlib module-system notice), not about program 11.
- **Build, run again at audit.** `lake build`: exit 0, 3,214 jobs, 6 s. Nothing was rebuilt;
  every job was replayed from the cache. So the ten program 11 files were also compiled from
  source, one at a time, with `lake env lean`: all ten exit 0, with no error and no warning.
  Times: 24 s (the prototype), 33 s (rivals03) up to 4 min 54 s (amyloid) and 6 min 8 s
  (neurogenesis).
- **Data.** `data/stress/11/<study>/`: `record.tsv` (every paper, with how it was verified),
  `attacks.tsv` (every attack edge, with its paper), `cases.tsv` (every case, with three marks).
  537 record rows, 188 attack rows, 169 cases.
- **Scores.** `scripts/stress/attack_score.py` reads the nine `cases.tsv` and writes
  `data/stress/11/scores.tsv` (the counts), `marks.tsv` (one row per case) and `moves.tsv` (how
  marks move between columns). Run: `uv run python scripts/stress/attack_score.py`.
- **Per-study scripts.** `scripts/stress/attack_<study>.py` write the three tables and re-check
  each PMID and quote against Europe PMC. They were not re-run for this write-up.

## 11. Unverified

Each `record.tsv` and `attacks.tsv` marks what was not verified. The ones that bear on a
headline:

- **Not read at all.** Palmer 1954 (hpylori; its attacks are second hand). The 16 retraction
  notices in weights10a (verified by the Europe PMC "Retraction of" link only). Spallanzani 1765
  and Needham's 1769 reply (no PMID; two secondary sources). Fisher 1936 and Edwards 1986
  (through Pires and Branco 2010).
- **Title only.** Mitchell, Butler and Boyer 1964 (PMID 5871845), the paper behind the
  phosphohistidine attack in two studies. That the result was re-identified is verified from
  three later texts; that this paper showed it rests on its title.
- **Direction from a machine summary only.** Three attacking papers in chemiosmosis09
  (Adolfsen 1972, Haddock 1977, Singh 1979). Used only in the ALL and BLANKET worlds.
- **The aim is the curator's reading.** 7 of 22 edges in amyloid; 6 of 16 in sirtuins; the
  cimetidine undercut in hpylori; two edges in junkdna. The paper is real, but it does not itself
  name that target.
- **"Correct" not confirmed from a review** for four weights10a cases (R02, R04, R05, O03), and
  disputed for human neurogenesis in 2026 (N11).
- **Not re-checked for this write-up.** The per-study numbers in section 4 are quoted from each
  `cases.tsv` and the theorem names from the Lean files. The marks were recounted. The papers
  were not re-read.

## 12. Audit (third reader, 2026-11-14)

**What was checked.**

- Every count in this doc against `scores.tsv`, `marks.tsv` and `moves.tsv`, and against a
  separate recount of the nine `cases.tsv` that does not use `attack_score.py`. All matched:
  169 cases, 537 record rows, 188 attack rows, every per-study row, the 48-row totals, program
  03's 41 cases. The theorem counts (161 and 535) match a grep.
- Every theorem named here exists in the file named. The statements behind sections 3, 5 and 7
  were read.
- The build (section 10).
- **Not checked.** No paper was re-read and no PMID was looked up again. The per-study numbers
  in sections 4.1 to 4.9 were spot-checked against `cases.tsv`, not all of them.

**What was wrong and is now changed.**

- "A curator typed each end year in; every attack cites a real paper." Neither half held. In 15
  of the 48 rows the end year is the year of a retraction notice. 55 of the 188 attack rows are
  not marked verified, and some cite no paper.
- "Monotone: lost." Too strong. The core's word means that no derivation is removed, and none
  is. What is lost is narrower and is now stated in section 7.
- "An overturned idea ends unsupported, never refuted." Too strong. Three ideas are refuted
  with attacks, each through a rivalry.
- "Chemiosmosis is never established" is a theorem about single entry. Now said.
- rivals03: "two of the four withdrawals" should have been "two of the four passes".
- The moves from today to attacks left out 8 cases (7 FAIL and 1 INEXPRESSIBLE to SILENT).
- Added: section 4.10; the split of the 169 into 127 and 42; that the 169 rows repeat episodes.

**Three questions.**

- **Did sourced attacks do the job the end year was meant to do?** Half of it. The job was to
  make an overturned paper stop counting, so that the idea can be refuted and its rival
  established. Attacks do the first part: the paper loses weight from the right year, by a
  graded amount, with a source, and for retractions the verdicts match a notice-dated end year
  in 8 rows of 11. They do not do the second part: of the 15 cases the end year fixed, attacks
  fix 7, and the case the question started from is not among them. Slater is still never
  refuted, and chemiosmosis is not established in 1978 in any reading that uses only verified
  attacks.
- **The strongest reason not to move this into the core.** It would cost a guarantee and not
  close the gap. Today a statement's opinion depends on its own papers and its rivals. With
  attacks it depends on every statement aimed at it. The 17 new wrong answers come from the
  mechanism (no disbelief from an undercut, the reply rule, the residue of a retracted paper)
  or from choices nothing checks (where a paper is filed, which reply is on record, how rivals
  are entered). In return the count of wrong answers does not fall (29 and 29), and STATUS
  learned 2 and 17 stay open.
- **The single most useful next experiment.** Test choice 1 (how an idea becomes refuted) on
  its own, with everything else frozen. Take the 21 rows where the end year changed today's
  mark. Change one rule: a paper that re-identifies or fails to replicate a result both
  undercuts the old paper and counts once as a refuting item of the claim. Write the expected
  marks down first, re-run the end year on the same records, and count how many of the 15
  end-year fixes are recovered (7 now) and how many of today's right answers are lost. One row
  of it exists already: with the two 1964 papers entered both ways, 1978 is better than today
  and still gives no verdict (`double_count_unreported`, section 4.2). So expect the
  chemiosmosis rows to stay unsolved. That would show their problem is the reports nobody
  refuted in print, which no rule about undercuts can reach. The open rows are STAP,
  resveratrol, amyloid and the chromosome counts.
