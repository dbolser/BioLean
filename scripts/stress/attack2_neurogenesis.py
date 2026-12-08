"""Program 11b case study neurogenesis: the program 11 study rerun under four rule switches.

    uv run scripts/stress/attack2_neurogenesis.py

Writes data/stress/11b/neurogenesis/{grid,end_year_rows,dropped,harm,kinds_review,kinds_recheck}.tsv.

Order of work. `attack_kinds.tsv` and `predicted.tsv` in the same folder are the pre-registration.
They were saved on 2026-11-14 at 11:09 and 11:10; the first evaluation under a new rule left on
file is 11:10:26. THAT FITS A BLIND PREDICTION AND DOES NOT PROVE ONE. The reasoning in
`predicted.tsv` quotes decimals that agree with the evaluator to two places. For encoding A (N06
to N12, N16) those can be had by hand from program 11's numbers and the count rule; for the
cyclic world (N13: 0.54 and 0.37, 0.66 and 0.28, 0.87) that is hard to do by hand. So read
`matched_prediction` with care in this study. The kinds do not rest on that: each was judged again from the
abstract on 2026-11-19 (`kinds_review.tsv`, all 30 agreed, and that reading was not blind either),
and the verdict on the human claim does not turn on one of the five hard calls (theorems
`hard_calls`, `hard_calls_human`). The verdict on its rival in encoding C does (`hard_calls_rival`),
and with it the S2 mark of N09. This script reads the
two files and never writes either. `grid.tsv`, `end_year_rows.tsv`, `dropped.tsv` and `harm.tsv`
are typed from `BioLean/Stress/Attack2/Neurogenesis.lean`, where each verdict is pinned by a
theorem (the `pinned_in` column) and each decimal is the rounded value of a pinned fraction or of
a `#eval` of the same expression.

History. The run was done on 2026-11-14 but the Lean file was left outside the repository. On
2026-11-19 the Lean file was put in place and checked again from source, every decimal was
evaluated again (all the same), every attacking paper was looked up again on Europe PMC (all 18
records the same; `kinds_review.tsv`), six theorems were added, and `harm.tsv` was written. One
statement of the 14th was wrong and is corrected in N13, all: the 2018 cycle does not alternate
for ever; it stops moving by round 160.

Second review, 2026-11-19, by a reader who had not done the run. Every kind was derived again from
the papers (`kinds_recheck.tsv`): no kind changed, `u6b` cannot be judged. No mark changed. Two
statements were too wide and are corrected in the notes of N09, N11, N12 and N13 and in `harm.tsv`:
"the five hard calls read the other way change nothing" holds for the human claim only, and the
N13 gain under S2 rests on the kind of `u5` as the N11 gain does. Five theorems were added to the
Lean file (`hard_calls_human`, `rival_every_year`, `hard_calls_rival`, `cycle_rests_on_u5`,
`macaque_other_reading`). The predictions are not blind: every decimal quoted in `predicted.tsv`
that can be checked agrees with the evaluator to two places, the cyclic world included.

The frozen inputs are read, never written: `data/stress/11/neurogenesis/cases.tsv` (the cases, the
"correct" column and program 11's marks).

MARKING RULE, the one the reasoning in `predicted.tsv` uses. PASS: every part of the `correct`
column holds as worded. FAIL: the system asserts something the column denies (a wrong verdict, a
winner in a live debate, a magnitude the column rules out, a verdict that depends on the number of
rounds). SILENT: no verdict where the column expects one. INEXPRESSIBLE: cannot be stated. As in
program 11, encodings A and C decide every case except N13, which is about encoding B. Three
marks are a strict reading and say so in their note: N06 and N10 under all (FAIL on a sentence,
with the verdict right) and N13 under all (FAIL on a year the case does not ask).

Papers. The record of every attacking paper was looked up on Europe PMC on 2026-11-14 and again
on 2026-11-19, and the abstract read. Where the argument is not in the abstract the sentence was
checked in the PubMed Central full text (NCBI efetch, 2026-11-14) or rests on program 11's reading
of the Europe PMC full-text index; `attack_kinds.tsv` and `kinds_review.tsv` say which, and what
was not re-read. Nothing about the repository or its owner is sent.
"""

import csv
from pathlib import Path

ROOT = Path(__file__).resolve().parents[2]
P11 = ROOT / "data" / "stress" / "11" / "neurogenesis" / "cases.tsv"
OUT = ROOT / "data" / "stress" / "11b" / "neurogenesis"
CONFIGS = ["baseline", "S1", "S2", "S3", "S4", "all", "S1+S2+S3"]
PRED_COL = {"baseline": "pred_baseline", "S1": "pred_S1", "S2": "pred_S2", "S3": "pred_S3", "S4": "pred_S4",
            "all": "pred_all", "S1+S2+S3": "pred_S1+S2+S3"}
EXTRA = "A seventh setting, not asked for: S1, S2 and S3 on, strength read as belief. "

P, F, S, I = "PASS", "FAIL", "SILENT", "INEXPRESSIBLE"


def same(text, mark, pinned, note=""):
    """One observation that holds under all seven settings."""
    return {c: (text, mark, "no", note, pinned) for c in CONFIGS}


def by(base, **kw):
    """`base` under the baseline, S3 and S4 unless given; the other settings as given."""
    out = {}
    for c in CONFIGS:
        key = {"S1+S2+S3": "S123"}.get(c, c)
        out[c] = kw.get(key, base)
    return out


S3_NOTE = "S3 has nothing to act on: no attack is a retraction (S3_is_program11, every world, year and depth)."
S4_NOTE = ("S4 alone moves nothing in A or C: no attacking statement has anything counted against it "
           "(S4_moves_nothing_in_A, rivalry_verdicts).")

# case id -> config -> (observed, mark, verdict changed from baseline, note, pinned in)
OBS = {}

OBS["N01"] = same(
    "the same in all three encodings, every year, every depth: no attack is aimed at the rat claim. Proved for "
    "every setting of the switches, not only these seven",
    P, "rat_untouched_all")

OBS["N02"] = same(
    "1988: refuted (0, 14/17) in A and C, exactly today's core, because no attack is published before 1999 (proved "
    "for every setting). B: macaque refuted, 'none in macaque' established",
    P, "macaque_before_1999; macaque_unmoved; cycle_macaque")

OBS["N03a"] = same(
    "1999, A and C: no verdict, 0.766 for and 0.070 against, as program 11. The two undercuts are method attacks "
    "with no reply, by a statement nothing counts against, so no switch has anything to act on. B: established "
    "(0.811; 0.824 where S4 is on)",
    S, "macaque_unmoved; macaque_all_sixteen; rivalry_macaque_all; cycle_macaque",
    "The paper says why the old method missed the cells. Under decision 2 that takes support away and adds nothing "
    "against, so the 0.034 the case is short of stays short.")

OBS["N03b"] = same(
    "A and C: established from 2001 (0.831; 0.911 in 2026), as program 11. C: 'none in macaque' refuted from 2001. "
    "B: established from 1999, 'none' refuted from 2001, no verdict changes with one more round",
    P, "macaque_unmoved; macaque_all_sixteen; rivalry_macaque_all; cycle_macaque")

OBS["N04"] = same(
    "the conjecture has strength 0 in 2018 and 2026 under either reading of strength; the human claim is (0, 0) in "
    "1997; the rat claim is untouched",
    P, "conjecture_weighs_nothing; rat_untouched_all")

OBS["N05"] = same(
    "2013: unsupported (3/4, 0). No attack is published before 2018, so every setting gives today's core (proved "
    "for every setting on the record without the weightless conjecture, pinned with it)",
    S, "human_before_2018; human_2013")

n06_base = ("A and C: contested (0.362, 0.458). One attack at a time, belief from 1/2: fixation attack on Sorrells "
            "14/25; with the positive-controls answer 26/49; misidentification of Boldrini 13/29; birth-dating remark "
            "5/13. Weight of Boldrini 2018 along the thread: 1/2, 1/5, 19/50, 34/125, 421/1250",
            P, "no", "", "baseline_human; baseline_items; N06_one_at_a_time; N06_thread")
OBS["N06"] = by(
    n06_base,
    S1=("A and C: contested (0.365, 0.442). One at a time: 14/25; with the answer 17/31 (the answer takes back less "
        "than program 11's 26/49); 13/29; 5/13. Boldrini 2018 along the thread: 1/2, 1/5, 5/16, 8/31, 31/110: down, "
        "up, down, up, never above 1/2",
        P, "no", "", "human_verdicts; N06_one_at_a_time; N06_thread"),
    S2=("A and C: contested (0.333, 0.501). One at a time: 14/25; 26/49; the Paredes letter alone (13/35, 18/35) "
        "where program 11 has (13/29, 12/29): it undercuts Boldrini 2018 and also counts 3/2 against the claim; "
        "5/13. Boldrini's weight along the thread is program 11's; belief in the claim along it is 0.500, 0.371, "
        "0.456, 0.411, 0.439",
        P, "no", "One letter (kind review, 3/5) now counts against the claim for more than a primary study (1/2).",
        "human_verdicts; N06_one_at_a_time; N06_thread"),
    S3=(n06_base[0], P, "no", S3_NOTE, "S3_is_program11"),
    S4=(n06_base[0] + ". B: 'human' contested (0.362, 0.458), 'none' no verdict (0.717, 0)",
        P, "no", S4_NOTE, "S4_moves_nothing_in_A; N06_one_at_a_time; N06_thread"),
    all=("A and C: contested (0.412, 0.424), the right verdict. One at a time: 14/25; 28/53; the Paredes letter alone "
         "(13/35, 18/35); 5/13. Weight of Boldrini 2018 along the thread: 1/2, 1/5, 1/2, 1/5, 1/2. Each letter "
         "cancels the one before it outright, because a reply of the weight of its attack leaves it belief minus "
         "disbelief 0. With all four letters in, the Paredes letter has strength 0: it neither hurts the claim nor "
         "counts against it",
         F, "no",
         "FAIL on two sentences of the correct column, with the verdict right: 'the misidentification attack on "
         "Boldrini hurts it' (not in the full 2018 record) and 'Tartt's reply restores part of Boldrini' (it restores "
         "all of it). Never above 1/2. A reader who marks on the verdict alone would say PASS.",
         "human_verdicts; human_strengths; N06_one_at_a_time; N06_thread"),
    S123=("A: contested (0.317, 0.515). One at a time: 14/25; 17/31; (13/35, 18/35); 5/13. Boldrini 2018: 1/2, 1/5, "
          "5/16, 8/31, 31/110. C: 'human' contested, 'none in human' no verdict (0.526, 0.245)",
          P, "no", EXTRA, "human_verdicts; N06_one_at_a_time; N06_thread"))

n07_base = ("A and C: contested (0.534, 0.332). Weight of Sorrells 2018 under the fixation attack alone: 1/8 in "
            "2018, 1/13 in 2020; with the positive-controls letter: 7/20, then 43/130",
            P, "no", "", "baseline_human; N07_fixation")
OBS["N07"] = by(
    n07_base,
    S1=("A and C: contested (0.550, 0.309). Sorrells 2018 under the fixation attack alone: 1/8, 1/13; with the "
        "letter: 5/22, then 5/32. The letter gives back less than in program 11, and the attack still grows",
        P, "no", "", "human_verdicts; N07_fixation"),
    S2=("A and C: contested (0.502, 0.373). Weights as program 11 (a method attack and its reply: S2 adds nothing)",
        P, "no", "", "human_verdicts; N07_fixation"),
    S3=(n07_base[0], P, "no", S3_NOTE, "S3_is_program11"),
    S4=(n07_base[0], P, "no", S4_NOTE, "S4_moves_nothing_in_A; N07_fixation"),
    all=("A and C: contested (0.574, 0.298). Sorrells 2018 under the fixation attack alone: 1/8, 1/13; with the "
         "letter: 4/11, then 1/4",
         P, "no", "", "human_verdicts; N07_fixation"),
    S123=("A and C: contested (0.496, 0.377). Sorrells 2018 with the letter: 5/22, then 5/32",
          P, "no", EXTRA, "human_verdicts; N07_fixation"))

n08_base = ("A and C: contested (0.526, 0.344). Moreno-Jimenez 2019 falls from 1/2 to 1/5; Sorrells 2018 rises from "
            "43/130 to 25/64, under 1/2; Eriksson 1998 and Spalding 2013 fall from 1/5 to 1/8",
            P, "no", "", "baseline_human; N08_weights")
OBS["N08"] = by(
    n08_base,
    S1=("A and C: contested (0.549, 0.311). Moreno-Jimenez 2019 1/2 to 1/5; Sorrells 2018 5/32 to 2/11, under 1/2; "
        "Eriksson 1998 and Spalding 2013 1/5 to 1/8",
        P, "no", "", "human_verdicts; N08_weights"),
    S2=("A and C: contested (0.418, 0.478). Weights as program 11. The DCX re-identification now also counts 3/2 "
        "against the claim, so disbelief passes belief in 2021",
        P, "no", "", "human_verdicts; N08_weights"),
    S3=(n08_base[0], P, "no", S3_NOTE, "S3_is_program11"),
    S4=(n08_base[0], P, "no", S4_NOTE, "S4_moves_nothing_in_A; N08_weights"),
    all=("A and C: contested (0.477, 0.417). Moreno-Jimenez 2019 1/2 to 1/5; Sorrells 2018 1/4 to 7/22, under 1/2; "
         "Eriksson 1998 and Spalding 2013 1/5 to 1/8",
         P, "no", "", "human_verdicts; N08_weights"),
    S123=("A and C: contested (0.417, 0.477). Weights as under S1",
          P, "no", EXTRA, "human_verdicts; N08_weights"))

N09_HC = ("RESTS ON TWO HARD CALLS. With u4a or u4b read as a re-identification, C has no verdict on 'none in "
          "human' in 2022 (0.615, 0.179 under S2), where the column wants it contested: the mark would be SILENT "
          "(hard_calls_rival). The human claim stays contested (hard_calls_human). Under that reading N16 would "
          "pass under S2 (#eval, not pinned), so the S2 total would not change.")
n09_base = ("A: contested (0.578, 0.316). C: 'human' contested, 'none' contested (0.316, 0.578). B: 'human' no "
            "verdict (0.761), 'none' contested",
            P, "no", "", "baseline_human; baseline_rivalry; baseline_cycle")
OBS["N09"] = by(
    n09_base,
    S1=("A: contested (0.593, 0.293). C: both contested. B: 'human' no verdict (0.763), 'none' contested",
        P, "no", "", "human_verdicts; rivalry_verdicts"),
    S2=("A: contested (0.465, 0.450). C: 'human' contested, 'none' contested (0.529, 0.294). B: 'human' contested "
        "(0.538, 0.363), 'none' no verdict (0.579, 0.227)",
        P, "no", N09_HC, "human_verdicts; rivalry_verdicts; hard_calls_rival; hard_calls_human"),
    S3=(n09_base[0], P, "no", S3_NOTE, "S3_is_program11"),
    S4=("A: contested (0.578, 0.316). C: both contested. B: 'human' ESTABLISHED (0.845), 'none' contested",
        P, "no", S4_NOTE + " B's winner is charged to N13, as in program 11.",
        "S4_moves_nothing_in_A; rivalry_verdicts"),
    all=("A: contested (0.552, 0.363). C: 'human' contested, 'none' contested (0.437, 0.408). B: no verdict on "
         "either (0.662, 0.236 and 0.616, 0.164)",
         P, "no", N09_HC.replace(" (0.615, 0.179 under S2)", "").split(" Under that reading")[0],
         "human_verdicts; rivalry_verdicts; hard_calls_rival; hard_calls_human"),
    S123=("A: contested (0.446, 0.468). C: 'human' contested, 'none' contested (0.523, 0.273). B: 'human' "
          "contested (0.501, 0.402), 'none' no verdict",
          P, "no",
          EXTRA + "With u4a, u4b or u6b read as a re-identification C has no verdict on 'none in human' in 2022 "
          "(#eval, not pinned for this setting; pinned for S2 and all in hard_calls_rival).",
          "human_verdicts; rivalry_verdicts"))

n10_base = ("weight of Terreros-Roncal 2021: 1/2 un-attacked; 2/25 with the two comments alone; 361/1250 (0.289) "
            "with the two responses. Belief in the claim: 9/14, 186/301, 7473/11918",
            P, "no", "", "N10_exchange; baseline_items")
OBS["N10"] = by(
    n10_base,
    S1=("weight of Terreros-Roncal 2021: 1/2; 2/25; 25/128 (0.195) with the two responses: they restore less than "
        "in program 11. Belief in the claim: 9/14, 186/301, 849/1364",
        P, "no", "", "N10_exchange; replies_never_hurt"),
    S2=("weights as program 11: 1/2; 2/25; 361/1250. The Alvarez-Buylla comment is a re-identification, so it also "
        "counts against the claim: belief 0.643, 0.554 with the comments alone, 0.613 with the responses",
        P, "no", "", "N10_exchange; replies_never_hurt"),
    S3=(n10_base[0], P, "no", S3_NOTE, "S3_is_program11"),
    S4=(n10_base[0], P, "no", S4_NOTE, "N10_exchange"),
    all=("weight of Terreros-Roncal 2021: 1/2; 2/25 with the two comments alone; 1/2 with the two responses. Each "
         "response is one review-kind item, as its comment is, so belief minus disbelief is 0 and the comment is "
         "cancelled. Belief in the claim: 9/14, 372/671, 9/14. In the whole record the comments have no effect in "
         "any year",
         F, "no",
         "FAIL on 'the two responses restore part of it': they restore all of it. Never above the un-attacked "
         "weight, which is what the sign layer is tested for; a reader who marks on that alone would say PASS.",
         "N10_exchange; human_strengths; replies_never_hurt"),
    S123=("weight of Terreros-Roncal 2021: 1/2; 2/25; 25/128. Belief in the claim: 0.643, 0.554, 0.595",
          P, "no", EXTRA, "N10_exchange; replies_never_hurt"))

n11_base = ("A and C: contested in 2025 (0.638, 0.265); no verdict in 2026 (0.727, 0.200). Never established and "
            "never refuted in any year. B: 'human' established in 2025 and 2026",
            S, "no", "", "baseline_human; baseline_rivalry")
OBS["N11"] = by(
    n11_base,
    S1=("A and C: no verdict in 2025 (0.655, 0.241) and none in 2026 (0.740, 0.182). An answered attack keeps more "
        "strength under S1, the fixation attack on Sorrells 2018 most of all (7/11 against 7/32), so disbelief falls "
        "under 1/4 a year earlier",
        S, "yes", "Still SILENT, and worse: the one asked year program 11 got right, 2025, is lost.",
        "human_verdicts; human_nums; human_strengths; rivalry_verdicts"),
    S2=("A and C: contested in 2025 (0.484, 0.443) and in 2026 (0.587, 0.355); belief rises from 0.396 in 2024. "
        "Never established and never refuted in any year. C: 'none in human' contested (0.520, 0.291), then (0.453, "
        "0.383). Three attacking statements count against the claim: the Paredes letter (204/625), the DCX "
        "re-identification (5/7) and the Alvarez-Buylla comment (6/25)",
        P, "yes",
        "The 2026 verdict rests on one attack, u5 (kind reidentify, called with high confidence): read as method, "
        "or left out, 2026 has no verdict (hard_calls, one_out_S2). The five hard calls read the other way leave "
        "the human claim contested in every year from 2018 to 2026 (hard_calls_human). Three of them take the "
        "verdict from the rival in C in 2025: 'none in human' has no verdict with u4a or u4b read as a "
        "re-identification (0.591, 0.195) or with u2b (0.562, 0.233) (hard_calls_rival). The mark is on the human "
        "claim and does not move. With the kinds as registered the rival has no verdict in 2024 (0.570, 0.222; "
        "rival_every_year); no mark turns on 2024 (N15 and N17, which name it, are inexpressible).",
        "human_verdicts; human_nums; no_winner_S2; human_strengths; rivalry_verdicts; rivalry_nums_2026; hard_calls; "
        "hard_calls_human; hard_calls_rival; rival_every_year"),
    S3=(n11_base[0], S, "no", S3_NOTE, "S3_is_program11"),
    S4=(n11_base[0], S, "no", S4_NOTE, "S4_moves_nothing_in_A; rivalry_verdicts"),
    all=("A and C: contested in 2025 (0.559, 0.368) and in 2026 (0.647, 0.295). Never established and never "
         "refuted in any year. C: 'none in human' contested (0.446, 0.381), then (0.381, 0.471). Only the DCX "
         "re-identification counts against the claim (5/7): the other two have replies of their own weight and "
         "strength 0",
         P, "yes",
         "Rests on u5 alone, in 2025 as well as 2026 (one_out_all, hard_calls). With u4a or u4b read as a "
         "re-identification the rival 'none in human' has no verdict in 2025 (hard_calls_rival); the human claim "
         "stays contested (hard_calls_human).",
         "human_verdicts; human_nums; no_winner_all; human_strengths; rivalry_verdicts; rivalry_nums_2026; hard_calls; "
         "hard_calls_human; hard_calls_rival"),
    S123=("A and C: contested in 2025 (0.468, 0.458) and in 2026 (0.568, 0.372). C: 'none in human' contested in "
          "both years",
          P, "yes", EXTRA + "Rests on u5 in 2026 (one_out_S1S2S3).",
          "human_verdicts; human_nums; rivalry_verdicts"))

n12_w = ("Franjic 2022 falls from 1/2 to 1/5, and to 1/10 with Wang's inflammation argument; Wang 2022 falls from "
         "1/2 to 1/5; Zhou 2022 is untouched. Aimed at Franjic alone belief rises from 9/14 to 36/53; at Wang alone "
         "it falls to 33/53; at both, (33/50, 13/50). ")
n12_base = (n12_w + "Whole record in 2023: contested (0.556, 0.326)", P, "no", "", "N12_two_aims; baseline_human")
OBS["N12"] = by(
    n12_base,
    S1=(n12_w + "Whole record in 2023: contested (0.570, 0.301)", P, "no",
        "The three attacks are method attacks with no reply, so the weights are program 11's under every setting.",
        "N12_two_aims; human_verdicts"),
    S2=(n12_w + "Whole record in 2023: contested (0.437, 0.470)", P, "no",
        "The reservation about Wang 2022 (u2b) was a hard call. Read as a re-identification the human claim stays "
        "contested in 2023 (hard_calls_human), which is what the column asks; the rival 'none in human' in C loses "
        "its verdict in 2023 (hard_calls_rival).",
        "N12_two_aims; human_verdicts; hard_calls_human; hard_calls_rival"),
    S3=(n12_base[0], P, "no", S3_NOTE, "S3_is_program11"),
    S4=(n12_base[0], P, "no", S4_NOTE, "N12_two_aims; S4_moves_nothing_in_A"),
    all=(n12_w + "Whole record in 2023: contested (0.533, 0.375)", P, "no", "", "N12_two_aims; human_verdicts"),
    S123=(n12_w + "Whole record in 2023: contested (0.416, 0.490)", P, "no", EXTRA, "N12_two_aims; human_verdicts"))

n13_base = ("A and C agree to the last digit. B does not: 'human' is established in 2025 (0.814) and 2026 (0.883); "
            "with the two contradictions alone, established from 2021; in 2025 the verdict changes with the number of "
            "rounds (round 1 contested, rounds 3 and 5 no verdict, rounds 2, 4, 6 and later established)",
            F, "no", "", "baseline_cycle; baseline_rivalry")
OBS["N13"] = by(
    n13_base,
    S1=("A and C: contested in 2021, no verdict in 2025 and 2026. B: 'human' no verdict in 2021 (0.703), "
        "ESTABLISHED in 2025 (0.816) and 2026 (0.881). With the two contradictions alone: established from 2021",
        F, "no", "No verdict changes with one more round in 2018, 2021, 2022, 2025 or 2026.",
        "cycle_S1_S4; cycle_flips_S1_S4; cycle_contradictions_only; human_verdicts"),
    S2=("A, B and C all say 'human' is contested in 2021, 2025 and 2026, and none declares a winner. B: (0.482, "
        "0.399), (0.544, 0.374), (0.656, 0.278); the same one round deeper, and from round 3 on in 2025 and 2026. "
        "The three re-identifications count against 'human' in B too and hold it under 4/5. What is left: B has no "
        "verdict on 'none in human' in 2021 (0.578, 0.203) and 2025 (0.557, 0.241), where C says contested; the "
        "numbers differ between the entries (2025: 0.484 in A, 0.544 in B); and with the two contradictions alone "
        "B still says established from 2021, because S2 has no item attack to act on there",
        S, "yes",
        "FAIL to SILENT, not to PASS: the declared winner is gone on the full record, but the two entries do not "
        "give the same answer on the rival, and the mechanism (a cycle of contradictions lets the larger camp shrink "
        "the smaller) is untouched. The gain rests on one kind: with u5 read as a method attack B says 'human' is "
        "established in 2026 again, at the default depth and one round deeper (cycle_rests_on_u5).",
        "cycle_S2; cycle_flips_S2_all; cycle_rounds; cycle_contradictions_only; human_verdicts; rivalry_verdicts; "
        "cycle_rests_on_u5"),
    S3=(n13_base[0], F, "no", S3_NOTE, "S3_is_program11; baseline_cycle"),
    S4=("A and C as program 11. B: 'human' ESTABLISHED in 2021 (0.802), 2025 (0.869) and 2026 (0.909): a winner "
        "four years earlier than program 11. With the two contradictions alone: established from 2020. The larger "
        "camp's net strength grows and the smaller camp's goes to 0",
        F, "yes",
        "Same mark, worse inside. The rounds stop moving, so this winner holds at every depth from the default on; "
        "it is the rule, not the number of rounds.",
        "cycle_S1_S4; cycle_contradictions_only; cycle_flips_S1_S4; cycle_S4_every_depth"),
    all=("A and C: contested in 2021, 2025 and 2026. B: 'human' contested in 2021 (0.521, 0.364) and 2025 (0.631, "
         "0.287), no verdict in 2026 (0.741, 0.193), where A and C say contested; no winner on the full record, and "
         "in these three years no verdict changes with one more round. But in 2018, at the default depth, B's "
         "verdict is set by whether the number of attacks is odd or even: both camps contested on rounds 21 and 23, "
         "no verdict on rounds 22 and 24 (belief in 'human' 0.412 against 0.688). 'Human' still flips at round 100. "
         "The rounds agree at 150 and 151 and repeat from round 157 on (#guard, the kernel cannot reach round 156): "
         "'human' contested (0.412, 0.424), 'none in human' no verdict (0.720, 0), where round 21 says contested. "
         "With the two contradictions alone: established from 2020",
         F, "yes",
         "A strict mark. The column asks for an answer independent of the number of rounds; at the depth the "
         "evaluator uses it is not, in 2018, which is not one of the three years the case asks. On the asked years "
         "alone the mark would be SILENT, as under S2. CORRECTED 2026-11-19: the first write-up implied the 2018 "
         "rounds never agree; they do, far beyond the default depth.",
         "cycle_all; cycle_all_2018_parity; cycle_all_2018_slow; cycle_flips_S2_all; cycle_rounds; "
         "cycle_contradictions_only"),
    S123=("A, B and C all say 'human' is contested in 2021, 2025 and 2026. B: (0.469, 0.412), (0.513, 0.406), "
          "(0.622, 0.312). B has no verdict on 'none in human' in 2021 and 2025, where C says contested. With the "
          "two contradictions alone: established from 2021",
          S, "yes", EXTRA + "As S2.", "cycle_S1S2S3; cycle_flips_S1_S4; cycle_contradictions_only"))

OBS["N14"] = same(
    "cannot be asked: an attack counts from the year of its paper, and Sorrells, Boldrini and both letters are all "
    "2018. No switch adds months",
    I, "program 11: same_year")

OBS["N15"] = same(
    "cannot be stated: the claim is 'occurs'. No switch adds a rate",
    I, "program 11: A_record")

n16_base = ("2022: no single attack of the 20 changes the verdict. 2025: 5 of 20 do, and 5 of 33 papers, and 3 "
            "papers' kinds one step down: each leaves no verdict. 2026: nothing changes the verdict, which is no "
            "verdict",
            S, "no", "", "program 11: A_leave_one_out, A_kinds")
OBS["N16"] = by(
    n16_base,
    S1=("2022: no single attack changes the verdict. 2025 (no verdict): leaving out any one of 3 attacks (u1, u2a, "
        "u7) or of 7 papers brings 'contested' back. 2026 (no verdict): with Dennis 2016 or Cipriani 2018 left out "
        "the claim is ESTABLISHED (0.803, 0.113 without Dennis); program 11 has 0.784 there and no verdict",
        F, "yes",
        "SILENT to FAIL: under S1 one negative study, left out, makes a winner in a live debate.",
        "one_out_S1; four_rounds"),
    S2=("2022 and 2025: nothing changes the verdict: no attack, no paper, no kind one step up or down. 2026: one "
        "attack does: without u5 the claim has no verdict (0.704, 0.231). No paper and no kind does",
        S, "yes",
        "Much less fragile than program 11 (1 entry against 13), but one attack still decides a verdict.",
        "one_out_S2; four_rounds; hard_calls"),
    S3=(n16_base[0], S, "no", S3_NOTE, "S3_is_program11"),
    S4=(n16_base[0], S, "no", S4_NOTE, "S4_moves_nothing_in_A"),
    all=("2022: no single attack changes the verdict. 2025: without u5, no verdict (0.705, 0.213). 2026: without "
         "u5, no verdict (0.770, 0.166); without Sorrells 2021, the paper that carries u5, no verdict. No kind one "
         "step up or down changes anything",
         S, "yes", "", "one_out_all; four_rounds; hard_calls"),
    S123=("2022 and 2025: nothing changes the verdict. 2026: without u5, no verdict (0.687, 0.247)",
          S, "yes", EXTRA, "one_out_S1S2S3; four_rounds"))

n17_base = ("cannot be stated as one attack: an aim picks out one item. By hand (inferred targets): DCX critique on "
            "all five, 2024 contested (0.373, 0.460), 2026 no verdict; fixation critique on all three, 2024 no "
            "verdict (0.710), 2026 established (0.842)",
            I, "no", "", "program 11: A_broad")
OBS["N17"] = by(
    n17_base,
    S1=("cannot be stated as one attack. By hand: DCX on all five, 2024 contested (0.396, 0.423); fixation on all "
        "three, 2024 no verdict (0.747), 2026 established (0.866)",
        I, "no", "Decimals by #eval, not pinned.", ""),
    S2=("cannot be stated as one attack. By hand: the DCX statement makes five undercuts and counts ONCE against the "
        "claim, at 5/7; 2024 no verdict (0.240, 0.652: belief under 1/4), 2026 contested (0.520, 0.412). Fixation "
        "on all three: contested in 2024 (0.471, 0.427) and 2026 (0.659, 0.275), no winner",
        I, "no", "", "broad_aims; kind_notes"),
    S3=(n17_base[0], I, "no", S3_NOTE, "S3_is_program11"),
    S4=(n17_base[0], I, "no", S4_NOTE, ""),
    all=("cannot be stated as one attack. By hand: DCX on all five, contested in 2024 (0.280, 0.601) and 2026 "
         "(0.562, 0.366). Fixation on all three: contested in 2024 (0.575, 0.324), no verdict in 2026 (0.726, 0.209)",
         I, "no", "", "broad_aims"),
    S123=("cannot be stated as one attack. By hand: DCX on all five, 2024 no verdict (0.232, 0.661), 2026 contested "
          "(0.504, 0.427); fixation on all three, contested in 2024 and 2026",
          I, "no", EXTRA + "Decimals by #eval, not pinned.", ""))

END_YEAR_HEAD = ["id", "year_asked", "mark_today", "mark_end_year", "mark_attack_baseline", "best_new_mark",
                 "best_new_config", "end_year_rerun_on_this_record", "note"]
END_YEAR = [[
    "(none)", "", "", "n/a", "", "", "", "no",
    "Program 11 has no end-year mark for any of the 18 cases of this study (mark_end_year is n/a on every row of "
    "data/stress/11/neurogenesis/cases.tsv): programs 03, 09 and 10a withdraw no item of this record, and program "
    "03 scores R16 under its end-year column with nothing withdrawn. So no row of this study is among the 21 where "
    "an end year changed the answer, no end-year mark was copied from another program, and no end year was re-run "
    "here. The nearest thing to an end year in this record is the macaque limit (N03a, N03b), which program 11 "
    "already handles with two sourced attacks and no date.",
]]

DROPPED_HEAD = ["id", "idea", "qualifies", "history", "attacking_paper_on_record", "verdict_baseline",
                "verdict_all_on", "unsupported_reads_as_honest", "note"]
DROPPED = [
    ["N03a; N03b", "'No new neurons in the adult macaque' (Rakic 1985, Eckenhoff and Rakic 1988)", "no",
     "the idea fell in 1999", "yes: Gould 1999 (PMID 10220454) and Kornack and Rakic 1999 (PMID 10318959) both say "
     "why the thymidine studies could have missed new neurons (attacks x1, x2, kind method)",
     "'none in macaque' in C: no verdict in 1999 (0.070, 0.766), refuted from 2001",
     "the same: no switch moves the macaque claims",
     "not applicable: it is refuted from 2001, by the rival's papers through the rivalry",
     "Not a dropped idea in the sense of decision 5. The attack is a method attack, so by decision 2 it adds "
     "nothing against; the disbelief comes from the eight positive studies."],
    ["N01", "Adult neurogenesis in the rat (Altman 1965), ignored for thirty years", "no",
     "the idea did not fall; it was neglected and then accepted", "none, and none is needed",
     "established from 1977 (14/17), 7/8 from 1996", "the same, proved for every setting",
     "not applicable: the verdict is 'established' throughout",
     "The opposite case: neglect leaves no mark, which is decision 5 (no decay) doing what it should."],
    ["N11", "'No new neurons in the adult human' (Sorrells 2018 and three more negative studies)", "no",
     "has not fallen: still argued in print in 2026", "yes, on both sides",
     "C: 'none in human' contested to 2025, no verdict in 2026 (0.200, 0.727)",
     "C: 'none in human' contested in 2025 and 2026 (0.381, 0.471 in 2026)",
     "not applicable",
     "Listed only to say it was considered. No case of this study is an idea that fell with no attacking paper."],
]


HARM_HEAD = ["switch", "question", "answer", "what_was_seen", "pinned_in"]
HARM = [
    ["S1", "Which baseline PASSes are lost?", "none",
     "No PASS is lost. Two cases that were not PASS get worse. N16 goes from SILENT to FAIL: in 2026, with Dennis "
     "2016 or Cipriani 2018 left out, the human claim reads established (0.803, 0.113); program 11 has 0.784 and no "
     "verdict. N11 stays SILENT and loses 2025, the one asked year program 11 got right (0.655, 0.241: disbelief "
     "just under the 1/4 that contested needs).",
     "one_out_S1; human_verdicts; human_nums"],
    ["S1", "Does a single reply have outsized effect?", "yes, less than in program 11",
     "The positive-controls answer to the fixation attack on Sorrells 2018. One letter (count 3/2) against an "
     "attack of count 3 in 2018 and 11/2 in 2020; two papers (count 3) against count 7 from 2021. Share of the "
     "attack's count removed: program 11 86, 91 and 96 percent; S1 60, 60 and 75 percent; all 88, 82 and 92 percent. "
     "Under S1 the attack's count is divided by one plus the reply's, so one letter takes 60 percent off an attack "
     "of any size: in 2020 it removes 3.3 counts of 5.5, more than twice its own weight.",
     "reply_share; human_strengths; N07_fixation"],
    ["S2", "Which baseline PASSes are lost?", "none with the kinds as registered; N09 with one hard call read the "
     "other way",
     "No PASS is lost. N11 goes from SILENT to PASS and N13 from FAIL to SILENT. But N09's PASS (2022: the claim "
     "and its rival both contested) holds only while both birth-dating attacks (u4a, u4b) are read as method. With "
     "either read as a re-identification, 'none in human' has no verdict in 2022 in C (0.615, 0.179) and N09 would "
     "be SILENT. Under that same reading no single attack, paper or kind moves the human claim in 2022, 2025 or "
     "2026, so N16 would go from SILENT to PASS (#eval, not pinned). The S2 row would still count 11, 0, 4, 3, "
     "made of different cases: which cases S2 gets right depends on two hard calls; how many does not.",
     "human_verdicts; no_winner_S2; cycle_S2; hard_calls_rival"],
    ["S2", "Does a verdict turn on a kind that was hard to call?", "not on the human claim; yes on its rival",
     "Five hard calls (u4a, u4b, u6a, u6b, u2b), each read the other way, and all five at once: the human claim is "
     "contested in every year from 2018 to 2026 in A, under S2 and under all. In C the rival 'none in human' loses "
     "'contested' in 5 of the 9 years with u4a (2018, 2021, 2022, 2023, 2025), the same 5 with u4b, and 2 with u2b "
     "(2023, 2025): 12 verdicts of 45 under S2; u6a and u6b change none. (2022, 2023, 2025 and 2026 are pinned; "
     "2018 and 2021 are by #eval.) In B two more move (u4a: 'none in human' 2026 loses its verdict; u6a as method: "
     "'none in human' 2025 gains one; #eval). The cause is the rivalry rule: a rival's disbelief is read from the "
     "claim's belief, so more counted against 'human' means less held against 'none in human'. Not a hard call, "
     "and decisive twice: u5 read as method takes the 2026 verdict from N11 and gives B its winner back in 2026 "
     "(N13).",
     "hard_calls; hard_calls_human; hard_calls_rival; cycle_rests_on_u5"],
    ["S2", "Is a paper already in the record as a refuting item counted twice?", "no",
     "In the main worlds no attacking paper of a re-identification is a refuting item of the human claim, and the "
     "checker has no note. In the 'low level' variant Simard 2024 is both; the guard fires and the DCX statement "
     "is not counted at all. That under-counts: Sorrells 2021, its other paper, then adds nothing against the claim.",
     "kind_notes; low_level_guard"],
    ["S2", "Is anything else counted more than once?", "yes, three ways",
     "(1) Two attacking statements that share a paper. Not with the kinds as registered. With the hard call u4a "
     "read as a re-identification, the Paredes 2018 letter and Sorrells 2021 each count against the claim through "
     "two statements; both checkers are silent; the claim reads (0.499, 0.451) where the registered kinds give "
     "(0.587, 0.355). The verdict stays contested. (2) One group. Sorrells 2018 (a refuting item), the Paredes 2018 "
     "letter, Sorrells 2021 and the Alvarez-Buylla 2022 comment are four papers of one laboratory; under S2 the "
     "last three each add a count. (3) One letter counts 3/2 against the claim, more than a primary negative study "
     "(1), because a letter is entered as a review.",
     "hard_call_double_count; human_strengths; N06_one_at_a_time"],
    ["S2", "Does it move anything it should not?", "the rival, and one attack decides 2026",
     "In the rivalry the re-identifications lift 'none in human' from 0.200 to 0.453 in 2026 with no new paper for "
     "it. With the kinds as registered the rival has no verdict in 2024 under S2 (0.570, 0.222), and none in "
     "2018 and 2024 under S1+S2+S3, where program 11 says contested; no mark turns on 2024. The 2026 verdict "
     "(contested) rests on one attack, u5: left out, or read as a method attack, 2026 has no verdict.",
     "rivalry_nums_2026; rival_every_year; one_out_S2; hard_calls"],
    ["S2", "Would a failed-replication kind be counted twice through a rivalry?", "yes, and no checker says so",
     "Not with the kinds as registered: no attack here is a failed replication. The two macaque attacks (x1, x2) "
     "are method attacks by their sentences. Gould 1999 and Kornack and Rakic 1999 also repeated the labelling and "
     "found new neurons, so a curator could call them failed replications. In C that reading gives, in 1999, "
     "'macaque' established (0.808, 0.018) and 'none in macaque' refuted (0.047, 0.843) where the registered kinds "
     "give no verdict (0.766, 0.070): N03a would look fixed. It is a double count: both papers are already "
     "supporting items of the rival 'macaque', which counts against 'none in macaque' through the rivalry, and S2 "
     "counts the attacking statement against it again. The guard looks only among the refuting items of the "
     "target. In A nothing moves, so A and C no longer agree.",
     "macaque_other_reading"],
    ["S3", "Which baseline PASSes are lost?", "none",
     "S3 has nothing to act on: no attack in any world of the study is a retraction. Proved for every world, year, "
     "depth and statement.",
     "S3_is_program11; S3_inert"],
    ["S4", "Which baseline PASSes are lost?", "none",
     "Nothing moves in encodings A and C: no attacking statement has anything counted against it. In the cyclic "
     "encoding B the larger camp wins four years sooner: 'human' established from 2021, not 2025, and with the two "
     "contradictions alone from 2020, not 2021. That answer is the same at every depth from the default on (the "
     "rounds stop moving), so it is a result of the rule and not of the number of rounds. N13 stays FAIL.",
     "S4_moves_nothing_in_A; cycle_S1_S4; cycle_contradictions_only; cycle_S4_every_depth"],
    ["all", "Which baseline PASSes are lost?", "N06 and N10",
     "With S1 and S4 together a reply of the weight of its attack leaves it strength exactly 0. Boldrini 2018 reads "
     "1/2, 1/5, 1/2, 1/5, 1/2 as the four letters of the thread are added: the last letter wins outright. Each "
     "Science response erases its comment, so Terreros-Roncal 2021 is back at 1/2. The verdicts are right "
     "(contested); the marks are FAIL on the sentences 'the misidentification attack hurts it', 'the reply restores "
     "part of Boldrini' and 'the two responses restore part of it'. Marked on the verdict alone both would be PASS.",
     "N06_thread; N10_exchange; human_strengths"],
    ["all", "Does the cycle still give one answer?", "not at the default depth in 2018",
     "Encoding B, 2018: both camps contested on rounds 21 and 23, no verdict on rounds 22 and 24. The default depth "
     "is 21, so the answer is set by whether the number of attacks is odd or even. The rounds do close, slowly: "
     "'human' still flips at round 100; rounds 150 and 151 agree ('human' contested, 'none in human' no verdict); "
     "from round 157 on the rounds repeat (a #guard, not a kernel theorem: the kernel cannot reach round 156). So "
     "the default depth reads 'none in human' as contested where the later rounds say no verdict. In 2021, 2022, "
     "2025 and 2026 no verdict changes with one more round.",
     "cycle_all_2018_parity; cycle_all_2018_slow; cycle_flips_S2_all"],
]

# attack ids -> (europe pmc record on 2026-11-19, where the sentence was seen, agree with the kind, note)
EPMC = "record found, same as on 2026-11-14"
REVIEW = {
    "h0": (EPMC, "abstract, read 2026-11-19", "yes", ""),
    "x1": (EPMC, "not re-read: the abstract does not carry the argument and the PubMed Central XML is withheld by "
           "the publisher; the sentence is program 11's reading of the full-text index", "yes",
           "The kind rests on a sentence I did not see today."),
    "x2": (EPMC, "not re-read, as x1", "yes", "The kind rests on a sentence I did not see today."),
    "u1": (EPMC, "Tartt and Kempermann sentences found in the PubMed Central full text fetched 2026-11-14; "
           "Moreno-Jimenez 2021 abstract read 2026-11-19", "yes", ""),
    "k2": (EPMC, "PubMed Central full text fetched 2026-11-14", "yes", ""),
    "u3": (EPMC, "PubMed Central full text fetched 2026-11-14", "yes", ""),
    "k3": (EPMC, "PubMed Central full text fetched 2026-11-14", "yes", ""),
    "k4": (EPMC, "PubMed Central full text fetched 2026-11-14", "yes", ""),
    "k6": (EPMC, "PubMed Central full text fetched 2026-11-14", "yes", ""),
    "u4a": (EPMC, "Paredes sentence found in the full text fetched 2026-11-14; the Sorrells 2021 sentence ('might "
            "have been non-neuronal') not re-read (XML withheld)", "yes, a hard call",
            "Read the other way it double counts two papers under S2 (hard_call_double_count)."),
    "u4b": (EPMC, "PubMed Central full text fetched 2026-11-14", "yes, a hard call", ""),
    "k5": (EPMC, "PubMed Central full text fetched 2026-11-14", "yes", ""),
    "u5": (EPMC, "abstract, read 2026-11-19", "yes", "The one kind a verdict rests on (2026 under S2 and all)."),
    "u6a": (EPMC, "abstract read 2026-11-19; full text fetched 2026-11-14", "yes, a hard call",
            "The sentence in attack_kinds.tsv leaves out a bracketed clause without marking it. The full text has "
            "'present images of multipolar astrocytes [nestin+/S100 calcium-binding protein B (S100beta)-], "
            "including some with thick and thin processes, as evidence of neural stem cells'."),
    "u6b": (EPMC + " (the comment, PMID 35420939, has no abstract)", "the response's abstract only, read 2026-11-19",
            "cannot judge: the attacking paper is unread", "unverified"),
    "k1a": (EPMC, "abstract, read 2026-11-19", "yes", ""),
    "k1b": (EPMC, "abstract, read 2026-11-19", "yes", ""),
    "u2a": (EPMC, "abstract read 2026-11-19; the full-text sentence is program 11's, not re-read", "yes", ""),
    "u2b": (EPMC, "abstract read 2026-11-19; the sentence itself is program 11's, not re-read", "yes, a hard call",
            "unverified today"),
    "u7": (EPMC, "abstract read 2026-11-19; the full-text sentence not re-read (XML withheld)", "yes",
           "No kind says 'unrepresentative sample'; method is the nearest."),
    "c1": (EPMC, "abstract, read 2026-11-19", "yes", ""),
    "c2": (EPMC, "abstract, read 2026-11-19", "yes", ""),
    "m1": (EPMC, "abstract, read 2026-11-19", "yes", ""),
    "m2": (EPMC, "abstract, read 2026-11-19", "yes", ""),
    "u5b": (EPMC, "abstract, read 2026-11-19", "yes, as u5", "Inferred target, not on the record."),
    "u5c": (EPMC, "abstract, read 2026-11-19", "yes, as u5", "Inferred target, not on the record."),
    "u5d": (EPMC, "abstract, read 2026-11-19", "yes, as u5", "Inferred target, not on the record."),
    "u5e": (EPMC, "abstract, read 2026-11-19", "yes, as u5", "Inferred target, not on the record."),
    "u1b": (EPMC, "abstract, read 2026-11-19", "yes, as u1", "Inferred target, not on the record."),
    "u1c": (EPMC, "abstract, read 2026-11-19", "yes, as u1", "Inferred target, not on the record."),
}


# The second reviewer's own reading, 2026-11-19. attack id -> (kind derived again, what was read, verdicts that
# change under S2 if the kind is read the other way, note)
FT = "PubMed Central full text fetched again on 2026-11-19 (NCBI efetch)"
IDX = "phrase search of the Europe PMC full-text index on 2026-11-19 (1 hit; a control phrase gave 0)"
AIM = "the aim decides"
NO_OTHER = "no other reading"
RECHECK = {
    "h0": ("contradiction", "Rakic 1985 abstract", NO_OTHER, AIM),
    "x1": ("method", "Gould 1999 abstract (it carries the finding, not the argument); the sentence found by " + IDX,
           "as nonreplication: A none; C and B 1999 'macaque' established and 'none in macaque' refuted, by a double "
           "count through the rivalry (macaque_other_reading)",
           "The sentence is a method argument. The paper's own positive result is already a supporting item of "
           "'macaque'."),
    "x2": ("method", "Kornack and Rakic 1999 abstract; the sentence found by " + IDX, "as x1", "As x1."),
    "u1": ("method", "Tartt 2018 letter, " + FT + "; Kempermann 2018 sentence found by " + IDX
           + "; Moreno-Jimenez 2021 and Flor-Garcia 2020 abstracts", NO_OTHER, ""),
    "k2": ("reply", "Paredes 2018 letter, " + FT, NO_OTHER, AIM),
    "u3": ("reidentify", "Paredes 2018 letter, " + FT,
           "as method: human claim none (contested 2018 to 2026 in A and C); rival none in C; B 2025 'none in human' "
           "gains 'contested' (#eval)",
           "'Many appear to be non-neuronal glial cells'; 'large, mature-looking neurons'. The cells are said to be "
           "something else."),
    "k3": ("reply", "Tartt 2018 letter, " + FT, NO_OTHER, AIM),
    "k4": ("reply", "Paredes 2018 letter, " + FT, NO_OTHER, AIM),
    "k6": ("reply", "Tartt 2018 letter, " + FT, NO_OTHER, AIM),
    "u4a": ("method", "Paredes 2018 letter, " + FT + "; the Sorrells 2021 sentence ('might have been non-neuronal', "
            "with Eriksson named) found by " + IDX + "; its context not read (XML withheld)",
            "as reidentify: human claim none; rival 'none in human' in C loses 'contested' in 2018, 2021, 2022, 2023 "
            "and 2025 (hard_calls_rival for 2022, 2023, 2025); N09 would go from PASS to SILENT",
            "Hard call. 'Susceptible to false positives' is about the method; 'might have been' asserts nothing."),
    "u4b": ("method", "Paredes 2018 letter, " + FT, "as u4a",
            "Hard call. The letter says many samples fit no new neurons and does not say what the signal is."),
    "k5": ("reply", "Mhatre and Moore 2026, " + FT, NO_OTHER, AIM),
    "u5": ("reidentify", "Sorrells 2021 abstract; 'Most neurons presented in Moreno-Jimenez' found by " + IDX
           + "; Simard 2024 abstract",
           "as method: A 2026 no verdict under S2 (N11 back to SILENT); B 2026 'human' established under S2 (N13 "
           "back to FAIL) (hard_calls, cycle_rests_on_u5)",
           "Not a hard call: 'most of these DCX-labeled cells have mature morphology'. The one kind two marks rest "
           "on. Simard 2024, the statement's second paper, names no study and itself concludes 'very low levels of "
           "hippocampal neurogenesis throughout life'; under S2 it adds one count against 'occurs'. Left out, no "
           "verdict changes (one_out_S2)."),
    "u6a": ("reidentify", "Alvarez-Buylla 2022 abstract and " + FT,
            "as method: human claim none; rival none in C; B 2025 'none in human' gains 'contested' (#eval)",
            "Hard call. The frame is 'provides no evidence' (method); the text also says what the cells are: "
            "'multipolar astrocytes', 'consistent with having been born during development', 'the majority of "
            "DCX+ cells have mature morphology'. Same argument as u5."),
    "u6b": ("cannot judge", "the comment (PMID 35420939) has no abstract and no open text; only the response's "
            "abstract was read", "as reidentify: none in A, C or B under S2 (#eval)",
            "UNVERIFIED. The two responses describe the two comments in almost the same words ('alternative "
            "interpretation of some of the data'), so second-hand there is no ground to give u6a and u6b different "
            "kinds; u6a's kind rests on the comment itself, which could be read."),
    "k1a": ("reply", "Terreros-Roncal 2022 response abstract", NO_OTHER, AIM),
    "k1b": ("reply", "Terreros-Roncal 2022 response abstract", NO_OTHER, AIM),
    "u2a": ("method", "Tosoni 2023 abstract only; the full-text sentence is not in the Europe PMC index (no PubMed "
            "Central copy) and was not seen", NO_OTHER, "The abstract names no study; it is a general method critique."),
    "u2b": ("method", "Tosoni 2023 abstract only; the sentence was not seen",
            "as reidentify: human claim none; rival 'none in human' in C loses 'contested' in 2023 and 2025 "
            "(hard_calls_rival)",
            "Hard call, and the sentence behind it is program 11's, unverified by either reviewer."),
    "u7": ("method", "Wang 2022 abstract; the sentence found by " + IDX, NO_OTHER,
           "About the donors, not the stain. No kind fits; method adds nothing against, which is the safe side."),
    "c1": ("contradiction", "Sorrells 2018 abstract", NO_OTHER, AIM),
    "c2": ("contradiction", "Moreno-Jimenez 2019 abstract", NO_OTHER, AIM),
    "m1": ("contradiction", "Rakic 1985 abstract", NO_OTHER, AIM),
    "m2": ("contradiction", "Gould 1999 abstract", NO_OTHER, AIM),
    "u5b": ("reidentify", "as u5", "probe only (N17, inexpressible)", "Inferred target."),
    "u5c": ("reidentify", "as u5", "probe only (N17, inexpressible)", "Inferred target."),
    "u5d": ("reidentify", "as u5", "probe only (N17, inexpressible)", "Inferred target."),
    "u5e": ("reidentify", "as u5", "probe only (N17, inexpressible)", "Inferred target."),
    "u1b": ("method", "as u1", "probe only (N17, inexpressible)", "Inferred target."),
    "u1c": ("method", "as u1", "probe only (N17, inexpressible)", "Inferred target."),
}


def kinds():
    with (OUT / "attack_kinds.tsv").open(newline="") as f:
        return list(csv.DictReader(f, delimiter="\t"))


def cases():
    with P11.open(newline="") as f:
        return list(csv.DictReader(f, delimiter="\t"))


def predicted():
    with (OUT / "predicted.tsv").open(newline="") as f:
        return {r["id"]: r for r in csv.DictReader(f, delimiter="\t")}


def write(name, head, rows):
    with (OUT / name).open("w", newline="") as f:
        w = csv.writer(f, delimiter="\t", lineterminator="\n")
        w.writerow(head)
        w.writerows(rows)
    print(f"wrote {name}: {len(rows)} rows")


def main() -> None:
    cs, pred = cases(), predicted()
    assert [c["id"] for c in cs] == list(OBS), "an observation for every case, in order"
    rows, tally = [], {c: {P: 0, F: 0, S: 0, I: 0} for c in CONFIGS}
    for c in cs:
        for cfg in CONFIGS:
            observed, mark, changed, note, pinned = OBS[c["id"]][cfg]
            assert "\t" not in observed + note
            if cfg == "baseline":
                assert mark == c["mark_attack"], f"{c['id']}: the baseline must give program 11's mark"
            p = pred[c["id"]][PRED_COL[cfg]]
            tally[cfg][mark] += 1
            rows.append([c["id"], cfg, c["year_asked"], c["correct"], observed, mark, p,
                         "yes" if p == mark else "no", c["mark_attack"], changed, note, pinned])
    write("grid.tsv",
          ["id", "config", "year_asked", "correct", "observed", "mark", "predicted_mark", "matched_prediction",
           "mark_program11_attack", "verdict_changed_from_baseline", "note", "pinned_in"], rows)
    write("end_year_rows.tsv", END_YEAR_HEAD, END_YEAR)
    write("dropped.tsv", DROPPED_HEAD, DROPPED)
    write("harm.tsv", HARM_HEAD, HARM)
    ks = kinds()
    assert [k["attack_id"] for k in ks] == list(REVIEW), "a review row for every attack, in order"
    write("kinds_review.tsv",
          ["attack_id", "kind", "confidence", "europe_pmc_2026-11-19", "sentence_seen", "agree_with_kind", "note"],
          [[k["attack_id"], k["kind"], k["confidence"], *REVIEW[k["attack_id"]]] for k in ks])
    assert [k["attack_id"] for k in ks] == list(RECHECK), "a recheck row for every attack, in order"
    for k in ks:
        assert RECHECK[k["attack_id"]][0] in (k["kind"], "cannot judge"), f"{k['attack_id']}: the kinds disagree"
    write("kinds_recheck.tsv",
          ["attack_id", "kind_registered", "kind_derived_again", "agree", "read_by_second_reviewer",
           "verdicts_changed_under_S2_if_read_the_other_way", "note"],
          [[k["attack_id"], k["kind"], RECHECK[k["attack_id"]][0],
            "yes" if RECHECK[k["attack_id"]][0] == k["kind"] else "cannot judge",
            *RECHECK[k["attack_id"]][1:]] for k in ks])
    count = {}
    for k in ks:
        count[k["kind"]] = count.get(k["kind"], 0) + 1
    print("kinds:", ", ".join(f"{n} {k}" for k, n in sorted(count.items())),
          "| hard to call:", [k["attack_id"] for k in ks if k["hard_to_call"] == "yes"])
    for cfg in CONFIGS:
        t = tally[cfg]
        miss = [r[0] for r in rows if r[1] == cfg and r[7] == "no"]
        print(f"{cfg:9} PASS {t[P]:2} FAIL {t[F]} SILENT {t[S]} INEXPRESSIBLE {t[I]}   prediction missed: {miss}")


if __name__ == "__main__":
    main()
