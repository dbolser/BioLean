"""Program 11b, case study "amyloid": the kind of every attack, the predictions, and the tables.

Program 11b reruns program 11's amyloid study (BioLean/Stress/Attack/Amyloid.lean, frozen) under four
rule switches (BioLean/Proto/AttackRules.lean). This script is the single source for the tables in
data/stress/11b/amyloid/. In the Lean file BioLean/Stress/Attack2/Amyloid.lean the definitions and the
theorem statements are written by hand and the right-hand sides were filled in from Lean's own
evaluation; the kernel checks them. Every number in the tables below is pinned there as a theorem.

  uv run scripts/stress/attack2_amyloid.py prereg    writes attack_kinds.tsv and predicted.tsv
  uv run scripts/stress/attack2_amyloid.py tables [FILE]
                                                     writes grid.tsv, end_year_rows.tsv, dropped.tsv and
                                                     years.tsv, and checks the kinds against the Lean
                                                     file. FILE is a saved output of `lake env lean` on
                                                     the Lean file; without it the script runs Lean
                                                     (about fourteen minutes)

Order of work. `prereg` was run, and its two files saved, BEFORE anything was evaluated under a new
rule. The predictions were worked by hand from program 11's pinned numbers. They are not edited
afterwards: grid.tsv shows each one beside what was observed.

Kinds. Judged from each attacking paper's abstract in Europe PMC (fetched 2026-11-14, core record),
not from what would help a verdict. An attack on a statement is a `contradiction` and an attack on an
attack is a `reply`: the aim decides, and the row says when the paper reads differently.

Review, 2026-11-19 (a second reader). Every kind was read again from Europe PMC: none changed, so the
two pre-registration files are untouched. Their sha256, as `prereg` printed them on 2026-11-14 at
11:06:40 UTC (PREREG_SHA256 below), is checked each time `tables` runs. The session log shows no Lean
run by the author before that time. All 100 predicted marks matched; 96 of the 100 are "same as the
baseline", so the hit rate says little. How much rests on the doubtful kinds is pinned in the Lean
file (theorem review_kind_flips).
"""
import csv, hashlib, os, re, sys

ROOT = os.path.abspath(os.path.join(os.path.dirname(os.path.abspath(__file__)), "..", ".."))
OUT = os.path.join(ROOT, "data", "stress", "11b", "amyloid")
P11 = os.path.join(ROOT, "data", "stress", "11", "amyloid", "cases.tsv")
LEAN = os.path.join(ROOT, "BioLean", "Stress", "Attack2", "Amyloid.lean")

W_ALSO = "W (and Wm, WK, WK2, Wans, WlateL, Wdef, WnoReport, Wdian, WE, the pang world, and every only/without sub-world)"

# (attack id, world, kind, pmid of the paper read, sentence that justifies the kind, confidence, note)
KINDS = [
    ("dissoc>cascade", W_ALSO, "contradiction", 25231068,
     "We note several unresolved issues in the field including the presence of Aβ deposition in cognitively normal individuals, the weak correlation between plaque load and cognition",
     "medium", "kind decided by the aim (a whole statement). Morris 2014 lists it as an unresolved issue for the hypothesis, which is an objection to the claim, not to one paper"),
    ("preclin>dissoc", W_ALSO, "reply", 23477989,
     "Our projections suggest a prolonged preclinical phase of AD",
     "medium", "kind decided by the aim (an attack). The quoted paper reports the finding; that it answers the objection is said by Selkoe and Hardy 2016 (PMID 27025652): 'amyloid-PET positivity precede other AD manifestations by many years'"),
    ("reject>cascade", W_ALSO, "contradiction", 26007212,
     "the time has come to face our fears and reject the amyloid cascade hypothesis",
     "high", "kind decided by the aim"),
    ("defence>reject", W_ALSO, "reply", 27025652,
     "Despite continuing debate about the amyloid β-protein (or Aβ hypothesis, new lines of evidence from laboratories and clinics worldwide support the concept that an imbalance between production and clearance of Aβ42 and related Aβ peptides is a very early, often initiating factor",
     "medium", "kind decided by the aim. A general defence; the abstract does not name Herrup or Morris"),
    ("trials>cascade", W_ALSO, "contradiction", 30273553,
     "therapeutics that reduce brain amyloid in AD patients have demonstrated no effect in reversing the associated decline in cognition or function indicating that the amyloid hypothesis is either incorrect or that there is a point when the disease becomes independent of Aβ production",
     "medium", "kind decided by the aim. The paper that draws the inference offers two readings; only the first is a contradiction of the hypothesis"),
    ("late>trials", W_ALSO, "reply", 22133718,
     "So why do we keep testing drugs aimed at the initial stages of the disease process in patients at the end-stage of the illness?",
     "high", "kind decided by the aim. In content a method objection to the trials (wrong stage)"),
    ("early>late", W_ALSO, "reply", 37458272,
     "did not slow cognitive decline as compared with placebo over a period of 240 weeks in persons with preclinical Alzheimer's disease",
     "medium", "kind decided by the aim. The abstract reports the failure before symptoms and does not name the 2011 argument"),
    ("removal>trialsC", W_ALSO, "reply", 35177833,
     "amyloid plaque would need to be reduced to a low level (~20 centiloids) to reveal significant clinical benefit",
     "medium", "kind decided by the aim. In content a method objection (the drugs did not remove enough). The abstract names no failed drug"),
    ("success>trialsC", W_ALSO, "reply", 36797987,
     "An anti-amyloid therapy works for Alzheimer's disease: why has it taken so long and what is next?",
     "medium", "kind decided by the aim. Title only: Europe PMC has no abstract. The full-text reading is program 11's, not repeated here"),
    ("trials>lowering", W_ALSO, "contradiction", 33632704,
     "amyloid reduction strategies do not substantially improve cognition",
     "high", "kind decided by the aim"),
    ("removal>trialsL", W_ALSO, "reply", 35177833,
     "amyloid plaque would need to be reduced to a low level (~20 centiloids) to reveal significant clinical benefit",
     "medium", "as removal>trialsC"),
    ("early>lowering", "W (not in Wsplit)", "contradiction", 37458272,
     "did not slow cognitive decline as compared with placebo over a period of 240 weeks in persons with preclinical Alzheimer's disease",
     "medium", "kind decided by the aim. In the quoted trial amyloid was not lowered ('Amyloid levels on brain PET increased by a mean of 11.6 centiloids in the solanezumab group and 19.3 centiloids in the placebo group'), so it tests targeting amyloid, not lowering it"),
    ("adu>emerge", W_ALSO, "method", 33135381,
     "Aducanumab's efficacy as a treatment for the cognitive dysfunction in Alzheimer's disease cannot be proven by clinical trials with divergent outcomes",
     "medium", "HARD TO CALL. The paper says 'cannot be proven' and 'supports the conduct of a third, phase III trial': the evidence is too weak, which is `method`. Two other readings are in the same abstract: nonreplication ('One trial was trending positive while the other showed no benefits': ENGAGE is the same design and failed) and reidentify ('we identified alternative accounts for the apparent drug benefits in post hoc subgroups'). The paper itself is a re-analysis, not a replication, and does not say the drug does not work. The nonreplication reading is run as a variant, not in the main table"),
    ("kepp>clarity", W_ALSO, "method", 37334596,
     "We note potential biases from inclusion, unblinding, dropouts, and other issues",
     "high", "also argues size ('not clinically meaningful'); the bias argument is a method argument"),
    ("mcid>clarity", W_ALSO, "method", 38253509,
     "None of the changes, including those for lecanemab, aducanumab, and donanemab, exceeded the MCID",
     "low", "HARD TO CALL: no kind fits. The paper attacks the size of the effect, not the method and not the result: 'monoclonal antibodies targeting amyloid provide small benefits on cognitive and functional scales'. Not reidentify or nonreplication: counting it against 'slows decline' would contradict its own abstract. `method` is the kind that adds nothing against (AM-13)"),
    ("mcid>trailblazer", W_ALSO, "method", 38253509,
     "None of the changes, including those for lecanemab, aducanumab, and donanemab, exceeded the MCID",
     "low", "as mcid>clarity"),
    ("mcid>emerge", W_ALSO, "method", 38253509,
     "None of the changes, including those for lecanemab, aducanumab, and donanemab, exceeded the MCID",
     "low", "as mcid>clarity"),
    ("reply>cochrane", W_ALSO, "method", 42516031,
     "(1) decision to pool antibodies that do and do not clear beta amyloid, (2) decision to include studies from a time when biomarkers of Alzheimer's disease were not available, (3) analytical and methodological limitations of the approach used",
     "high", "an attack on an item of an attacking statement (the Cochrane review inside belowMCID). Bernath 2026 (PMID 42625495): 'We highlight several methodological limitations in this study'"),
    ("notice>lesne06", "W; also W03 (target p03) and WL (target cascadeL)", "retraction (notice pmid 38914864)", 38914864,
     "Retraction Note: A specific amyloid-β protein assembly in the brain impairs memory.",
     "high", "Europe PMC: publication type Retraction Notice, 'Retraction of 16541076'. No abstract; the wording of the note is program 11's reading of the publisher page and was not re-read here. The attacking statement also holds the 2022 news report (PMID 35862524), which carries the edge in 2022 and 2023 and is not a notice; the notice is named so that S3 re-weighs it alone"),
    ("notice>amar17", W_ALSO, "retraction (notice pmid 41433422)", 41433422,
     "Retraction.",
     "high", "Europe PMC: publication type Retraction Notice, 'Retraction of 28487416'. The attacking statement also holds the 2022 expression of concern (PMID 35727863), which carries the edge from 2022 to 2024"),
    ("notice>reed11", W_ALSO, "retraction", 41896061,
     "Retraction notice to \"Cognitive effects of cell-derived and synthetically-derived Aβ oligomers\" [Neurobiol. Aging 32 (2009) 1784-1794].",
     "high", "Europe PMC: publication type Retraction Notice, 'Retraction of 20031278'. The notice is the statement's only item"),
    ("zoo>star56", W_ALSO, "contradiction", 22286176,
     "the lack of a common, agreed-upon experimental description of the toxic Aβ oligomer makes interpretation and direct comparison of data between different research groups impossible",
     "low", "HARD TO CALL. Kind decided by the aim, but the sentence is a method objection to a whole class of results (they cannot be compared), not 'Abeta*56 does not impair memory', and the abstract does not name Abeta*56. In WE the statement also holds Desai 2024 (PMID 38375650)"),
    # attacks that are only in a variant world
    ("success>trials", "Wm", "contradiction", 36449413,
     "Lecanemab reduced markers of amyloid in early Alzheimer's disease and resulted in moderately less decline on measures of cognition and function than placebo at 18 months",
     "medium", "kind decided by the aim. The positive trials entered as a contradiction of the failed-trials statement (AM-17, the cycle). The trial paper reports its own result and does not say the earlier trials were wrong"),
    ("minor>cascade", "WK, WK2", "contradiction", 37183523,
     "we argue that the data point to Aβ playing a minor aetiological role",
     "medium", "kind decided by the aim. 'A minor role' is weaker than 'no effect'. In WK2 the statement also holds Fedele 2023 (PMID 37833948): 'this peptide plays a minor role in the pathogenesis of AD'"),
    ("removal>earlyL", "Wans", "reply", 35177833,
     "amyloid plaque would need to be reduced to a low level (~20 centiloids) to reveal significant clinical benefit",
     "low", "kind decided by the aim. That the review answers the three preclinical trials is program 11's reviewer's step, not in the abstract"),
    ("earlyOther>lowering", "Wsplit", "contradiction", 33464300,
     "Atabecestat treatment was associated with dose-related cognitive worsening as early as 3 months",
     "medium", "kind decided by the aim. The statement holds atabecestat and DIAN-TU (PMID 34155411: 'Gantenerumab and solanezumab did not slow cognitive decline in symptomatic DIAD')"),
    ("a4>lowering", "Wsplit", "contradiction", 37458272,
     "did not slow cognitive decline as compared with placebo over a period of 240 weeks in persons with preclinical Alzheimer's disease",
     "medium", "as early>lowering, for the A4 trial alone"),
    ("removal>a4", "Wsplit", "reply", 35177833,
     "amyloid plaque would need to be reduced to a low level (~20 centiloids) to reveal significant clinical benefit",
     "medium", "kind decided by the aim. A4's own abstract reports that amyloid was not lowered"),
    ("late>trialsL", "WlateL", "reply", 22133718,
     "So why do we keep testing drugs aimed at the initial stages of the disease process in patients at the end-stage of the illness?",
     "high", "as late>trials, on the edge against 'lowering'"),
    ("early>lateL", "WlateL", "reply", 37458272,
     "did not slow cognitive decline as compared with placebo over a period of 240 weeks in persons with preclinical Alzheimer's disease",
     "medium", "as early>late"),
    ("pang>ackley", "the pang world (W plus this attack; theorem pang_second_role)", "nonreplication", 36043526,
     "We repeated the meta-analysis after correcting data inconsistencies and adding new trial data. Updated results suggested statistically significant clinical benefit of amyloid beta reduction.",
     "medium", "HARD TO CALL. The same analysis run again does not give the 2021 result, which is a failed replication. It is also a method fault ('We identified data inconsistencies in the initial publication') and partly new data. Under S2 it then counts against the failed-trials statement, and the same paper is a supporting item of 'lowering'"),
]

MARKS = ("PASS", "FAIL", "SILENT", "INEXPRESSIBLE")
CONFIGS = ("S1", "S2", "S3", "S4", "all")

# PRE-REGISTRATION. case id: (mark under S1, S2, S3, S4, all on; one line of reasoning).
# Worked by hand before any run, on the evidence scale (a weight w counts w / (1 - w); counts add).
# S2 is predicted inert in W: no attack of W is a re-identification or a failed replication.
PREDICTED = {
    "AM-01": ("SILENT", "SILENT", "SILENT", "SILENT", "PASS",
              "S1: replies take less off, the trial contradiction comes back at about 0.95 and the hypothesis drops to about (0.24, 0.73): unsupported from the other side, 0.01 under contested. S4 alone: 'lowering' has more against than for, so its reply counts 0: unsupported (0.759, 0.137). All on: the plaques objection is cancelled (reply equals attack) and the trial attack is read net: about (0.31, 0.65), contested. S2, S3: no change"),
    "AM-02": ("SILENT", "SILENT", "SILENT", "SILENT", "SILENT",
              "2006: one un-answered contradiction, no reply, no notice, no disbelief in the attacker. Nothing for any switch to act on: (19/25, 3/25) throughout"),
    "AM-03": ("PASS", "PASS", "PASS", "PASS", "PASS",
              "a direction case. S1: the reply gives back less (objection 2/3, then 1/2, then 2/5 instead of 2/3, 1/3, 2/9) but belief still falls in 2008 and rises in 2012 and 2013, below 22/25. All on: in 2013 reply equals objection, net 0, belief exactly 22/25: not above"),
    "AM-04": ("PASS", "SILENT", "SILENT", "SILENT", "PASS",
              "2020. S1: the one review divides the trial count by 2.5 instead of leaving 1.6 percent: hypothesis about (0.28, 0.69), contested. All on: about (0.40, 0.55), contested. S4 alone: 'lowering' has no paper yet in 2020, so nothing changes: unsupported"),
    "AM-05": ("PASS", "PASS", "PASS", "PASS", "PASS",
              "a direction case, three links. Under every setting the too-late reply weakens the trial attack and the preclinical trials weaken the reply. Expect the hypothesis to read REFUTED in 2021 under S1 and all on (outside what the case asks)"),
    "AM-06": ("FAIL", "FAIL", "FAIL", "FAIL", "FAIL",
              "2021: no notice, no reply, one un-answered review. Established (68/83, 9/83) throughout"),
    "AM-07": ("PASS", "PASS", "PASS", "PASS", "PASS",
              "2026. S3: the three retracted papers fall to about 1/1000 of their weight, belief about 0.762: unsupported and lower than 2021. 2024 and 2025 stay established under S3 (about 0.809 and 0.805). S1, S2, S4: no reply, no refuting kind, no disbelief in the attackers: no change"),
    "AM-08": ("PASS", "PASS", "PASS", "PASS", "PASS",
              "per-item weight. S3: 7/10, then 7/25 in 2022 and 2023 (the news report is not a notice), then 7/10015 from 2024, closer to 'nothing' than 7/65. Others: as the baseline"),
    "AM-09": ("PASS", "PASS", "PASS", "PASS", "PASS",
              "the notices aim only at items of the oligomer claim, which attacks nothing. The hypothesis and 'lowering' are the same with and without them under every setting"),
    "AM-10": ("PASS", "PASS", "PASS", "PASS", "PASS",
              "program 03's statement. S3: Lesné 2006 falls to 7/10015 in 2025, so 2025 is within 0.001 of the end-year (46/95, 43/95): contested and different from 2023. Others: as the baseline, contested"),
    "AM-11": ("FAIL", "FAIL", "FAIL", "FAIL", "FAIL",
              "2021: the trial contradiction of 'lowering' has no reply until 2022, so no switch touches it. Refuted throughout"),
    "AM-12": ("PASS", "PASS", "PASS", "PASS", "PASS",
              "2026. S1: the 2022 review takes less off the trials, 'lowering' falls to about (0.26, 0.72): contested by about 0.01. All on: about (0.31, 0.67), contested. S4 alone: no attacker of 'lowering' carries disbelief: no change"),
    "AM-13": ("INEXPRESSIBLE", "INEXPRESSIBLE", "INEXPRESSIBLE", "INEXPRESSIBLE", "INEXPRESSIBLE",
              "a claim still has a sign and no size. No switch adds one. The too-small attacks are kind `method` and keep stripping the trials"),
    "AM-14": ("PASS", "PASS", "PASS", "PASS", "PASS",
              "the replies to the Cochrane review are an undercut of an item, kind `method`: no switch acts on it. Direction right, size close to nil, as the baseline"),
    "AM-15": ("PASS", "PASS", "PASS", "PASS", "PASS",
              "the aducanumab item is 17/50 in 2022 under every setting (one un-answered `method` undercut)"),
    "AM-16": ("PASS", "PASS", "PASS", "PASS", "SILENT",
              "S4 alone: 'lowering' answers with 0.534 - 0.441 = 0.093 in 2023 and with 0 in 2026; direction still right, and removing the too-small attacks brings the reply back. All on: 'lowering' has more against than for in 2023 and in 2026, with or without the too-small attacks, so the reply counts 0 and the hypothesis does not move: nothing to see"),
    "AM-17": ("PASS", "PASS", "PASS", "PASS", "PASS",
              "the cycle. Under S4 and all on, 'lowering' has more against than for from the three preclinical trials alone, so its contradiction of the failed trials is 0 from the second round and the cycle is dead: as W. Under S1 the cycle closes. Contested at every depth; no flip expected"),
    "AM-18": ("FAIL", "FAIL", "FAIL", "FAIL", "FAIL",
              "thresholds on a live dispute. Under every setting some single attack left out still changes a 2026 verdict (S1: without the 2022 review the hypothesis is refuted; all on: without the trial contradiction it is established)"),
    "AM-19": ("PASS", "PASS", "PASS", "PASS", "PASS",
              "no attack aims at a genetic item and no switch adds decay: every item at full weight"),
    "AM-20": ("FAIL", "FAIL", "FAIL", "FAIL", "FAIL",
              "S1: the review takes 60 percent off the trial attack (the count is divided by 1 + 3/2), all on about 76 percent: still most of it, so FAIL as the case is worded, though the verdict in that sub-world goes from established to contested. S2, S3, S4 alone: 98.4 percent, as the baseline"),
}


def write(name, header, rows):
    os.makedirs(OUT, exist_ok=True)
    path = os.path.join(OUT, name)
    with open(path, "w", newline="") as f:
        w = csv.writer(f, delimiter="\t", lineterminator="\n")
        w.writerow(header)
        w.writerows(rows)
    print(f"wrote {path} ({len(rows)} rows)")


def p11_cases():
    with open(P11, newline="") as f:
        return list(csv.DictReader(f, delimiter="\t"))


def prereg():
    for name in ("attack_kinds.tsv", "predicted.tsv"):
        if os.path.exists(os.path.join(OUT, name)):
            sys.exit(f"{name} exists: the pre-registration is written once and not overwritten")
    write("attack_kinds.tsv", ["attack_id", "world", "kind", "paper_pmid", "sentence", "confidence", "note"],
          [list(r) for r in KINDS])
    cases = p11_cases()
    assert [c["id"] for c in cases] == list(PREDICTED), "every case needs a prediction"
    rows = []
    for c in cases:
        p = PREDICTED[c["id"]]
        assert all(m in MARKS for m in p[:5])
        rows.append([c["id"], c["title"], c["year_asked"], c["mark_attack"], *p[:5], p[5]])
    write("predicted.tsv", ["id", "title", "year_asked", "mark_baseline_program11", *[f"predicted_{c}" for c in CONFIGS],
                            "reasoning"], rows)


# ---------------------------------------------------------------------------------------------
# After the run. Marks against the UNCHANGED `correct` column of data/stress/11/amyloid/cases.tsv.
# case id: (mark under baseline, S1, S2, S3, S4, all on; why). The observed text comes from the Lean
# file's own `#eval` (lines that start with GRID), so it cannot drift from what is pinned.
# ---------------------------------------------------------------------------------------------
GRID = ("baseline", "S1", "S2", "S3", "S4", "all")
MARKED = {
    "AM-01": ("SILENT", "SILENT", "SILENT", "SILENT", "SILENT", "PASS",
              "contested is expected. Unsupported is no verdict, so SILENT. S1 swings past the answer: too little against becomes too little for (0.237, 0.013 under the floor). Only all on reads contested"),
    "AM-02": ("SILENT",) * 6 + ("established is expected; unsupported under every setting. One un-answered 1992 paper holds five genetic papers below 4/5; no switch touches that",),
    "AM-03": ("PASS",) * 6 + ("direction only. Belief falls in 2008 and rises in 2012 and 2013 under every setting, never above 0.880",),
    "AM-04": ("SILENT", "PASS", "SILENT", "SILENT", "SILENT", "PASS",
              "contested, not refuted, is expected in 2020. S1 and all on read contested. One year later both read refuted (see the YEARS lines), which this case does not ask about"),
    "AM-05": ("PASS",) * 6 + ("direction only. The reply weakens the trial attack and the preclinical trials weaken the reply under every setting. Under S1 and all on the size is large: the hypothesis reads refuted in 2021",),
    "AM-06": ("FAIL",) * 6 + ("not established is expected; established under every setting. No attack on the claim is in print before 2022, so no rule about attacks can act",),
    "AM-07": ("PASS",) * 6 + ("not established and lower than 2021 is expected for 2026, and is what every setting gives. Still established in 2024 and 2025 under every setting, S3 included",),
    "AM-08": ("PASS",) * 6 + ("full weight to 2021, less from 2022, nothing from 2024. Without S3 the paper keeps 7/65; with S3 7/10015, a thousandth of its weight",),
    "AM-09": ("PASS",) * 6 + ("little or no change is expected. No change at all under every setting",),
    "AM-10": ("PASS",) * 6 + ("contested in 2025 and different from 2023 is expected. With S3 the 2025 numbers are program 03's end-year numbers to four decimals",),
    "AM-11": ("FAIL",) * 6 + ("not refuted is expected; refuted under every setting. The contradiction has no reply before 2022, so no reply rule can act",),
    "AM-12": ("PASS",) * 6 + ("contested is expected and is what every setting gives. Under S1 by 0.009",),
    "AM-13": ("INEXPRESSIBLE",) * 6 + ("a claim has a sign and no size under every setting",),
    "AM-14": ("PASS",) * 6 + ("direction only: right, and close to nil, under every setting. The replies are an undercut of an item; no switch acts on it",),
    "AM-15": ("PASS",) * 6 + ("weak support at most is expected: 17/50 in 2022 under every setting",),
    "AM-16": ("PASS", "PASS", "PASS", "PASS", "PASS", "SILENT",
              "direction only. All on, 'lowering' has more against it than for it in 2023 and 2026, its strength is read as 0, and the hypothesis is the same with and without the positive trials, and with and without the too-small attacks. Nothing wrong is said; nothing is said. A baseline PASS lost"),
    "AM-17": ("PASS",) * 6 + ("contested at every depth is expected and is what every setting gives; no verdict changes with one more round",),
    "AM-18": ("FAIL",) * 6 + ("no single attack left out should change a 2026 verdict. Under every setting at least one does, for each of the three claims. All on: fewer (2, 1, 3 where the baseline has 6, 2, 3)",),
    "AM-19": ("PASS",) * 6 + ("full weight under every setting",),
    "AM-20": ("FAIL",) * 6 + ("one review should take off a part of the trial attack, not most of it. S1: 60 percent. All on: 75.9 percent. Both are most of it, so FAIL as the case is worded. A lenient reader could pass S1: the verdict in that sub-world goes from established to contested, which AM-04 expects",),
}

# What the mark of a verdict case must be, given the first words of what was observed.
RULES = {
    "AM-01": {"2026 contested": "PASS", "2026 unsupported": "SILENT"},
    "AM-02": {"2006 established": "PASS", "2006 unsupported": "SILENT"},
    "AM-04": {"2020 contested": "PASS", "2020 unsupported": "SILENT", "2020 refuted": "FAIL"},
    "AM-06": {"2021 established": "FAIL", "2021 unsupported": "PASS", "2021 contested": "PASS"},
    "AM-07": {"2026 established": "FAIL", "2026 unsupported": "PASS", "2026 contested": "PASS"},
    "AM-11": {"2021 refuted": "FAIL", "2021 unsupported": "PASS", "2021 contested": "PASS"},
    "AM-12": {"2026 contested": "PASS", "2026 unsupported": "SILENT"},
}

# END YEAR. Program 11's three end-year marks for this study were copied from program 03's own
# seven-paper statement. Re-run here on this record with program 03's date (Lesné 2006 from 2024):
# theorems end_year_am01, end_year_am08, end_year_am10 of the Lean file.
END_YEAR = [
    ("AM-01", "no",
     "no item of the hypothesis has an end year (Lesné 2006 is not an item of it), so the end year is today's core: contested (65/101, 30/101) in 2026 on program 11's best curation. With the failed trials also entered against the hypothesis today's core, and so the end year, reads refuted (program 11, today_other_curations)",
     "PASS", "all",
     "the end year never did anything here; the attack lost this case against today's core, and all on gets it back"),
    ("AM-08", "yes",
     "Lesné 2006 on the oligomer claim: 7/10 in 2021, 2022 and 2023, dropped from 2024. Right on 'nothing from 2024', wrong on 'less from 2022'",
     "PASS", "S3 (also all)",
     "with S3 both halves of the case are right: 7/25 in 2022 and 2023, 7/10015 from 2024"),
    ("AM-10", "yes",
     "program 03's statement with Lesné 2006 dropped from 2024: contested (60/109, 43/109) in 2023, contested (46/95, 43/95) in 2025",
     "PASS", "S3 (also all)",
     "with S3 the attack gives (76735/158467, 71724/158467) in 2025, the end-year numbers to four decimals, with no date set by hand"),
]

# DROPPED. Cases where history says the idea fell and no attacking paper exists. In this study there is
# none in the full sense: the hypothesis and 'lowering' are live disputes, and the oligomer claim fell
# through three retraction notices, which are papers. Two rows come close and are listed as partial.
DROPPED = [
    ("AM-06", "partial",
     "in 2021 the claim that Abeta*56 is the toxic species was not agreed (reviews of 2013 and 2018 list it among several candidates), and no paper attacking it by name before 2022 was found. Never agreed, not dropped",
     "none before 2022 (one 2012 review of the whole class, which does not name it)",
     "established (68/83, 9/83) under every setting",
     "the system does not say 'unsupported' here; it says 'established', which is wrong. 'Unsupported' would be honest and the case accepts it, but with no attack in print nothing takes the six supporting papers down"),
    ("AM-07, years 2024 and 2025", "partial",
     "after the 2024 retraction of the founding paper, four papers built on it (Billings 2007, Cheng 2007, Lesné 2013, Liu 2024) are attacked by no paper",
     "none for those four papers; three notices for the three retracted ones",
     "established in 2024 and 2025 under every setting, S3 included; unsupported in 2026 (0.770, or 0.762 with S3)",
     "the 2026 'unsupported' reads as honest: support withdrawn, one general review against, and the laboratory still reports the effect. The 'established' of 2024 and 2025 does not"),
]


def lean_output(path):
    if path:
        return open(path).read()
    import subprocess
    env = dict(os.environ)
    elan = os.path.expanduser("~/.elan")
    if not os.path.isdir(elan):
        elan = "/outsee5/home/danbolser/.elan"
    env["ELAN_HOME"] = elan
    env["PATH"] = os.path.join(elan, "bin") + os.pathsep + env["PATH"]
    r = subprocess.run(["lake", "env", "lean", os.path.relpath(LEAN, ROOT)], cwd=ROOT, env=env,
                       capture_output=True, text=True)
    if r.returncode != 0 or "error" in r.stdout:
        sys.exit("Lean reported a problem:\n" + r.stdout[-2000:] + r.stderr[-2000:])
    return r.stdout


def check_kinds():
    """The kinds of the attacks on items in the Lean file are those of KINDS."""
    lean = open(LEAN).read()
    block = lean[lean.index("def items : Kinds :="):]
    block = block[:block.index("\n\n")]
    in_lean = dict(re.findall(r'\("([^"]+)", \.(\w+)', block))
    spec = {k[0]: k[2].split(" ")[0] for k in KINDS if k[2].split(" ")[0] not in ("contradiction", "reply")}
    assert in_lean == spec, f"kinds differ: Lean {in_lean}, spec {spec}"
    for k in KINDS:
        m = re.search(r"notice pmid (\d+)", k[2])
        if m:
            assert f'("{k[0]}", .retraction {m.group(1)})' in block, f"{k[0]}: notice not named in the Lean file"
    print(f"kinds: the {len(in_lean)} item kinds of the Lean file agree with KINDS")


# The two pre-registration files as `prereg` wrote them on 2026-11-14 (hashes from that run's own
# sha256sum, recorded at review).
PREREG_SHA256 = {
    "attack_kinds.tsv": "fc59c1c185ea433dd75751bb47a3f68f8e9ab62d4427cab946fa052bdf1bc8a2",
    "predicted.tsv": "51fed6aed8901ba4f819c165a33b7e25c8de744dc4c8030360daf5d4dd3d4e5a",
}


def check_prereg():
    """The pre-registration files are the ones written before the run."""
    for name, want in PREREG_SHA256.items():
        with open(os.path.join(OUT, name), "rb") as f:
            got = hashlib.sha256(f.read()).hexdigest()
        assert got == want, f"{name} has changed since the pre-registration"
    # grid.tsv takes its predicted marks from PREDICTED and the kind check uses KINDS: both must still
    # say what the saved files say.
    with open(os.path.join(OUT, "predicted.tsv"), newline="") as f:
        saved = {r["id"]: tuple(r[f"predicted_{c}"] for c in CONFIGS) for r in csv.DictReader(f, delimiter="\t")}
    assert saved == {k: v[:5] for k, v in PREDICTED.items()}, "PREDICTED differs from predicted.tsv"
    with open(os.path.join(OUT, "attack_kinds.tsv"), newline="") as f:
        saved = [(r["attack_id"], r["kind"]) for r in csv.DictReader(f, delimiter="\t")]
    assert saved == [(k[0], k[2]) for k in KINDS], "KINDS differs from attack_kinds.tsv"
    print("prereg: attack_kinds.tsv and predicted.tsv are the files of 2026-11-14, and agree with this script")


def tables(path):
    check_prereg()
    check_kinds()
    out = lean_output(path)
    obs = {(c, g): text for c, g, text in re.findall(r"^GRID\t([^\t]+)\t([^\t]+)\t(.*)$", out, re.M)}
    cases = p11_cases()
    assert len(obs) == len(cases) * len(GRID), f"{len(obs)} GRID lines"
    rows, counts = [], {g: dict.fromkeys(MARKS, 0) for g in GRID}
    for c in cases:
        marks, why = MARKED[c["id"]][:6], MARKED[c["id"]][6]
        assert marks[0] == c["mark_attack"], f"{c['id']}: the baseline mark is program 11's"
        for g, mark in zip(GRID, marks):
            text = obs[(c["id"], g)]
            for start, must in RULES.get(c["id"], {}).items():
                if text.startswith(start):
                    assert mark == must, f"{c['id']} {g}: observed '{start}' needs {must}, marked {mark}"
            if g == "baseline":
                pred = c["mark_attack"]
            else:
                pred = PREDICTED[c["id"]][CONFIGS.index(g)]
            counts[g][mark] += 1
            rows.append([c["id"], g, text, mark, pred, "yes" if mark == pred else "no", why, c["correct"]])
    write("grid.tsv", ["id", "config", "observed", "mark", "predicted_mark", "matched_prediction", "why",
                       "correct_unchanged_from_program11"], rows)
    for g in GRID:
        print(f"  {g:9s}" + "  ".join(f"{m} {counts[g][m]}" for m in MARKS))
    miss = [(r[0], r[1]) for r in rows if r[5] == "no"]
    print(f"  predictions missed: {len(miss)} of {len(rows) - len(cases)} {miss}")
    base = {c["id"]: c for c in cases}
    grid = {(r[0], r[1]): r for r in rows}
    ey = []
    for cid, changed, rerun, rerun_mark, best_cfg, note in END_YEAR:
        c = base[cid]
        best = grid[(cid, best_cfg.split(" ")[0])]
        ey.append([cid, c["title"], c["mark_today"], c["mark_end_year"], changed,
                   "copied from program 03 (its own 7-paper statement); not run on this record in program 11",
                   rerun, rerun_mark, c["mark_attack"], best[3], best_cfg, best[2], note])
    write("end_year_rows.tsv", ["id", "title", "mark_today", "mark_end_year_program11", "end_year_changed_todays_mark",
                                "end_year_source_in_program11", "end_year_rerun_on_this_record", "mark_end_year_rerun",
                                "mark_attack_baseline", "best_new_mark", "best_new_config", "observed_best_new", "note"], ey)
    write("dropped.tsv", ["case", "fit", "what_the_record_says", "attacking_paper_in_print", "verdict_given",
                          "does_unsupported_read_as_honest"], [list(d) for d in DROPPED])
    years = re.findall(r"^YEARS\t([^\t]+)\t([^\t]+)\t(.*)$", out, re.M)
    write("years.tsv", ["claim", "config", "verdict_by_year"], [list(y) for y in years])


if __name__ == "__main__":
    cmd = sys.argv[1] if len(sys.argv) > 1 else ""
    if cmd == "prereg":
        prereg()
    elif cmd == "tables":
        tables(sys.argv[2] if len(sys.argv) > 2 else None)
    else:
        sys.exit(__doc__)
