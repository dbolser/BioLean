"""Program 11b, case study "rediscovery": the program 11 cases rerun under four rule switches.

Two steps, in this order.

  classify   writes data/stress/11b/rediscovery/attack_kinds.tsv (a kind for every attack in every
             world of the study, with the sentence it rests on) and predicted.tsv (the mark
             expected for every case under each switch). This is the pre-registration: it was
             run, and both files saved, before anything was evaluated under a new rule. It refuses
             to overwrite predicted.tsv.

  kinds      rewrites attack_kinds.tsv only. Added at review (2026-11-19), when one kind was
             changed (Monaghan and Corcos 1987: reidentify to method). Each row keeps the kind of
             the first version and says what the review read. predicted.tsv is never rewritten.

  grid       runs `lake env lean BioLean/Stress/Attack2/Rediscovery.lean` (or reads a saved output
             given as the argument), takes the `OBS <case> <config> <text>` lines it prints, and
             writes grid.tsv, end_year_rows.tsv and dropped.tsv. From the `FLIP` lines it writes
             kind_flips.tsv (how many verdicts change when a doubtful kind is turned), and it
             writes changed_marks.tsv (each case whose mark moves, and whether the new answer is
             right for the right reason).

Nothing here computes a belief: observed values come only from the Lean output, and the same
values are pinned as theorems in the Lean file. The "correct" column is read from
data/stress/11/rediscovery/cases.tsv and never changed.

How a mark is given. If the observed text of a case under a setting is the same as under the
baseline, the mark is program 11's `mark_attack`. If it differs, the mark is the one typed into
MARKS below, by hand, against the unchanged "correct" column, after the run. Every such mark has
a reason. A changed observation with no entry in MARKS stops the script.

usage: uv run python scripts/stress/attack2_rediscovery.py classify
       uv run python scripts/stress/attack2_rediscovery.py kinds
       uv run python scripts/stress/attack2_rediscovery.py grid [SAVED_LEAN_OUTPUT]
"""
import csv
import os
import subprocess
import sys
from collections import Counter
from pathlib import Path

ROOT = Path(__file__).resolve().parents[2]
P11 = ROOT / "data/stress/11/rediscovery"
OUT = ROOT / "data/stress/11b/rediscovery"
LEAN = "BioLean/Stress/Attack2/Rediscovery.lean"
CONFIGS = ["baseline", "S1", "S2", "S3", "S4", "all"]

# --------------------------------------------------------------------------------------------
# Step 1a. Kinds. One entry per distinct attack (id, attacking statement, aim); WORLDS says which
# worlds hold it. Judged from the attacking paper, not from what would help a verdict.
# --------------------------------------------------------------------------------------------

EPMC = "Europe PMC record and abstract read 2026-11-14; the sentence is in the abstract"
P11READ = ("not in Europe PMC (no PMID; a DOI search finds 0 records), so not re-verified in this run; "
           "the sentence is as program 11 recorded it in data/stress/11/rediscovery/attacks.tsv")

# Review, 2026-11-19. Each entry has `review`: what the second reader read and whether the kind
# stands. `first` is the kind in the first version where the review changed it.
RV_NOT_IN_EPMC = ("Not in Europe PMC (DOI and title searches find 0 records), so the paper could not be re-read; "
                  "the kind follows from the aim. ")

ATTACKS = {
    "weldon": dict(
        id="weldon", attacker="mendel-laws-not-general", aim="the statement 'particulate'", kind="contradiction",
        sentence='Weldon 1902: "I see no escape from the conclusion that they do not hold universally for the '
                 'characters of Peas which Mendel so carefully describes"',
        confidence="high", verified=P11READ + " (read in full there)",
        note="The aim fixes the kind (a whole statement), and the sentence agrees: the claim is said to be false in general.",
        review="agree. " + RV_NOT_IN_EPMC + "One caution on the aim, not the kind: the abstract of Magnello 1998 (PMID "
               "11619806, read at review) says it was Bateson who 'interpreted this as Weldon's rejection of Mendelism', "
               "and calls the claim that Pearson and Weldon rejected Mendelism a long-standing one that needs balance. "
               "Sloan 2000 (PMID 11147093, abstract read) still calls it 'attacks on Mendel's claims'."),
    "bateson": dict(
        id="bateson", attacker="weldon-objections-baseless", aim="the attack 'weldon'", kind="reply",
        sentence="Bateson 1902: \"it is evident to me that Professor Weldon's criticism is baseless and for the most "
                 'part irrelevant"',
        confidence="high", verified=P11READ + " (preface and pages 104 to 108 read there)",
        note="The aim fixes the kind (an attack), and the sentence agrees: it answers Weldon's criticism by name.",
        review="agree. " + RV_NOT_IN_EPMC + "Magnello 1998 (abstract read) confirms the direction: Bateson was "
               "'exceptionally critical of this work'."),
    "fisher": dict(
        id="fisher", attacker="mendel-data-too-good", aim="the Mendel 1866 item of 'particulate'", kind="method",
        sentence='Fisher 1936: "the data of most, if not all, of the experiments have been falsified so as to agree '
                 "closely with Mendel's expectations\"; Piegorsch 1990 (PMID 2085640) on Fisher: \"the conformity between "
                 "Mendel's reported and proposed (theoretical) ratios of segregating individuals was unusually good, "
                 "'too good' perhaps\"",
        confidence="medium",
        verified="Fisher 1936: " + P11READ + " (through the abstract of Pires & Branco 2010, itself not in Europe PMC). "
                 "Piegorsch 1990: " + EPMC + ". Edwards 1986 (PMID 3542070) has no abstract in Europe PMC: its direction "
                 "is unverified here",
        note="HARD TO CALL. It says the record of counts is not reliable evidence (biased towards the expectation). It does "
             "not say the result was really something else (Fisher held the laws to be true), it reports no failed "
             "replication, and there is no notice and no formal finding of misconduct. 'method' (the record was weak) is "
             "the nearest of the four item kinds; none of them is 'the data were adjusted'.",
        review="agree: method. Read at review: the abstract of Piegorsch 1990 (PMID 2085640: the fit was 'unusually good, "
               "\"too good\" perhaps'; a controversy over whether Mendel 'cooked' his data) and of Radick 2022 (PMID "
               "35313209: the numbers were 'in statistical terms, too good to be true'). Both describe a doubt about the "
               "record of counts. Neither says the laws are false, that the result was something else, or that a cross "
               "failed to repeat. Edwards 1986 (PMID 3542070) has no abstract and its title gives no direction. Fisher "
               "1936 and Pires & Branco 2010 are not in Europe PMC. Turned to reidentify or nonreplication, this kind "
               "decides 22 verdicts under S2 (kind_flips.tsv)."),
    "fisher@wD": dict(
        id="fisher", attacker="mendel-data-too-good (with the three replies entered on it as refuting items)",
        aim="the Mendel 1866 item of 'particulate'", kind="method",
        sentence="as 'fisher': the same three papers make the attack", confidence="medium", verified="as 'fisher'",
        note="Same attack; only where the replies are filed differs.", review="agree: as 'fisher'."),
    "fisher@wTwo": dict(
        id="fisher", attacker="mendel-data-too-good (with Weldon 1902 entered as its first paper)",
        aim="the Mendel 1866 item of 'particulate'", kind="method",
        sentence='as \'fisher\'; and Weldon 1902 on the fit of the counts: "the odds against a result as good as this or '
                 'better are 20 to 1"',
        confidence="medium", verified="as 'fisher'; Weldon 1902: " + P11READ,
        note="Same attack with one more paper. Weldon's test of fit is the same kind of finding as Fisher's.",
        review="agree: as 'fisher'. Magnello 1998 (abstract read) says Weldon 'reached the same conclusion in 1902' "
               "about the too-good fit."),
    "replies": dict(
        id="replies", attacker="mendel-no-fraud", aim="the attack 'fisher'", kind="reply",
        sentence='Fairbanks & Rytting 2001 (PMID 11353700): "(1) Are Mendel\'s data too good to be true? ... Mendel did '
                 'not fabricate his data"; Fairbanks 2022 (PMID 35414696) lists among "unfounded suppositions" that he '
                 '"falsified data to better accord with his theory"',
        confidence="high",
        verified="both: " + EPMC + ". Hartl & Fairbanks 2007 (PMID 17384156) has no abstract in Europe PMC: its "
                 "direction rests on program 11's full-text search and is unverified here",
        note="The aim fixes the kind (an attack), and the sentences agree: they answer the charge Fisher made.",
        review="agree. Both abstracts re-read at review (PMID 11353700, PMID 35414696); both sentences are there. Hartl "
               "& Fairbanks 2007 (PMID 17384156): no abstract, and the full text was not served (HTTP 500); its title, "
               "'Mud sticks: on the alleged falsification of Mendel's data', agrees in direction."),
    "replies@wB": dict(
        id="replies", attacker="mendel-no-fraud", aim="the statement 'mendel-data-too-good'", kind="contradiction",
        sentence="as 'replies': \"Mendel did not fabricate his data\"", confidence="medium", verified="as 'replies'",
        note="The aim fixes the kind (a whole statement). The fit to the paper is loose: the sentence denies fabrication; "
             "the statement attacked says the fit is closer than chance allows, which these papers do not deny.",
        review="agree: the aim fixes the kind. The loose fit noted here is real: the abstracts deny fabrication only."),
    "replies@wC": dict(
        id="replies", attacker="mendel-no-fraud", aim="the Fisher 1936 item of 'mendel-data-too-good'", kind="method",
        sentence='Fairbanks & Rytting 2001: "A synthesis of botanical and historical evidence supports our conclusions: '
                 'Mendel did not fabricate his data"; Hartl & Fairbanks 2007: the allegation "has proved to be unsupported '
                 'by convincing evidence"',
        confidence="low",
        verified="Fairbanks & Rytting 2001: " + EPMC + ". Hartl & Fairbanks 2007: no abstract in Europe PMC; the sentence "
                 "is program 11's full-text search hit, unverified here",
        note="HARD TO CALL. The abstracts deny Fisher's conclusion and do not say how. 'unsupported by convincing evidence' "
             "reads as 'the inference was weak' (method). 'reidentify' (the close fit is really something else, for "
             "example unconscious bias) is what Pires & Branco 2010 say, and they are on Fisher's side of this world.",
        review="agree: method, low. The abstract of Fairbanks & Rytting 2001 gives a conclusion and no other identity for "
               "the close fit. No case reads this world. Turned to reidentify, S2 makes Fisher's statement read "
               "contested in 2001 and 2022 (theorem replies_flip_wC); no case verdict moves."),
    "monaghan": dict(
        id="monaghan", attacker="tschermak-not-rediscoverer", aim="the Tschermak 1900 item of 'particulate'",
        kind="method", first="reidentify",
        sentence='Monaghan & Corcos 1987 (PMID 3302014): "he was not a rediscoverer of Mendelism ... His discussion of '
                 'his backcross data indicated that he had no idea of the nature of Mendelian ratios. Nowhere did he '
                 'develop the ideas of segregation and independent assortment"',
        confidence="low", verified=EPMC,
        note="HARD TO CALL. The paper says Tschermak 1900 is not what it has been taken for (a demonstration of "
             "segregation): that is 'really something else', so reidentify. It disputes no count and says nothing "
             "against the laws, so 'method' (his analysis was weak) is the other reading; both are run. Program 11's "
             "review judged the aim itself a gloss and kept this edge out of the main world; it stays out.",
        review="DISAGREE, changed to method. The abstract (re-read at review) faults his understanding: 'he did not "
               "understand Mendel', 'his use of his own concept is inconsistent and contradictory', 'he had no idea of "
               "the nature of Mendelian ratios'. It names no other thing that his 3:1 result was, and it disputes no "
               "count. 'His analysis was weak' is method. As reidentify, S2 would count a paper about Tschermak's "
               "standing against Mendel's laws, which the paper does not dispute. The note in this row is the first "
               "version's. The edge is in a variant world only, so no mark moves; 2 verdicts do (kind_flips.tsv)."),
    "murphy": dict(
        id="murphy", attacker="rous-agent-not-a-virus", aim="the statement 'rous-sarcoma-agent'", kind="contradiction",
        sentence='Sturm, Gates & Murphy 1932 (PMID 19870002): "the data for the tumor agent suggest that its inactivation '
                 'is due to the destruction of a substance having an essentially different spectral absorption, and '
                 'therefore of a different chemical character"',
        confidence="medium", verified=EPMC,
        note="HARD TO CALL. The aim fixes the kind (a whole statement, the only aim available). By what the paper says "
             "it is a re-identification of the agent (one term of the claim), not a denial that a filtrate transmits "
             "the tumour. A kind is tied to an aim, so 'reidentify' cannot be given to it.",
        review="agree: the aim fixes the kind. Abstract re-read at review (PMID 19870002); the sentence is there. The "
               "paper says the agent differs chemically from bacteria, virus and phage. It does not say the filtrate "
               "fails to transmit the tumour."),
}

WORLDS = [
    ("w1 (before the replies to Fisher)", ["weldon", "bateson", "fisher"]),
    ("w (the main world; also wA, the leave-one-out and thin-record sub-worlds, and the evidence-kind sweeps "
     "wKind, wWB, oneStep, which hold the same attacks or a subset)", ["weldon", "bateson", "fisher", "replies"]),
    ("wGloss (variant: Monaghan & Corcos 1987 entered as an undercut)",
     ["weldon", "bateson", "fisher", "replies", "monaghan"]),
    ("wB (variant: the replies contradict Fisher's statement)", ["weldon", "bateson", "fisher", "replies@wB"]),
    ("wC (variant: the replies undercut the Fisher 1936 paper)", ["weldon", "bateson", "fisher", "replies@wC"]),
    ("wD (variant: the replies are refuting items of Fisher's statement)", ["weldon", "bateson", "fisher@wD"]),
    ("wTwo (variant: Weldon 1902 entered a second time)", ["weldon", "bateson", "fisher@wTwo", "replies"]),
    ("wWord (variant, case R6: the 1932 paper against the Rous statement)", ["murphy"]),
]

# --------------------------------------------------------------------------------------------
# Step 1b. Predictions, typed before any run under a new rule. Worked by hand from the rules as
# AttackRules.lean states them. Order: S1, S2, S3, S4, all on.
# --------------------------------------------------------------------------------------------

SAME = "Nothing is aimed at the statement, so every setting gives today's core: no change."
INERT = ("S2: the only item attack in the main world is 'fisher', kind method, so S2 adds nothing. S3: no retraction. "
         "S4 alone: no attacker has anything counted against it while a reply still multiplies, so belief minus "
         "disbelief is belief. All three equal the baseline. ")

PRED = {
    "R1": (["PASS"] * 5, SAME),
    "R2": (["PASS"] * 5, SAME),
    "R3": (["PASS"] * 5, SAME),
    "R4": (["PASS"] * 5, SAME),
    "R5": (["SILENT"] * 5, SAME + " The general claim is still not a statement."),
    "R6": (["INEXPRESSIBLE"] * 5,
           "One contradiction, no reply, attacker undisputed: no switch has anything to act on. Same numbers."),
    "M1": (["PASS"] * 5, SAME),
    "M2": (["PASS"] * 5, SAME),
    "M3": (["PASS"] * 5, SAME),
    "M4": (["PASS"] * 5, SAME),
    "M5": (["SILENT"] * 5, SAME + " A dropped idea with no attacking paper: no rule about attacks can reach it."),
    "G1": (["PASS"] * 5, "Years up to 1899, before any attacking paper: every setting gives 7/10."),
    "G2": (["PASS"] * 5, "1899 and 1900, before any attacking paper: 7/10 then 28/31 under every setting."),
    "G3": (["PASS"] * 5,
           INERT + "S1: Bateson's reply adds against Weldon's statement instead of multiplying, so Weldon's strength is "
           "2/7 (was 1/5) and the laws read 20/23 in 1935, 70/83 (0.843) in 1936, 120/143 (0.839) in 1990: lower than "
           "the baseline, still established. All on: Weldon's strength is 2/7 - 3/7, floored at 0, so no disbelief: "
           "28/31, 98/111, 168/191, established."),
    "G4": (["PASS"] * 5,
           "No reply to Fisher exists before 2001 and nothing counts against his statement, so every setting gives "
           "7/10, 7/20, 7/20, 7/30."),
    "G5": (["FAIL", "PASS", "PASS", "PASS", "PASS"],
           INERT + "S1: Fisher's strength is 4/9 in 2001 and 1/3 in 2007 (baseline 4/15, 1/6), so the 1866 item reads "
           "7/18 then 7/15. That is exactly half of the lost weight back by 2007 (baseline three quarters): not 'most "
           "of the way back', so FAIL on the letter of the correct column. All on: strength 1/9 in 2001 and 0 in 2007, "
           "so the item is back at exactly 7/10 in 2007: all the way and not above, PASS."),
    "G6": (["PASS"] * 5,
           INERT + "S1: the item goes 7/15 (2007, 2009) to 2/5 (2010) to 77/170 (2022): no gain in 2010 and above the "
           "1936 level of 7/20; laws established (45/53, 115/136). All on: Fisher's strength is 0 from 2007 (3/7 - 3/7 "
           "in 2010), so the item is 7/10 in every year asked: no gain in 2010, above 7/20. PASS on the letter, though "
           "the 2010 paper then does nothing at all."),
    "G7": (["SILENT"] * 5,
           "A statement asked about directly is read from its own items and the contradictions of it. A reply is aimed "
           "at the attack, so under S1 it lands on the attack's opinion, not on Fisher's statement: the statement still "
           "reads unsupported (3/4, 0) and the replies' statement established (9/11, 0). Nothing reads contested."),
    "G8": (["PASS"] * 5,
           "As entered (aimed at nothing) no switch can move the laws or the Tschermak item in 1987: 1986 equals 1987 "
           "under every setting. (The variant with the gloss entered as an undercut, kind reidentify, is expected to "
           "do harm under S2: disbelief lands on the laws. It is not the reading that is marked.)"),
    "G9": (["FAIL"] * 5,
           INERT + "S1: with Bateson's reply left out Weldon is at full strength 1/2 as before, and the replies to "
           "Fisher now restore less, so the laws read unsupported in 1936 and 1986 and also in 2022 (about 0.797): "
           "FAIL, and worse than the baseline. All on: Bateson out still gives unsupported in 1936 and 1986; from 2007 "
           "Fisher's attack is cancelled and the laws read 14/17. FAIL."),
    "G10": (["FAIL", "FAIL", "FAIL", "FAIL", "PASS"],
            INERT + "S1: Weldon's contradiction is stronger (2/7), so with one 1900 paper out the laws read about "
            "0.780 in 1990, and unsupported already in 1936: FAIL, worse. All on: Weldon's strength is 0, so 1990 reads "
            "343/412 (0.833), established: PASS, because one polemic erased the only contradiction."),
    "G11": (["PASS", "PASS", "PASS", "PASS", "SILENT"],
            INERT + "S1: 1902 reads 20/23 with disbelief 6/161 (0.037): some disbelief from 1902, less than the 3/34 "
            "without the reply, established: PASS. All on: Bateson's review (count 3/2) outweighs Weldon's paper "
            "(count 1), so Weldon's strength is 0 and 1902 reads (28/31, 0): the right verdict, but 'some disbelief "
            "from 1902' is gone and the attack leaves no trace. Marked SILENT: the system says nothing of an attack "
            "that the correct column says should show."),
}


def read_cases():
    with open(P11 / "cases.tsv", newline="") as f:
        return list(csv.DictReader(f, delimiter="\t"))


def write(name, cols, rows):
    OUT.mkdir(parents=True, exist_ok=True)
    with open(OUT / name, "w", newline="") as f:
        w = csv.writer(f, delimiter="\t", lineterminator="\n")
        w.writerow(cols)
        w.writerows(rows)
    print(f"wrote {OUT / name} ({len(rows)} rows)")


def kinds():
    """The kind table. The first nine columns are the first version's; the last three are the review's."""
    assert all("review" in a for a in ATTACKS.values()), "every attack needs a review line"
    rows = []
    for world, ids in WORLDS:
        for k in ids:
            a = ATTACKS[k]
            first = a.get("first", a["kind"])
            rows.append([a["id"], world, a["kind"], a["sentence"], a["confidence"], a["attacker"], a["aim"],
                         a["verified"], a["note"], first, "yes" if first == a["kind"] else "no", a["review"]])
    write("attack_kinds.tsv",
          ["attack_id", "world", "kind", "sentence", "confidence", "attacker_statement", "aim", "verified", "note",
           "kind_first_version", "review_agrees", "review"], rows)
    print("distinct attacks by kind: " + ", ".join(f"{k} {v}" for k, v in sorted(Counter(a["kind"] for a in ATTACKS.values()).items())))
    print("kinds changed at review: " + ", ".join(k for k, a in ATTACKS.items() if a.get("first", a["kind"]) != a["kind"]))


def classify():
    if (OUT / "predicted.tsv").exists():
        sys.exit("predicted.tsv exists: the pre-registration is not rewritten")
    kinds()
    cases = read_cases()
    assert [c["id"] for c in cases] == list(PRED), "PRED does not cover the program 11 cases in order"
    write("predicted.tsv",
          ["case", "program11_mark_attack", "pred_S1", "pred_S2", "pred_S3", "pred_S4", "pred_all", "reasoning"],
          [[c["id"], c["mark_attack"]] + PRED[c["id"]][0] + [PRED[c["id"]][1]] for c in cases])


# --------------------------------------------------------------------------------------------
# Step 3. Marks for the cells whose observation differs from the baseline. Typed after the run,
# against the unchanged "correct" column of program 11. Every other cell keeps program 11's mark.
# --------------------------------------------------------------------------------------------

G8_MAIN = ("As entered (the edge aimed at nothing) the answer is as in program 11: the laws read the same in 1986 and "
           "1987, the Tschermak item keeps 7/10, the dispute stands as its own statement at 3/5. ")

MARKS = {
    ("G3", "S1"): ("PASS", "20/23 (1935), 70/83 (1936), 120/143 (1990): lower than the baseline, established in all "
                   "three. The disbelief is Weldon's contradiction (6/161 at source); Fisher's undercut adds none."),
    ("G5", "S1"): ("FAIL", "7/30 (1986, 2000), 7/18 (2001), 7/15 (2007): exactly half of the lost weight is back by "
                   "2007, where the baseline gives back three quarters (7/12). The correct column asks for most of the "
                   "way back. Soft: the replies deny fraud, not the close fit, so half may be the fairer answer; the "
                   "correct column is not changed."),
    ("G6", "S1"): ("PASS", "7/15 (2007, 2009), 2/5 (2010), 77/170 (2022): no gain in 2010, above the 1936 level of "
                   "7/20; the laws stay established (45/53, 115/136)."),
    ("G8", "S1"): ("PASS", G8_MAIN + "The variant reading (the gloss entered as an undercut) is worse than in program "
                   "11: the laws read unsupported in 1987 (1585/1999 = 0.793) and come back by 2022."),
    ("G9", "S1"): ("FAIL", "With Bateson's reply left out the laws read unsupported in 1936, 1986, 2000 and now also in "
                   "2001 and 2022 (42/53, 364/457): the replies to Fisher no longer bring them back. Worse than the "
                   "baseline. Every other row is established in every cell."),
    ("G10", "S1"): ("FAIL", "Unsupported in 1936 (145/184 = 0.788), in 1990 (245/314 = 0.780) and in 2022 (365/458 = "
                    "0.797): from 1936 for ever, where the baseline is wrong only from 1986 to 2000. Worse."),
    ("G11", "S1"): ("PASS", "1902: established (20/23, 6/161). Some disbelief from 1902 and not before (0.037), less "
                    "than the 3/34 without Bateson's reply, never contested. Weldon's strength is 2/7 (baseline 1/5)."),
    # ("G8", "S2") was typed here in the first version, when the gloss was read as a re-identification. Since the
    # review it is read as method, S2 adds nothing, and the cell is the baseline's (kind_flips.tsv has the other reading).
    ("G3", "all"): ("PASS", "28/31 (1935), 98/111 (1936), 168/191 (1990): established, with no disbelief at all, "
                    "because Weldon's contradiction is cancelled."),
    ("G5", "all"): ("PASS", "7/30 (1986, 2000), 28/45 (2001), 7/10 (2007): all the way back and not above. PASS on the "
                    "letter; it is more than history supports, since Fisher's attack is cancelled outright in 2007."),
    ("G6", "all"): ("PASS", "7/10 in 2007, 2009, 2010 and 2022: no gain in 2010 and above 7/20. PASS on the letter, "
                    "and empty: Fisher's strength is 0 from 2007, so the 2010 paper does nothing."),
    ("G8", "all"): ("PASS", G8_MAIN + "(The laws read 168/191 in both years, with no disbelief.) The variant reading, "
                    "with the gloss read as method since the review: established in 1987 and 2022 (2219/2633 = 0.843; "
                    "133/151), no disbelief. Read as a re-identification it is unsupported in both (kind_flips.tsv)."),
    ("G9", "all"): ("FAIL", "With Bateson's reply left out the laws still read unsupported in 1936, 1986 and 2000. "
                    "They come back in 2001 (147/181) and read 14/17 in 2022. The verdicts are the baseline's."),
    ("G10", "all"): ("PASS", "Established in every year asked: 343/412 (0.833) in 1990. Weldon's contradiction has "
                     "strength 0, so the thin record has nothing against it. Right verdict, for a reason the correct "
                     "column of G11 calls wrong."),
    ("G11", "all"): ("SILENT", "1902: established (28/31, 0). The verdict is right and the attack leaves no trace: "
                     "Bateson's review outweighs Weldon's paper, so Weldon's strength is 0 and there is no disbelief "
                     "in 1902, where the correct column expects some."),
}

DROPPED = [
    ["M5", "McClintock's control theory: transposable controlling elements are the system that controls gene action "
     "in development (statement 'controlling-elements', two papers, 1951 and 1956)",
     "'When Jacob and Monod presented ... the operon, her controller argument was discarded as incorrect' (Comfort "
     "1999, PMID 11623812; the abstract was re-read at review and the sentence is there)",
     "none found by program 11; none added here",
     "unsupported (0, 0) in 1951, 1956, 1965 and 2026, under all six settings, and under every setting of the "
     "switches in every year (theorem dropped_stay). If the same two papers are entered as data: established (14/17, "
     "0) from 1956 for ever, under all six settings",
     "partly",
     "'Unsupported' is the right word for 1965, but it is the same word, at the same number, in 1951 and in 2026: it "
     "says the idea never had evidence, not that it was dropped after 1961. And it is honest only because the curator "
     "entered the two papers as 'hypothesis' (weight 0). Entered as data, the idea reads established for ever and no "
     "switch touches it. No rule about attacks can reach a case with no attack."],
    ["R6 (the attacking statement, not the case's own question)",
     "The Rous agent is not a virus (statement 'rous-agent-not-a-virus', Sturm, Gates & Murphy 1932)",
     "the agent is Rous sarcoma virus (Weiss & Vogt 2011, PMID 22110182, '100 years of Rous sarcoma virus'; abstract "
     "re-read at review)",
     "none in this record: the later papers (Claude & Rothen 1940, Mellors & Munroe 1960, Martin 1970) are entered "
     "as support for the filtrate statement, and none is aimed at the 1932 paper",
     "unsupported (7/10, 0) from 1932 for ever, under every setting of the switches (theorems not_virus_stays, "
     "not_virus_from_1932)",
     "no",
     "It reads exactly as Rous 1911 read from 1911 to 1913: one report, not yet confirmed. Nothing says it lost. As a "
     "contradiction it also goes on counting 7/69 of disbelief against the filtrate statement in 1970."],
]


# --------------------------------------------------------------------------------------------
# Added at review (2026-11-19). What turning a doubtful kind would do to the MARKS, typed by hand
# from the FLIPTEXT lines (cases G3 and G10) and the theorems fisher_flip and gloss_by_setting. The
# counts of verdicts come from the Lean output, not from here.
# --------------------------------------------------------------------------------------------

FLIP_NOTE = {
    "fisher": ("Fisher 1936, table kind method (medium confidence). Not a reading of the papers: Fisher held the laws "
               "true and repeated no cross. Turned, S2 counts his three re-analyses against Mendel's LAWS."),
    "monaghan": ("Monaghan & Corcos 1987, table kind method since the review (low confidence; the first version had "
                 "reidentify). A variant world only: the edge is not in the main world."),
}
FLIP_MARKS = {
    ("fisher", "S2"): "G3 PASS to FAIL (laws unsupported in 1936 and 1990). G10 stays FAIL (contested 1986 to 2000, "
                      "was unsupported). G9 stays FAIL. G8 stays PASS (its question is the Tschermak item). "
                      "Marks would be 15, 3, 3, 1.",
    ("fisher", "all"): "G3 PASS to FAIL (laws unsupported in 1936 and 1990). G10 PASS to FAIL (contested 1986 to 2000). "
                       "G9 stays FAIL. G8 stays PASS. Marks would be 14, 3, 4, 1.",
    ("monaghan", "S2"): "none. The two verdicts are the laws in 1987 and 2022 in the variant reading of G8 (established "
                        "to unsupported), which is not the reading that is marked.",
    ("monaghan", "all"): "none. The two verdicts are the laws in 1987 and 2022 in the variant reading of G8 "
                         "(established to unsupported), which is not the reading that is marked.",
}
FLIP_EXTRA = [
    ["replies in wC: method to reidentify", "S2", "0", None, "",
     "none",
     "The replies to Fisher entered as an undercut of his 1936 paper (variant C), table kind method (low confidence). "
     "No case reads this world, so no case verdict can move. In that world Fisher's statement would read contested "
     "in 2001 and 2022 where it reads unsupported (theorem replies_flip_wC, pinned in Lean, not counted here)."],
]

# Each case whose mark differs from the baseline under some setting: is the new answer right, and
# for the right reason? Typed by hand at review. The script stops if this list and the grid disagree.
CHANGED = {
    ("G5", "S1"): dict(
        what="S1: the three replies now add against Fisher's statement and no longer multiply his strength. Fisher's "
             "strength in 2007 is 1/3 (baseline 1/6), so the Mendel 1866 item is 7/15 (baseline 7/12): exactly half of "
             "the lost weight is back, not three quarters.",
        double="no: S2 adds nothing here, and S1 adds nothing to any claim",
        kind="no",
        verdict="arguable. The case asks for 'most of the way back'; exactly half comes back. No verdict on any claim "
                "is wrong: the laws read established under S1 in every year from 1900.",
        reason="yes for the number, which is why the FAIL is soft: three reviews that deny fraud, and not the close "
               "fit, set against three re-analyses, give half back. It fails the letter of a correct column that "
               "program 11 itself called the aim's doing.",
        test="mendel_item_by_setting, strengths_by_setting, laws_established_s1_all"),
    ("G10", "all"): dict(
        what="S1 with S4: Bateson's one review (count 3/2) outweighs Weldon's one paper (count 1). Weldon's statement "
             "has belief 2/7 and disbelief 3/7, so its strength is floored at 0 and the only contradiction of the laws "
             "is gone. 1990 reads 343/412 (0.833) where the baseline reads 1372/1717 (0.7991).",
        double="no: S2 adds nothing here",
        kind="no",
        verdict="yes: established in every year asked.",
        reason="no. Nothing was added to the thin record. The laws pass because one polemic cancels the paper it "
               "answers outright, which is the effect that costs G11. Under S1 alone the same case is worse than the "
               "baseline (unsupported from 1936 on).",
        test="G10_thin, all_on_erases, one_reply"),
    ("G11", "all"): dict(
        what="The same effect as G10: Weldon's strength is 0 from 1902, so 1902 reads (28/31, 0), the un-attacked "
             "value, where the baseline reads (112/127, 3/127).",
        double="no: S2 adds nothing here",
        kind="no",
        verdict="yes on the word (established, never contested), no on the number: the case expects some disbelief "
                "from 1902 and there is none.",
        reason="no. The record reads as if Weldon had not written. One review erasing one paper is the weight table "
               "(review 3/5 against observational 1/2), not anything Bateson showed. Marked SILENT, not FAIL, because "
               "the verdict word is right; on a strict reading of the correct column it is a FAIL.",
        test="all_on_erases, laws_by_setting, strengths_by_setting"),
}


def lean_output(saved):
    if saved:
        return Path(saved).read_text()
    env = dict(os.environ)
    elan = "/outsee5/home/danbolser/.elan"
    if Path(elan).exists():
        env["ELAN_HOME"] = elan
        env["PATH"] = f"{elan}/bin:" + env["PATH"]
    r = subprocess.run(["lake", "env", "lean", LEAN], cwd=ROOT, env=env, capture_output=True, text=True)
    if r.returncode != 0:
        sys.exit(f"{LEAN} does not check:\n{r.stdout}{r.stderr}")
    return r.stdout


def grid(saved):
    cases = read_cases()
    with open(OUT / "predicted.tsv", newline="") as f:
        pred = {r["case"]: r for r in csv.DictReader(f, delimiter="\t")}
    for c in cases:  # the saved pre-registration is the one in this file
        want = [c["mark_attack"]] + PRED[c["id"]][0] + [PRED[c["id"]][1]]
        got = [pred[c["id"]][k] for k in ("program11_mark_attack", "pred_S1", "pred_S2", "pred_S3", "pred_S4", "pred_all", "reasoning")]
        if want != got:
            sys.exit(f"predicted.tsv and PRED disagree on {c['id']}")
    obs, flips, fliptext, n_read = {}, [], {}, None
    for line in lean_output(saved).splitlines():
        if line.startswith("OBS\t"):
            _, case, cfg, text = line.split("\t", 3)
            obs[(case, cfg)] = text
        elif line.startswith("FLIP\t"):
            parts = line.split("\t")
            flips.append((parts[1], parts[2], parts[3], parts[4] if len(parts) > 4 else ""))
        elif line.startswith("FLIPTEXT\t"):
            _, name, cfg, case, text = line.split("\t", 4)
            fliptext[(name, cfg, case)] = text
        elif line.startswith("VERDICTS_READ\t"):
            n_read = line.split("\t")[1]
    if not flips or n_read is None:
        sys.exit("STOP: the Lean output has no FLIP or VERDICTS_READ lines")
    bad = [c["id"] for c in cases if obs.get((c["id"], "baseline")) != c["observed_attack"]]
    if bad:
        sys.exit(f"STOP: the baseline does not reproduce program 11's observed_attack on {bad}")
    print(f"baseline reproduces program 11's observed_attack, character for character, on all {len(cases)} cases")

    rows, marks, used = [], {}, set()
    for c in cases:
        for cfg in CONFIGS:
            text = obs[(c["id"], cfg)]
            same = text == obs[(c["id"], "baseline")]
            if same:
                mark, why = c["mark_attack"], "the observation is the baseline's, so the mark is program 11's"
            else:
                if (c["id"], cfg) not in MARKS:
                    sys.exit(f"{c['id']} under {cfg} differs from the baseline and has no mark")
                mark, why = MARKS[(c["id"], cfg)]
                used.add((c["id"], cfg))
            predicted = c["mark_attack"] if cfg == "baseline" else pred[c["id"]][f"pred_{cfg}"]
            marks[(c["id"], cfg)] = mark
            rows.append([c["id"], cfg, text, mark, predicted, "yes" if mark == predicted else "no",
                         "yes" if same else "no", c["correct"], why])
    if set(MARKS) - used:
        sys.exit(f"marks typed for cells that do not differ from the baseline: {sorted(set(MARKS) - used)}")
    write("grid.tsv", ["case", "config", "observed", "mark", "predicted_mark", "matched_prediction",
                       "same_as_baseline", "correct_unchanged_from_program_11", "why"], rows)

    order = {"PASS": 0, "SILENT": 1, "INEXPRESSIBLE": 2, "FAIL": 3}
    ey = []
    for c in cases:
        if c["mark_end_year"] == "n/a":
            continue
        new = {cfg: marks[(c["id"], cfg)] for cfg in CONFIGS if cfg != "baseline"}
        best = min(new.values(), key=order.get)
        ey.append([c["id"], c["year_asked"], c["mark_today"], c["mark_end_year"],
                   "no" if c["mark_end_year"] == c["mark_today"] else "yes",
                   marks[(c["id"], "baseline")], *[new[k] for k in ("S1", "S2", "S3", "S4", "all")], best,
                   "copied from program 03, case R12, column A2H (its own four-item statement, a rivalry with blending)",
                   "yes: program 03's withdrawAt emulation run on this study's 'particulate' statement. Program 03 typed "
                   "no withdrawal year for R12, so the list of dates is empty and the run is today's core",
                   obs[(c["id"], "endyear")], "PASS",
                   "Nothing is withdrawn and nothing is attacked before 1902, so today's core, the end year and "
                   "every setting of the switches give the same numbers (theorems end_year_rerun, "
                   "mendel_ignored_any_rule). The row cannot separate an end year from an attack."])
    write("end_year_rows.tsv",
          ["case", "year_asked", "mark_today", "mark_end_year_program_11", "end_year_changed_todays_mark",
           "mark_attack_baseline", "mark_S1", "mark_S2", "mark_S3", "mark_S4", "mark_all", "best_new_mark",
           "end_year_source_in_program_11", "end_year_rerun_on_this_record", "observed_end_year_rerun",
           "mark_end_year_rerun", "note"], ey)
    write("dropped.tsv",
          ["case", "idea", "what_history_says", "attacking_paper_in_print", "verdict_given", "unsupported_reads_as_honest",
           "note"], DROPPED)

    # Added at review: what a turned kind does, and the cases whose mark moves.
    fr = []
    for name, cfg, n, by in flips:
        who = name.split(":")[0]
        would = FLIP_MARKS.get((who, cfg), "none") if int(n) else "none"
        if int(n) and (who, cfg) not in FLIP_MARKS:
            sys.exit(f"turning {name} changes verdicts under {cfg} and has no note on the marks")
        seen = "; ".join(f"{c}: {fliptext[(name, cfg, c)]}" for c in ("G3", "G10") if (name, cfg, c) in fliptext)
        fr.append([name, cfg, n, n_read, by, would, FLIP_NOTE[who], seen])
    for r in FLIP_EXTRA:
        fr.append(r[:3] + [n_read] + r[4:] + [""])
    write("kind_flips.tsv", ["kind_turned", "config", "verdicts_changed", "verdicts_read_by_the_cases", "by_case",
                             "marks_that_would_change", "note", "observed_kind_turned"], fr)

    moved = {(c["id"], cfg) for c in cases for cfg in CONFIGS if marks[(c["id"], cfg)] != marks[(c["id"], "baseline")]}
    if moved != set(CHANGED):
        sys.exit(f"the marks that move {sorted(moved)} are not the ones reviewed {sorted(CHANGED)}")
    s2_moves = sorted(k for k in moved if k[1] == "S2")
    cm = []
    for c in cases:
        for cfg in CONFIGS:
            if (c["id"], cfg) in CHANGED:
                d = CHANGED[(c["id"], cfg)]
                cm.append([c["id"], cfg, marks[(c["id"], "baseline")], marks[(c["id"], cfg)], obs[(c["id"], "baseline")],
                           obs[(c["id"], cfg)], d["what"], d["double"], d["kind"], d["verdict"], d["reason"], d["test"]])
    write("changed_marks.tsv", ["id", "setting", "mark_baseline", "mark_new", "observed_baseline", "observed_new",
                                "what_changed", "double_count", "rests_on_kind", "right_verdict", "right_reason", "test"], cm)
    print(f"marks that move under S2 alone: {s2_moves if s2_moves else 'none, so there is no S2 gain to check for a double count'}")

    for cfg in CONFIGS:
        n = Counter(marks[(c["id"], cfg)] for c in cases)
        miss = [c["id"] for c in cases if cfg != "baseline" and marks[(c["id"], cfg)] != pred[c["id"]][f"pred_{cfg}"]]
        print(f"{cfg}: PASS {n['PASS']}, FAIL {n['FAIL']}, SILENT {n['SILENT']}, INEXPRESSIBLE {n['INEXPRESSIBLE']}"
              + (f"; prediction missed on {miss}" if miss else ""))
        for c in cases:
            a, b = marks[(c["id"], "baseline")], marks[(c["id"], cfg)]
            if a != b:
                print(f"    {c['id']}: {a} -> {b}")


if __name__ == "__main__":
    if sys.argv[1:2] == ["classify"]:
        classify()
    elif sys.argv[1:2] == ["kinds"]:
        kinds()
    elif sys.argv[1:2] == ["grid"]:
        grid(sys.argv[2] if len(sys.argv) > 2 else None)
    else:
        sys.exit(__doc__)
