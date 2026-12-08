# /// script
# requires-python = ">=3.10"
# dependencies = []
# ///
"""Program 11b, case study "hpylori": write the tables in data/stress/11b/hpylori/.

    uv run scripts/stress/attack2_hpylori.py

Stage 1 (pre-registration): `attack_kinds.tsv` and `predicted.tsv`. Both were written and saved on
2026-11-14 BEFORE any Lean was run under a new rule. This script never overwrites them: if they
exist it only checks that they still equal the constants below.

Stage 2 (after the run): `grid.tsv`, `end_year_rows.tsv`, `dropped.tsv`, from the numbers pinned as
theorems in BioLean/Stress/Attack2/Hpylori.lean (each cell names its theorem). This script does not
run Lean.

Stage 3 (review by a second reader, 2026-11-19): `kinds_review.tsv`. Every kind re-derived from what
could be read through Europe PMC, and what a flipped kind does (pinned in section 8 of the Lean file).
The two pre-registered tables are not touched. Notes added to `grid.tsv` at review start "REVIEW:".

Nothing is fetched here. The papers named in `attack_kinds.tsv` were looked up through the Europe PMC
REST API on 2026-11-14 for this run; the `checked` column says what was read. The "correct" column of
program 11 (data/stress/11/hpylori/cases.tsv) is read, never changed.
"""
from __future__ import annotations

import csv
from pathlib import Path

ROOT = Path(__file__).resolve().parents[2]
P11 = ROOT / "data" / "stress" / "11" / "hpylori"
OUT = ROOT / "data" / "stress" / "11b" / "hpylori"

# ----------------------------------------------------------------------------------------------
# Stage 1a. The kind of every attack, by attack id. One reading per id; the worlds follow.
# ----------------------------------------------------------------------------------------------

LETTER_2ND = (
    "SECOND HAND, unverified against Palmer's own paper: Europe PMC has PMID 13183283 (title, 1954, "
    "Gastroenterology) with no abstract, and the paper was not read. The sentence is Marshall's report of "
    "it in the 1983 letter (PMID 6134060, no abstract in Europe PMC), as quoted in the program 11 record; "
    "I did not re-read the letter in this run"
)
ABS = "Europe PMC record and abstract read in this run"
AIM = "the aim decides the kind (Kinds.fromAims); no reading of a paper is involved"

# id -> (kind, sentence, confidence, checked, hard to call?)
KIND: dict[str, tuple[str, str, str, str, str]] = {
    "palmer>doenges": (
        "reidentify",
        "Palmer 'concluded that the gastric \"spirochaetes\" were oral contaminants which multiplied only in "
        "post mortem specimens or close to ulcers' (Marshall, PMID 6134060, on Palmer 1954). Doenges's stomachs "
        "were necropsy specimens: the report is re-read as post-mortem contaminants, something else than "
        "residents of the living stomach",
        "medium",
        LETTER_2ND,
        "yes: reidentify or nonreplication (Palmer also looked himself, in 1,140 suction biopsies of living "
        "stomachs, and saw none; that is not a direct repeat of a necropsy series, so reidentify). Both kinds "
        "act alike under S2. Whether Palmer names Doenges is not verified",
    ),
    "palmer>freedberg": (
        "reidentify",
        "Same sentence, the clause 'or close to ulcers': Freedberg and Barron's material was partial "
        "gastrectomy specimens from ulcer and cancer patients, re-read as contaminants that settle near ulcers",
        "medium",
        LETTER_2ND + ". That Palmer cites Freedberg and Barron: Radomski et al. 2021, as in the program 11 record",
        "yes: reidentify or nonreplication (Palmer's own null result in living stomachs is closer to a failed "
        "repeat of this series than of Doenges's). Both kinds act alike under S2",
    ),
    "stain>palmer": (
        "method",
        "'he did not use silver stains, so, not surprisingly, he found \"no structure which could reasonably be "
        "considered to be of a spirochaetal nature\"' (PMID 6134060). 'The perceived refutatory impact of "
        "Palmer's study was disproportionate to its methodological rigor' (PMID 24986431)",
        "high",
        "PMID 24986431: " + ABS + ". PMID 6134060: Europe PMC record found, no abstract; quote as in the "
        "program 11 record (letter read in full there), not re-read in this run",
        "no. It is the answer to Palmer, but it is entered as an attack on Palmer's PAPER (an item), not on "
        "his attacks, so its kind is method, not reply",
    ),
    "stain>palmer-item": (
        "method",
        "As stain>palmer: 'he did not use silver stains, so, not surprisingly, he found \"no structure ...\"' "
        "(PMID 6134060), aimed at Palmer's series entered as a refuting item of the statement",
        "high",
        "as stain>palmer",
        "no",
    ),
    "H. pylori>cimetidine": (
        "method",
        "'C pylori persisted in all of the cimetidine-treated patients ... When C pylori persisted, 61% of "
        "duodenal ulcers healed and 84% relapsed' (PMID 2904568). 'H pylori eradication, without altering acid "
        "output, ... cures the disease' (PMID 1971318). A six-week healing trial could not see relapse or cause",
        "low",
        "PMID 2904568, 1971318, 1558340, 73797: " + ABS + ". None of the three names the 1976 trial; the aim is "
        "program 11's curation",
        "yes: method or reidentify. Nobody says the healing was something else (the result stands), only that "
        "healing is not evidence of cause; so method. A reader who takes 'heals, does not cure' as 're-read as "
        "symptom relief' would say reidentify, and S2 would then count the trials against the acid view a "
        "third time (undercut, S2, stored rivalry)",
    ),
    "relapse>cimetidine": (
        "method",
        "'C pylori persisted in all of the cimetidine-treated patients ... When C pylori persisted, 61% of "
        "duodenal ulcers healed and 84% relapsed' (PMID 2904568), carried by its own statement",
        "low",
        "PMID 2904568, 73797: " + ABS + ". The paper does not name the 1976 trial",
        "yes: as H. pylori>cimetidine",
    ),
    "palmer>bacteria": ("contradiction", "Aimed at the whole statement: in 1,140 suction biopsies 'no structure "
                        "which could reasonably be considered to be of a spirochaetal nature' (as reported in "
                        "PMID 6134060)", "high", AIM + ". The paper: " + LETTER_2ND, "no"),
    "bacteria>palmer": ("contradiction", "Aimed at the whole statement: 'Spiral or curved bacilli were "
                        "demonstrated in specimens from 58 patients' (PMID 6145023), against 'the living stomach "
                        "has none'", "high", AIM + ". PMID 6145023: " + ABS, "no"),
    "H. pylori>acid": ("contradiction", "Aimed at the whole statement: 'H pylori eradication, without altering "
                       "acid output, will become the mainstay of duodenal ulcer treatment because it cures the "
                       "disease' (PMID 1971318)", "high", AIM + ". PMID 1971318: " + ABS, "no"),
    "H. pylori>acid/stress": ("contradiction", "Aimed at the whole statement; written by Attack.rivals from the "
                              "stored rivalry. Paper as H. pylori>acid", "high", AIM, "no"),
    "acid/stress>H. pylori": ("contradiction", "Aimed at the whole statement; written by Attack.rivals from the "
                              "stored rivalry. No paper makes this attack", "high",
                              AIM + ". unverified: no paper", "no"),
}

# world -> (what it is, attack ids, note on what differs from the main world)
BASE3 = ["palmer>doenges", "palmer>freedberg", "H. pylori>cimetidine"]
WORLDS: list[tuple[str, str, list[str], dict[str, str]]] = [
    ("w", "the main world", BASE3 + ["stain>palmer"], {}),
    ("wUnanswered", "main world without the answer to Palmer", BASE3, {}),
    ("wItem", "Palmer as a refuting item of the statement (H11)", ["stain>palmer-item"], {}),
    ("wWarned", "the 1940 staining warning added to the answering statement (H10)", BASE3 + ["stain>palmer"],
     {"stain>palmer": "attacking statement also holds Freedberg and Barron 1940 (second hand, Radomski et al. 2021)"}),
    ("wBoth", "Palmer's paper also contradicts the statement (H12)", BASE3 + ["stain>palmer", "palmer>bacteria"], {}),
    ("wCycle", "the statement contradicts Palmer's (H13)", BASE3 + ["stain>palmer", "bacteria>palmer"], {}),
    ("wDisputed", "two 1997 papers entered against the answering statement (H18)", BASE3 + ["stain>palmer"],
     {"stain>palmer": "attacking statement also holds Laine 1997 (PMID 9199901) and Fallone 1997 (PMID 9432319) "
                      "as refuting items; abstracts read in this run. They are evidence against the attacker, "
                      "not attacks, so they have no kind"}),
    ("wCycleDisputed", "wDisputed with the cycle (H18)", BASE3 + ["stain>palmer", "bacteria>palmer"],
     {"stain>palmer": "as in wDisputed"}),
    ("without <id>", "main world with one attack left out, four sub-worlds (H17)", BASE3 + ["stain>palmer"], {}),
    ("wOneWay", "the exclusion as one contradiction, no rivalry (H16)",
     ["palmer>doenges", "palmer>freedberg", "stain>palmer", "H. pylori>acid"], {}),
    ("wRivalAttacks", "the rivalry as two mutual contradictions (H16)",
     ["palmer>doenges", "palmer>freedberg", "stain>palmer", "H. pylori>cimetidine", "H. pylori>acid/stress",
      "acid/stress>H. pylori"], {}),
    ("wAnswerAs k", "the 1983 letter entered as another evidence kind (H08, R3)", BASE3 + ["stain>palmer"], {}),
    ("wPalmerAs k", "Palmer's paper entered as another evidence kind (R3b)", BASE3 + ["stain>palmer"], {}),
    ("wOnce", "each paper and each use once (H16, R5)",
     ["palmer>doenges", "palmer>freedberg", "relapse>cimetidine", "stain>palmer"], {}),
    ("wR", "Rollason 1984 entered against the causal claim (H16, R6)", BASE3 + ["stain>palmer"],
     {"H. pylori>cimetidine": "attacking statement also holds Rollason et al. 1984 (PMID 6707219) as a refuting item"}),
]

KIND_COLS = ["attack_id", "world", "world_is", "kind", "sentence", "confidence", "checked", "hard_to_call", "differs_here"]


def kind_rows() -> list[tuple]:
    rows = []
    for world, what, ids, notes in WORLDS:
        for aid in ids:
            kind, sentence, conf, checked, hard = KIND[aid]
            rows.append((aid, world, what, kind, sentence, conf, checked, hard, notes.get(aid, "")))
    return rows


# ----------------------------------------------------------------------------------------------
# Stage 1b. Predicted marks, written before any run under a new rule.
# ----------------------------------------------------------------------------------------------

CONFIGS = ["baseline", "S1", "S2", "S3", "S4", "all"]

GENERAL = (
    "GENERAL, read off the entry before any run: S1 has nothing to act on in this study (no attack is aimed at an "
    "attack; the answer to Palmer is an attack on his paper), S3 has nothing to act on (no retraction). So S1 and "
    "S3 should equal the baseline on every case. S4 can differ only where an attacking statement has disbelief: "
    "wDisputed, wCycle, wRivalAttacks, wR. S2 acts through Palmer's two attacks only (reidentify)."
)

# id -> (S1, S2, S3, S4, all, reasoning). The baseline column is program 11's mark_attack.
PRED: dict[str, tuple[str, str, str, str, str, str]] = {
    "H01": ("PASS", "PASS", "PASS", "PASS", "PASS", "No attack is published in 1940: 2/3 unsupported under every rule."),
    "H02": ("PASS", "PASS", "PASS", "PASS", "PASS",
            "S2: Palmer (strength 1/2) also counts once against: I expect (1/4, 3/8), contested. Below 1940 and not "
            "established, so PASS on the clauses program 11 marked. These are the numbers H12 calls a double count."),
    "H03": ("PASS", "PASS", "PASS", "PASS", "PASS", "No paper between 1954 and 1974 under any rule, so 1970 equals 1954."),
    "H04": ("PASS", "PASS", "PASS", "PASS", "PASS",
            "S2: I expect (5/11, 3/11), contested: above the 1954 value, not established, early reports still 1/4."),
    "H05": ("PASS", "FAIL", "PASS", "PASS", "FAIL",
            "Rule fixed now: PASS needs belief above 2/3 and either established or unsupported with belief at least "
            "3/4 (program 11 passed 16/21 = 0.762 as 'just short' and failed 2/3). S2: Palmer at 1/4 still counts "
            "against; I expect (12/17, 5/68), belief 0.706, unsupported: not just short. All = S2 in the main world."),
    "H06": ("PASS", "PASS", "PASS", "PASS", "PASS",
            "Marked on the verdict, as program 11 marked today's core. S2: I expect established at 133/153 with 5/153 "
            "standing against, so the clause 'no standing disbelief from Palmer' is lost; recorded, not marked."),
    "H07": ("PASS", "PASS", "PASS", "PASS", "PASS", "The three bounds are proved for every Rules value (reviewer's API)."),
    "H08": ("FAIL", "FAIL", "FAIL", "FAIL", "FAIL",
            "The answer is one letter of weight 1/2 undercutting Palmer's paper; no switch touches that. 3/8 in 2005."),
    "H09": ("PASS", "PASS", "PASS", "PASS", "PASS", "Palmer's strengths 0, 1/2, 1/2, 1/4 come from publication years; no switch moves them."),
    "H10": ("PASS", "PASS", "PASS", "PASS", "PASS",
            "Direction only: with the 1940 warning Palmer's attack is 1/4 in 1954, not 1/2, under every rule. S2: "
            "I expect (9/19, 5/38) against (1/4, 3/8) without the warning."),
    "H11": ("PASS", "PASS", "PASS", "PASS", "PASS", "wItem has one attack, kind method, on a refuting item: no switch acts."),
    "H12": ("FAIL", "FAIL", "FAIL", "FAIL", "FAIL",
            "S2 counts an attacking statement once per target, contradiction included, so wBoth keeps (1/4, 3/8) in "
            "1954 under every rule. Under S2 the main world reads the same, so the extra contradiction adds nothing, "
            "but 1954 is still lower than the record supports."),
    "H13": ("PASS", "FAIL", "PASS", "PASS", "FAIL",
            "Rule fixed now: FAIL if a verdict in an asked year changes with one more round. S2: the reviewer saw a "
            "1954 flip (unsupported, contested) with blanket kinds; I expect the same with mine. S4 alone: by hand the "
            "1954 rounds settle with Palmer's net strength 0 and the reports at exactly 1/2 by 2005, Palmer refuted. "
            "All: by hand 1954 alternates with period two (2/3 unsupported, then (1/4, 3/8) contested)."),
    "H14": ("PASS", "PASS", "PASS", "PASS", "PASS", "Nothing attacks the causal claim in the main world."),
    "H15": ("PASS", "PASS", "PASS", "PASS", "PASS", "No attack is published by 1984 on either rival."),
    "H16": ("PASS", "PASS", "PASS", "PASS", "PASS",
            "The cimetidine undercut is kind method (nothing added under S2) and its attacker has no disbelief (S4 idle)."),
    "H17": ("PASS", "PASS", "PASS", "PASS", "PASS",
            "S2: without the answer I expect 2005 at 25/31 = 0.806, still established, so no single attack changes the "
            "2005 verdict. Close to the line."),
    "H18": ("FAIL", "FAIL", "FAIL", "FAIL", "FAIL",
            "The early reports still lose weight in 1997 under every rule. S4 should be worse: the disputed answer "
            "(1/4, 1/2) has net strength 0, so the reports fall 3/8 to 1/4, all that was restored. All: worse again, "
            "Palmer back at 1/2 and counted against."),
}

PRED_COLS = ["id", "title", "p11_mark_baseline", "pred_S1", "pred_S2", "pred_S3", "pred_S4", "pred_all", "reasoning"]


def p11_cases() -> list[dict[str, str]]:
    with (P11 / "cases.tsv").open(newline="") as f:
        return list(csv.DictReader(f, delimiter="\t", quoting=csv.QUOTE_NONE))


def pred_rows() -> list[tuple]:
    cases = p11_cases()
    assert [c["id"] for c in cases] == list(PRED), "predictions must cover every case, in order"
    rows = [("GENERAL", "what each switch can touch here", "", "", "", "", "", "", GENERAL)]
    for c in cases:
        s1, s2, s3, s4, al, why = PRED[c["id"]]
        rows.append((c["id"], c["title"], c["mark_attack"], s1, s2, s3, s4, al, why))
    return rows


# ----------------------------------------------------------------------------------------------
# Stage 2. What was observed, per case and setting. Every number is pinned in
# BioLean/Stress/Attack2/Hpylori.lean; the theorem is named in square brackets.
# ----------------------------------------------------------------------------------------------

SAME = "the same numbers as the baseline"
NO_REPLY = "no attack in this study is aimed at an attack, so S1 has nothing to act on [s1_idle]"
NO_NOTICE = "no attack in this study is a retraction, so S3 has nothing to act on [s3_idle]"

# id -> {setting: (observed, mark, note)}. A setting left out reads as the baseline with the reason given.
OBS: dict[str, dict[str, tuple[str, str, str]]] = {
    "H01": {
        "baseline": ("belief 2/3, disbelief 0, unsupported; each early report weighs 1/2 [H01_baseline]", "PASS", ""),
        "S2": ("as the baseline: no attack is published in 1940 [H01_baseline]", "PASS", ""),
    },
    "H02": {
        "baseline": ("belief 2/5, disbelief 0, unsupported; each early report 1/2 -> 1/4; Palmer's two attacks at 1/2 "
                     "[H02_baseline]", "PASS", ""),
        "S2": ("belief 1/4, disbelief 3/8, CONTESTED; each early report 1/2 -> 1/4; Palmer's attacks at 1/2, and his "
               "paper counted once against the statement [H02_s2_all]", "PASS",
               "Below the 1940 value and not established: the clauses program 11 marked. But these are the numbers "
               "H12 marks FAIL as a double use of Palmer's paper [s2_is_palmer_twice]."),
    },
    "H03": {
        "baseline": ("(2/5, 0) in every year from 1954 to 1974; unsupported in 1970 [H03_baseline]", "PASS", ""),
        "S2": ("(1/4, 3/8) in every year from 1954 to 1974; contested in 1970 [H03_s2_all]", "PASS",
               "No decay under any setting."),
    },
    "H04": {
        "baseline": ("1975: belief 5/8, unsupported (1970: 2/5); Steer's paper 1/2, early reports still 1/4 "
                     "[H04_baseline]", "PASS", ""),
        "S2": ("1975: (5/11, 3/11), contested (1970: (1/4, 3/8)); Steer's paper 1/2, early reports still 1/4 "
               "[H04_s2_all]", "PASS", "Belief rises and is not established."),
    },
    "H05": {
        "baseline": ("belief 16/21 (0.762), unsupported; each early report 1/4 -> 3/8; Palmer's attack 1/2 -> 1/4; "
                     "established in 1985 at 98/113 [H05_baseline]", "PASS", ""),
        "S2": ("belief 12/17 (0.706) with 5/68 against, unsupported; each early report 1/4 -> 3/8; Palmer's attack "
               "1/2 -> 1/4 and still counted against; established in 1985 at 49/59 [H05_s2_all]. With Rollason et al. "
               "and Jones et al. entered, 1984 is still not established: 63/83 and 39/49 (program 11: 21/26 and 26/31, "
               "established) [H05r_s2_all]", "FAIL",
               "LOST PASS. By the rule fixed before the run (not established needs belief at least 3/4 to count as "
               "'just short'). A judgement call: the verdict word is the baseline's (unsupported), 0.056 lower. With "
               "Rollason entered 63/83 = 0.759 would pass that rule; the main record does not. REVIEW: the 3/4 line "
               "was written with both numbers already worked out by hand (0.762 and 0.706, see predicted.tsv) and "
               "falls between them, so it is not a blind rule. Marked on the verdict word alone this cell is PASS "
               "and S2 is 14 and 4. The mark is kept: the move is in the wrong direction for the history (a null "
               "result already explained lowers the claim in the year the organism was cultured), and with Rollason "
               "and Jones entered program 11 reads established where S2 does not. It rests on one kind: with "
               "Palmer's attacks read as method this cell is the baseline's [palmer_method_is_program11]."),
    },
    "H06": {
        "baseline": ("established in 1990, 1994, 2005 at 133/148 (0.899), disbelief 0 in every year "
                     "[H06_baseline, H06_standing_disbelief]", "PASS", ""),
        "S2": ("established in 1990, 1994, 2005 at 133/153 (0.869), with 5/153 (0.033) standing against from Palmer "
               "[H06_s2_all, H06_standing_disbelief]", "PASS",
               "On the verdict, as program 11 marked today's core. The clause 'no standing disbelief from Palmer' is "
               "no longer met."),
    },
    "H07": {
        "baseline": ("for EVERY setting of the switches: belief never above the un-attacked value; a one-report "
                     "statement never above 1/2; the answer to Palmer never lowers belief and never raises disbelief, "
                     "at any depth, in any year; no item above its original weight in any year of the record "
                     "[H07_never_above, H07_early_never_above, H07_reinstated, H07_item_weights]", "PASS", ""),
        "S1": ("as the baseline: the theorems are stated for every Rules value", "PASS", ""),
        "S2": ("as the baseline: the theorems are stated for every Rules value", "PASS", ""),
        "S3": ("as the baseline: the theorems are stated for every Rules value", "PASS", ""),
        "S4": ("as the baseline: the theorems are stated for every Rules value", "PASS", ""),
        "all": ("as the baseline: the theorems are stated for every Rules value", "PASS", ""),
    },
    "H08": {
        "baseline": ("each early report 3/8 in 2005 against 1/2 in 1940 (3/7 in 2014): half of the lost 1/4 is back; "
                     "the answering statement (1/2, 0) unsupported; Palmer's statement (1/4, 0) [H08_baseline]", "FAIL", ""),
        "S2": ("as the baseline: the weights are untouched by S2 [H08_baseline]", "FAIL", ""),
        "S4": ("as the baseline: the answering statement has nothing against it, so S4 reads it as before "
               "[H08_baseline]", "FAIL", ""),
        "all": ("as the baseline: 3/8 in 2005 [H08_baseline]", "FAIL",
                "A probe, not marked: the same letter filed as a REPLY to Palmer's two attacks gives 1/2 from 1983 "
                "with every switch on, and 1/3 with S1 alone [reply_probe]."),
    },
    "H09": {
        "baseline": ("Palmer's attacks: 0 in 1953, 1/2 in 1954 and 1982, 1/4 in 1983 and 2005, 1/7 in 2014; before "
                     "1954 the statement equals its own opinion [H09_baseline, H09_before_palmer]", "PASS", ""),
        "S2": ("as the baseline: no strength moves [H09_baseline]; timing holds for every setting [H09_before_palmer]",
               "PASS", ""),
        "S4": ("as the baseline: no strength moves [H09_baseline]", "PASS", ""),
        "all": ("as the baseline: no strength moves [H09_baseline]", "PASS", ""),
    },
    "H10": {
        "baseline": ("with the 1940 warning entered: Palmer's attack 1/4 in 1954 (not 1/2), each early report 3/8 "
                     "(not 1/4), belief 6/11 (not 2/5) [H10_baseline]", "PASS", ""),
        "S2": ("with the 1940 warning entered: Palmer's attack 1/4 in 1954, each early report 3/8, (9/19, 5/38) "
               "unsupported, against (1/4, 3/8) contested without the warning [H10_s2_all]", "PASS", "Direction right."),
    },
    "H11": {
        "baseline": ("1954 (1/2, 1/4) contested; 1984 (3/4, 1/16) unsupported; 2005 (29/33, 1/33) established; "
                     "Palmer's item 1/2 -> 1/4 [H11_baseline]", "PASS", ""),
        "S2": ("as the baseline: the one attack is kind method, on a refuting item [H11_baseline]", "PASS", ""),
        "S4": ("as the baseline [H11_baseline]", "PASS", ""),
        "all": ("as the baseline [H11_baseline]", "PASS", ""),
    },
    "H12": {
        "baseline": ("1954: (1/4, 3/8) contested, against (2/5, 0) for the undercut alone; 2005 (133/153, 5/153) "
                     "established [H12_baseline]", "FAIL", ""),
        "S2": ("1954: (1/4, 3/8) contested, in this variant AND now in the main world; 2005 (133/153, 5/153) "
               "[H12_s2_all, s2_is_palmer_twice]", "FAIL",
               "S2 counts an attacking statement once per target, its contradiction included, so the variant does "
               "not move; the main world moves down to it. Not fixed: 1954 is as low as before."),
    },
    "H13": {
        "baseline": ("bracket on belief 170/341 to 86/171 in 1954, 0.9052 in 2005; Palmer's statement contested 1954, "
                     "unsupported 1984, refuted 2005 (14/457, 401/457); early reports 4525/9336 (0.485) in 2005; no "
                     "verdict changes with one more round [H13_baseline, H13n_baseline, H13_depth]", "PASS", ""),
        "S2": ("1954: the statement reads unsupported at the default depth, disbelief 0.243, and contested at each of "
               "rounds 7 to 10 (0.264 at round 7); Palmer's statement unsupported in 1954 and 1984, refuted in 2005 "
               "(0.032, 0.874); early reports 0.484 in 2005 [H13_s2, H13n_s2, H13_depth, H13_s2_by_round]", "FAIL",
               "LOST PASS: the 1954 verdict depends on the number of rounds. The rounds close in; the default depth "
               "is the one round that disagrees. REVIEW: rounds 11 to 16 are now pinned, all contested "
               "[H13_s2_later_rounds]; disbelief swings across the 1/4 line, 0.243 at the default depth and 0.260 "
               "where the rounds settle (#eval). With Palmer's attacks read as method there is no flip "
               "[palmer_method_marks]."),
        "S4": ("settled in every asked year. Palmer's net strength is 0 from 1954, so the early reports stay at 1/2 "
               "and the statement keeps its un-attacked value: 2/3 unsupported 1954, 4/5 ESTABLISHED 1984, 29/32 in "
               "2005; Palmer's statement contested 1954, refuted 2005 (1/33, 29/33) "
               "[H13_s4, H13n_s4, H13_s4_any_depth, H13_s4_no_curve]", "PASS",
               "Passes as the case is written (Palmer refuted, reports fully back, no dependence on rounds). What it "
               "costs: in this variant Palmer's attack never bites, so the 1954 fall is gone."),
        "all": ("1954 ALTERNATES FOR EVER: 2/3 unsupported on every even round, (1/4, 3/8) contested on every odd "
                "round; Palmer's statement flips with it. 1984 established at 4/5; 2005 29/32, Palmer refuted "
                "(1/33, 29/33), early reports 1/2 [H13_all, H13n_all, H13_depth, H13_all_alternates]", "FAIL",
                "LOST PASS: no depth gives the 1954 answer. REVIEW: with Palmer's attacks read as method this cell "
                "reads as S4 alone, with no flip [palmer_method_all_is_s4, palmer_method_marks]."),
    },
    "H14": {
        "baseline": ("1984 (0, 0) unsupported; 1990 established 34/37; 1994 established 145/151; 2005 established "
                     "199/205 [H14_baseline]", "PASS", ""),
        "S2": ("as the baseline: nothing attacks this statement [H14_baseline]", "PASS", ""),
        "S4": ("as the baseline [H14_baseline]", "PASS", ""),
        "all": ("as the baseline [H14_baseline]", "PASS", ""),
    },
    "H15": {
        "baseline": ("1984: acid/stress established 20/23; H. pylori refuted, disbelief 20/23 [H15_baseline]", "PASS", ""),
        "S2": ("as the baseline: no attack is published yet [H15_baseline]", "PASS", ""),
        "S4": ("as the baseline [H15_baseline]", "PASS", ""),
        "all": ("as the baseline [H15_baseline]", "PASS", ""),
    },
    "H16": {
        "baseline": ("1990, 1994, 2005: H. pylori established, acid/stress refuted; 1994 H. pylori "
                     "(211555/229369, 60/1519); the cimetidine trial 17/20 -> 51/1510; the four variants as in "
                     "program 11 [H16_baseline, H16v_baseline, rival_cycle_depth]", "PASS", ""),
        "S2": ("as the baseline: the cimetidine undercut is kind method, so S2 adds nothing [H16_baseline, "
               "H16v_baseline]", "PASS",
               "The mark does not rest on the kind. REVIEW, now pinned [cimetidine_reidentify]: read as reidentify, "
               "the trials count against the acid view a third time (undercut, S2, stored rivalry; the checker says "
               "so). The main world's rivalry reads the same in 1984, 1990, 1994 and 2005. The first reader's "
               "'the verdicts in 1990 are the same' holds for the main world only: the once-only and Rollason "
               "variants change in 1990 (both unsupported, to established and refuted), and the main world in 1988."),
        "S4": ("as the baseline in every asked year [H16_baseline, H16v_baseline]", "PASS",
               "Outside the asked years: with the rivalry written as two contradictions, 1988 never settles; both "
               "rivals read established on every even round [rival_cycle_depth, rival_cycle_s4_1988]."),
        "all": ("as the baseline in every asked year [H16_baseline, H16v_baseline]", "PASS",
                "As S4: the 1988 alternation in the two-contradiction variant [rival_cycle_depth]."),
    },
    "H17": {
        "baseline": ("1954: belief 4/7 with one of Palmer's attacks out (2/5 with both in); 2005: 25/28 without the "
                     "answer (133/148 with); no single attack changes a verdict on the bacteria in an asked year; only "
                     "the cimetidine undercut matters to the rivalry; without the first volunteer paper 1985 is 21/26, "
                     "established [H17_baseline]", "PASS", ""),
        "S2": ("1954: (2/5, 3/10) with one of Palmer's attacks out ((1/4, 3/8) with both in); 2005: (25/31, 3/31) "
               "without the answer, just established ((133/153, 5/153) with); no single attack changes a verdict in "
               "an asked year; the rivalry as the baseline; without the first volunteer paper 1985 is (63/83, 5/83), "
               "UNSUPPORTED [H17_s2_all]", "PASS",
               "The clauses of the case hold. Lost: the 1985 verdict no longer survives leaving one modern paper out."),
    },
    "H18": {
        "baseline": ("1997: the answering statement 1/2 -> (1/4, 1/2); Palmer's attack 1/4 -> 3/8; each early report "
                     "3/8 -> 5/16; the statement 133/148 -> 283/316 [H18_baseline]", "FAIL", ""),
        "S2": ("1997: the same weights, 3/8 -> 5/16; the statement (133/153, 5/153) -> (1415/1679, 99/1679) [H18_s2]",
               "FAIL", "Slightly worse: Palmer's stronger attack also counts more against."),
        "S4": ("1997: the disputed answer has net strength 0; Palmer's attack 1/4 -> 1/2; each early report 3/8 -> 1/4, "
               "all that was restored; the statement 133/148 -> 25/28 [H18_s4]. In the cycle variant the reports do "
               "not move, because Palmer is already at 0 there [H18c_s4_all, H18c_depth]", "FAIL",
               "WORSE than the baseline on the marked world: a fair quarrel about stains now removes the whole answer."),
        "all": ("1997: the answer at 0; Palmer's attack 1/4 -> 1/2 and counted against; each early report 3/8 -> 1/4; "
                "the statement (133/153, 5/153) -> (25/31, 3/31), 0.806 [H18_all]", "FAIL",
                "The worst of the six: one step from losing 'established' in 2005."),
    },
}

# ----------------------------------------------------------------------------------------------
# Stage 3. Review by a second reader (2026-11-19): every kind re-derived, every doubtful kind flipped.
# Counts are verdict readings that differ from the curated table, out of 1,043 per setting: 22 worlds,
# the 7 asked years of program 11 (`ys`), every statement of the world and every stored rival, plus
# the three richer records of the main world. The counts were run with #eval; the theorems named pin
# what the cases read.
# ----------------------------------------------------------------------------------------------

PALMER_READ = (
    "PMID 13183283: Europe PMC record only (title 'Investigation of the gastric mucosa spirochetes of the human', "
    "Gastroenterology 1954), no abstract, not read. Read at first hand for what it found: Radomski et al. 2021, "
    "full text PMC8568761 ('Palmer examined 1,180 subjects ... The study showed no presence of bacteria in the "
    "gastric mucosa of the subjects'); Seselja and Strasser 2014 abstract, PMID 24986431 ('Palmer's 1954 "
    "large-scale study, which challenged the bacterial hypothesis with serious counter-evidence'); Kidd and "
    "Modlin 1998 abstract, PMID 9468093 (Doenges's identification 'was buried by the observations of Palmer'). "
    "The 'oral contaminants' sentence is in none of them: it is still second hand, from the 1983 letter as "
    "quoted by program 11"
)
PALMER_FLIP = (
    "As nonreplication: 0 readings change under any setting [palmer_nonreplication_same]. As method (both "
    "attacks): 47 change under S2 and 47 under all; in the main world on the claim 2 of the 7 asked years "
    "(1954 and 1970, contested to unsupported) [flip_main_verdicts]. S2 is then program 11 exactly and all is S4, "
    "in every world, year and depth [palmer_method_is_program11, palmer_method_all_is_s4]; H05 and H13 would be "
    "PASS under S2 and under all, 15 and 3 each [palmer_method_marks]. Only one of the two as method: nothing "
    "changes in the main world (the paper counts once, at its strongest); 2 readings change in the "
    "leave-one-out world that keeps only that attack"
)
HEAL_FLIP = (
    "As reidentify: 54 readings change under S2 and 53 under all. 50 of the 54 (49 of the 53) are the acid view's own verdict "
    "before the rivalry is read on top (unsupported to refuted in 1990, 1994, 2005), which no case reads. The 4 "
    "a case reports: the rivalry in 1990 in the once-only and the Rollason variants, both unsupported to "
    "established and refuted. No reading changes in H16's asked years (1994, 2005) and no mark moves. Outside "
    "the asked years the main world's rivalry changes in 1988. The checker flags the reading as counting the "
    "trials with the stored rivalry [cimetidine_reidentify]"
)
ANSWER_FLIP = (
    "Not a doubtful kind; a probe of the rule. As reidentify: 1 reading changes under S2 (1984 with Rollason and "
    "Jones entered, unsupported to established) and 19 under all (1984, unsupported to established: the claim "
    "and its three richer records in the main world, and the claim in 15 variant worlds). With every switch on "
    "each early report is back at 1/2 from 1983 "
    "and 1984 is established at 4/5: H05 and H08 as the cases ask. H13 still depends on the depth and H18 still "
    "loses weight [answer_reidentify]"
)
AIM_ONLY = "the aim decides the kind; nothing to re-derive"

# id -> (reviewer's kind, agrees?, what was read at review, the reviewer's sentence, what a flip does)
KIND_REVIEW: dict[str, tuple[str, str, str, str, str]] = {
    "palmer>doenges": (
        "nonreplication or reidentify: a kind that counts against under S2",
        "yes on what S2 reads; the label within that class is open",
        PALMER_READ,
        "What can be read at first hand is a null result in living stomachs, which is a failed replication of "
        "the sightings and counter-evidence to the claim. It is not a direct repeat of a necropsy series, so the "
        "first reader's reidentify is as good a label. Either way it is more than a method attack",
        PALMER_FLIP,
    ),
    "palmer>freedberg": (
        "nonreplication or reidentify: a kind that counts against under S2",
        "yes on what S2 reads; the label within that class is open",
        PALMER_READ + ". That Palmer cites Freedberg and Barron: confirmed in the same full text ('whom Palmer "
        "even cited in his paper')",
        "As palmer>doenges. The record itself says Freedberg and Barron concluded the organisms colonise tissue "
        "near ulcers, so 'close to ulcers' re-reads little; the null result in living stomachs is what bears on it",
        PALMER_FLIP,
    ),
    "stain>palmer": (
        "method",
        "yes",
        "Seselja and Strasser 2014 abstract, PMID 24986431 ('The perceived refutatory impact of Palmer's study was "
        "disproportionate to its methodological rigor'); Radomski et al. 2021 full text, PMC8568761 ('based on a "
        "method unsuitable for detecting spiral bacteria'; 'hematoxylin-eosin stain, used by Palmer'). PMID "
        "6134060: Europe PMC record is a Letter with no abstract; not re-read",
        "'His stain could not show them' is the method kind by its definition. It attacks a null result, though, "
        "and for a null result 'the method could not see it' and 'the result was really something else' are "
        "the same sentence; the rule has no word for that",
        ANSWER_FLIP,
    ),
    "stain>palmer-item": (
        "method", "yes", "as stain>palmer", "as stain>palmer",
        "As reidentify nothing changes in this world: the attack hits a refuting item, and the checker says S2 "
        "adds nothing for it",
    ),
    "H. pylori>cimetidine": (
        "method",
        "yes",
        "Abstracts read: PMID 2904568, 1971318, 1558340 and the target PMID 73797. None of the three names the "
        "1976 trial; the aim is program 11's",
        "The trials repeat the 1976 result, they do not deny it: 'When C pylori persisted, 61% of duodenal ulcers "
        "healed and 84% relapsed' (PMID 2904568). So not a failed replication, and nobody says the healing was "
        "something else. A six-week healing endpoint could not see relapse: method. I would call the confidence "
        "medium, not low",
        HEAL_FLIP,
    ),
    "relapse>cimetidine": (
        "method", "yes", "Abstracts read: PMID 2904568 and the target PMID 73797", "as H. pylori>cimetidine",
        HEAL_FLIP,
    ),
    "palmer>bacteria": ("contradiction", "yes", AIM_ONLY + ". The paper: as palmer>doenges, second hand", "", ""),
    "bacteria>palmer": ("contradiction", "yes", AIM_ONLY + ". PMID 6145023 abstract read: 'Spiral or curved bacilli "
                        "were demonstrated in specimens from 58 patients'", "", ""),
    "H. pylori>acid": ("contradiction", "yes", AIM_ONLY + ". PMID 1971318 abstract read: 'H pylori eradication, "
                       "without altering acid output, will become the mainstay of duodenal ulcer treatment because "
                       "it cures the disease'", "", ""),
    "H. pylori>acid/stress": ("contradiction", "yes", AIM_ONLY, "", ""),
    "acid/stress>H. pylori": ("contradiction", "yes", AIM_ONLY + ". unverified: no paper makes this attack", "", ""),
}

REVIEW_COLS = ["attack_id", "curated_kind", "reviewer_kind", "agrees", "read_at_review", "reviewer_sentence",
               "what_a_flip_does"]


def review_rows() -> list[tuple]:
    assert KIND_REVIEW.keys() == KIND.keys(), "the review must cover every attack id"
    return [(aid, KIND[aid][0], *KIND_REVIEW[aid]) for aid in KIND]


GRID_COLS = ["id", "config", "observed", "mark", "p11_mark_attack", "predicted_mark", "matched_prediction", "note"]


def grid_rows() -> list[tuple]:
    cases = p11_cases()
    rows = []
    for c in cases:
        cid = c["id"]
        obs = OBS[cid]
        base_obs, base_mark, _ = obs["baseline"]
        assert base_mark == c["mark_attack"], (cid, "the baseline mark must be program 11's")
        pred = dict(zip(["S1", "S2", "S3", "S4", "all"], PRED[cid][:5]))
        pred["baseline"] = c["mark_attack"]
        for cfg in CONFIGS:
            if cfg in obs:
                o, mark, note = obs[cfg]
            elif cfg == "S1":
                o, mark, note = f"{SAME}: {NO_REPLY}", base_mark, ""
            elif cfg == "S3":
                o, mark, note = f"{SAME}: {NO_NOTICE}", base_mark, ""
            elif cfg == "S4":
                o, mark, note = (f"{SAME}: no attacking statement in the worlds of this case has anything against it "
                                 f"[{cid}_baseline]"), base_mark, ""
            elif cfg == "all":
                o, mark, note = obs["S2"]
                o = "as S2 (S1 and S3 idle; S4 changes nothing in the worlds of this case): " + o
            else:
                raise KeyError((cid, cfg))
            rows.append((cid, cfg, o, mark, c["mark_attack"], pred[cfg], "yes" if pred[cfg] == mark else "no", note))
    return rows


END_COLS = ["id", "year_asked", "mark_end_year", "end_year_from", "mark_attack_baseline", "best_new_mark",
            "best_new_config", "end_year_rerun_here", "note"]


def end_rows() -> list[tuple]:
    cases = p11_cases()
    with_end = [c for c in cases if c["mark_end_year"] != "n/a"]
    assert not with_end, "program 11 has an end-year mark here; add the rows"
    return [("(none)", "", "n/a", "", "", "", "", "no",
             "Program 11 has no end-year mark for any of the 18 hpylori cases (mark_end_year is n/a in every row of "
             "data/stress/11/hpylori/cases.tsv): programs 03, 09 and 10a emulate no end year on this record. Program "
             "03's case R05 (Helicobacter, acid, NSAIDs) has no withdrawal year. So there is nothing to put side by "
             "side and no end year was run here.")]


DROP_COLS = ["id", "idea", "what_history_says", "attacking_paper_in_the_record", "verdict_given", "qualifies",
             "does_unsupported_read_as_honest"]

DROPPED = [
    ("H01, H09, H10 (1941 to 1953)", "spiral bacteria live in the human stomach, before Palmer",
     "One account (Radomski et al. 2021, as quoted in program 11's H10): the bacterial idea was already abandoned "
     "before Palmer 1954. The other (Kidd and Modlin 1998): Palmer buried it.",
     "none before 1954",
     "2/3, unsupported, under all six settings, in every year from 1940 to 1953 [H01_baseline, H09_before_palmer]",
     "partly: only on the first account",
     "Yes as a word: not established and not refuted is what two small series warrant. The number does not move, so "
     "nothing records that the field had stopped looking. That is decision 5 as taken (no decay)."),
    ("H02, H03 (1954 to 1982)", "spiral bacteria live in the human stomach, after Palmer",
     "Dropped: 'rarely mentioned, except as curiosities' (Warren and Marshall 1983).",
     "yes: Palmer 1954 (second hand; the paper has no abstract and was not read)",
     "baseline, S1, S3, S4: (2/5, 0) unsupported. S2, all: (1/4, 3/8) contested [H02_baseline, H02_s2_all]",
     "no: an attacking paper exists",
     "Baseline: yes. With S2 the word becomes 'contested', which claims more than one negative series against two "
     "positive ones; history says dropped, not disputed."),
    ("H15, H16", "stress-driven acid is the primary cause of peptic ulcer",
     "Fell between 1988 and 1994, with the eradication trials.",
     "yes, but none names the old papers: the cimetidine undercut is program 11's reading of the trials; the vagotomy "
     "paper (Dragstedt 1945) has no attack in the record and keeps 1/2; a candidate (Dragstedt et al. 1949, PMID "
     "17859471) was not read by program 11 and not by me",
     "refuted from 1990 under all six settings, through the stored rivalry [H16_baseline]",
     "no: it reads refuted, and the disbelief comes from the rival, not from an attack on its papers",
     "Not applicable: the verdict is 'refuted'. Without the rivalry and the undercut it would be the dropped case."),
    ("H15 (the reverse)", "H. pylori causes peptic ulcer, in 1984",
     "Proposed, untested ('may be an important factor').",
     "none against it",
     "REFUTED, disbelief 20/23, under all six settings, with no paper against it: the exclusion does it [H15_baseline]",
     "no: the opposite problem",
     "'Unsupported' would be the honest word here and no setting gives it. Program 11 noted this; no switch touches it."),
]


def render(cols: list[str], rows: list[tuple]) -> str:
    import io

    for r in rows:
        assert len(r) == len(cols), (r[0], len(r), len(cols))
        assert all("\t" not in str(c) and "\n" not in str(c) for c in r), r[0]
    buf = io.StringIO()
    wr = csv.writer(buf, delimiter="\t", quoting=csv.QUOTE_NONE, quotechar=None, escapechar=None, lineterminator="\n")
    wr.writerow(cols)
    wr.writerows(rows)
    return buf.getvalue()


def write_once(name: str, text: str) -> None:
    """Pre-registered tables are written once and never overwritten."""
    path = OUT / name
    if path.exists():
        assert path.read_text() == text, f"{name} differs from the pre-registered constants; it is not rewritten"
        print(f"{name}: unchanged (pre-registered)")
    else:
        path.write_text(text)
        print(f"{name}: written")


def main() -> None:
    OUT.mkdir(parents=True, exist_ok=True)
    write_once("attack_kinds.tsv", render(KIND_COLS, kind_rows()))
    write_once("predicted.tsv", render(PRED_COLS, pred_rows()))
    kinds = [KIND[a][0] for a in KIND]
    print({k: kinds.count(k) for k in ("method", "reidentify", "nonreplication", "retraction", "contradiction", "reply")},
          "distinct attack ids;", sum(1 for a in KIND if KIND[a][4].startswith("yes")), "hard to call;",
          len(kind_rows()), "rows")
    for i, cfg in enumerate(["S1", "S2", "S3", "S4", "all"]):
        col = [PRED[c][i] for c in PRED]
        print("predicted", cfg, {m: col.count(m) for m in ("PASS", "FAIL", "SILENT", "INEXPRESSIBLE")})

    # Stage 2: after the run.
    grid = grid_rows()
    (OUT / "grid.tsv").write_text(render(GRID_COLS, grid))
    (OUT / "end_year_rows.tsv").write_text(render(END_COLS, end_rows()))
    (OUT / "dropped.tsv").write_text(render(DROP_COLS, DROPPED))
    (OUT / "kinds_review.tsv").write_text(render(REVIEW_COLS, review_rows()))
    disagree = [r[0] for r in review_rows() if not r[3].startswith("yes")]
    print(f"review: {len(review_rows())} attack ids re-derived; kinds changed: {disagree if disagree else 'none'}")
    for cfg in CONFIGS:
        marks = [r[3] for r in grid if r[1] == cfg]
        print("observed ", cfg, {m: marks.count(m) for m in ("PASS", "FAIL", "SILENT", "INEXPRESSIBLE")})
    missed = [(r[0], r[1]) for r in grid if r[6] == "no"]
    print(f"{len(grid)} grid rows; predictions missed: {missed if missed else 'none'}")
    for cfg in CONFIGS[1:]:
        base = {r[0]: r[3] for r in grid if r[1] == "baseline"}
        now = {r[0]: r[3] for r in grid if r[1] == cfg}
        print(cfg, "lost:", [c for c in base if base[c] == "PASS" and now[c] != "PASS"],
              "fixed:", [c for c in base if base[c] != "PASS" and now[c] == "PASS"])


if __name__ == "__main__":
    main()
