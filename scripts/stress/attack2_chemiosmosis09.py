"""Program 11b case study chemiosmosis09: the program 11 study rerun under four rule switches.

    uv run scripts/stress/attack2_chemiosmosis09.py

Writes data/stress/11b/chemiosmosis09/{attack_kinds,predicted,grid,end_year_rows,dropped}.tsv.

Order of work. `attack_kinds.tsv` and `predicted.tsv` are the pre-registration: they were written
and saved before anything was evaluated under a new rule. This script rewrites a file only when its
content has changed, so their modification times stay those of the first write. `grid.tsv`,
`end_year_rows.tsv` and `dropped.tsv` are typed from `BioLean/Stress/Attack2/Chemiosmosis09.lean`,
where each number is pinned by a theorem or a `#guard`.

The frozen inputs are read, never written: `data/stress/11/chemiosmosis09/cases.tsv` (the cases, the
"correct" column and program 11's three marks).

Papers. Every attacking and attacked paper was looked up again on Europe PMC on 2026-11-14 (PMID,
year, authors, title, abstract where one exists). Europe PMC has no abstract for the BBRC and
Arch Biochem Biophys papers; the abstracts of Massey 1971 and Baeuerlein 1972 were re-read on CORE
(api.core.ac.uk, search by title and by DOI). Nothing about the repository or its owner is sent.

Checked again 2026-11-19. The Lean file was compiled from source again; every unpinned number in
GRID was evaluated again and agrees. All 25 papers (attacking, attacked, the two reviews behind the
phosphohistidine attack, the 1962 survey) were looked up again on Europe PMC; the Massey 1971 and
Baeuerlein 1972 abstracts were read again on CORE by DOI and match the quotes. KINDS and PREDICTED
were not edited, so attack_kinds.tsv and predicted.tsv keep their bytes and their first-write
times. Added to the Lean file and cited below: la_as_method (the third hard-to-call kind as its
other reading), wider_worlds, s2_counts, S_counters_all, end_year_other_rows.

Second reader, 2026-11-19. Every kind was derived again from the attacking paper (Europe PMC record
and abstract; Massey 1971 and Baeuerlein 1972 on CORE by DOI). One row of KINDS was changed:
la>griffiths76 is now `method` (undercut only), not `nonreplication`, because Singh and Bragg 1978 is
a failed replication of the E. coli report (Partis 1977), not of Griffiths 1976, and is read from a
title. So attack_kinds.tsv is no longer the first-write file: its la>griffiths76 row says what it
was. PREDICTED was not edited and predicted.tsv keeps its bytes and its time; the predictions were
made with the first kind. No mark changed. Every S2 number from 1978 on was pinned again in the Lean
file (la_as_method is now la_as_nonreplication, the first reading as the variant) and typed again
below. Added to the Lean file and cited below: ph_one_paper_s2, s2_no_double_count.
"""

import csv
from pathlib import Path

ROOT = Path(__file__).resolve().parents[2]
P11 = ROOT / "data" / "stress" / "11" / "chemiosmosis09" / "cases.tsv"
OUT = ROOT / "data" / "stress" / "11b" / "chemiosmosis09"
LEAN = "BioLean/Stress/Attack2/Chemiosmosis09.lean"

NOBEL = ("Ernster 1978, Nobel presentation speech (not a paper, PMID 0; sentence as recorded in program 11, "
         "not re-read today): 'Despite intensive efforts in many laboratories, however, no experimental "
         "evidence could be obtained for these hypotheses'. It names no report.")
NOBEL_NOTE = ("HARD TO CALL. None of the six kinds fits. It reports that attempts found nothing, which is "
              "nearest to nonreplication in meaning, but it is not a direct failed replication of any named "
              "report, and program 11's review already ruled that 'no evidence could be obtained' is not "
              "evidence against. So it is entered as the undercut-only default. The other reading "
              "(nonreplication) is run as a declared variant, `ksBlanketNR`, and never used for a mark.")

# attack id, world, kind, sentence from the attacking paper that justifies the kind, confidence, note
KINDS = [
    ("ph>boyer62", "STRICT, ALL, BLANKET and every world built on them (wDouble, wCycle, wPH1, no-memory, dual entry)",
     "reidentify",
     "Title of PMID 5871845 (Mitchell RA, Butler LG, Boyer PD 1964; Europe PMC, no abstract exists): 'The association "
     "of readily-soluble bound phosphohistidine from mitochondria with succinate thiokinase.' The target's title "
     "calls the same material 'a probable intermediate of oxidative phosphorylation'.",
     "medium",
     "The kind is clear: the reported intermediate was really the phosphoenzyme of another enzyme. Medium, not "
     "high, because it is read from a title. Program 11 records two reviews that say so in words (PMID 34624072, "
     "PMID 28129587); not re-read today."),
    ("ph>peter63", "STRICT, ALL, BLANKET and every world built on them",
     "reidentify",
     "As ph>boyer62: title of PMID 5871845, 'The association of readily-soluble bound phosphohistidine from "
     "mitochondria with succinate thiokinase.'",
     "medium",
     "Same attacking statement as ph>boyer62, so under S2 the two count once against Slater."),
    ("gs>painter70", "STRICT, ALL, BLANKET and every world built on them",
     "reidentify",
     "Abstract of PMID 5543955 (Massey 1971; re-read on CORE 2026-11-14): 'The stimulatory effect of GSSG on the "
     "reduction of cytochrome c by GSH has been shown to be due to So-containing impurities; GSSG itself has no "
     "stimulatory effect.' Target abstract (Europe PMC): a reaction 'which requires oxidized glutathione as a catalyst'.",
     "medium",
     "HARD TO CALL. The paper says the catalyst was really an impurity, which is 'the result was really something "
     "else'. But what it re-identifies is the catalyst, not the phosphorylation, and it cites the companion "
     "papers, not the Science report. The other reading (method: undercut only) is run as a declared variant, "
     "`ksStrictGSm`. Predicted to matter for C9-12."),
    ("ak>painter70", "STRICT, ALL, BLANKET and every world built on them",
     "reidentify",
     "Abstract of PMID 5029859 (Baeuerlein 1972; re-read on CORE 2026-11-14): the formation of ATP 'is due to a "
     "adenylate kinase like reaction rather than to an oxidatively linked phosphorylation. This has been concluded "
     "from experiments using 14C-ADP in Painter and Hunter's system'.",
     "high",
     "The paper names the system and says what the product really came from. The aim at the Science report "
     "(ADP from AMP) and not at companion paper II (ATP) is program 11's reading, unchanged here."),
    ("la>griffiths76", "STRICT (statement LA); ALL, BLANKET (statement LA3, two more papers, direction unverified)",
     "method",
     "Title of PMID 350226 (Singh AP, Bragg PD 1978; no abstract on Europe PMC or on CORE): 'Lack of involvement of "
     "lipoic acid in membrane-associated energy transduction in Escherichia coli.' Target abstract (PMID 138419): "
     "ATP synthase preparations 'contain stoicheiometric amounts of lipoic acid residues' (bovine heart).",
     "low",
     "HARD TO CALL. CHANGED AT REVIEW 2026-11-19: first entered (2026-11-14) as nonreplication. The kind "
     "nonreplication is a direct failed replication. This paper is a direct one only of Partis 1977 (PMID 323052, "
     "'a lipoic acid requirement for oxidative phosphorylation in Escherichia coli'), which is not an item of "
     "Slater's record: it sits on the attacker as a refuting item. Against Griffiths 1976 it is another organism "
     "and another preparation; program 11's record says it 'bears on the role for lipoic acid, not on that "
     "preparation'. Its direction is read from a title only. So it is entered as the undercut-only kind: it takes "
     "support away and adds nothing against. No kind fits well (it does not criticise the method). The first "
     "reading is run as a declared variant, `itemsStrictLAnr`: no verdict on either rival differs in the verified "
     "world, in any year, under any setting."),
    ("vb>hitchens82", "STRICT, ALL, BLANKET and every world built on them",
     "method",
     "Abstract of PMID 2996506 (Van der Bend 1985; Europe PMC): 'We have carried out similar experiments with a "
     "system in which we may assume that specific interactions between the proton pumps are absent ... The only "
     "experiment that gives results which differ ... concerns the effect of uncouplers ... We propose that this "
     "type of experiment may discriminate between localized and delocalized coupling.'",
     "high",
     "The test cannot tell the two models apart. It does not say the result was something else, and it does not "
     "fail to reproduce it: it reproduces it."),
    ("vb>hitchens83", "wVB2 only (a variant, pins only)",
     "method",
     "As vb>hitchens82, the same abstract aimed at the second paper.",
     "high",
     "The aim is a reading (program 11); the kind is not in doubt."),
    ("ex>pinchot60", "ALL, BLANKET and the worlds built on them",
     "reidentify",
     "Title of PMID 4333687 (Adolfsen R, Moudrianakis EN 1972; Europe PMC, no abstract; none on CORE either): 'An "
     "exchange enzyme-catalyzing incorporation of inorganic phosphate into adenosine diphosphate in Alcaligenes "
     "faecalis.' Program 11's quote is a machine summary: the reaction 'previously believed to be a stoichiometric "
     "ATP-forming process catalyzed by a high-energy intermediate ... has been shown to be a catalytic ADP-Pi exchange'.",
     "low",
     "UNVERIFIED direction, as in program 11: the sentence is a machine summary, not the paper. If the summary is "
     "right the kind is plainly reidentify. Not in STRICT, so it bears on no mark."),
    ("ex>pinchot62", "ALL, BLANKET and the worlds built on them",
     "reidentify",
     "As ex>pinchot60. Its reference list names Pinchot 1960, not this paper (program 11 review): the aim is an inference.",
     "low",
     "UNVERIFIED direction and an inferred aim. Same attacking statement as ex>pinchot60: counts once under S2."),
    ("mg>maloff78", "ALL, BLANKET and the worlds built on them",
     "method",
     "Abstract of PMID 2249978 (Petronilli 1990; Europe PMC): giant mitochondria 'from fully affected livers were "
     "remarkably labile and difficult to isolate in a coupled state by homogenization and centrifugation techniques'.",
     "low",
     "The sentence is about the preparation, so `method`. Low because the abstract names no report and its "
     "direction is not settled (program 11 review). The target is a REFUTING item of chemiosmosis, so S2 would "
     "add nothing under any kind."),
] + [
    (f"nobel>{p}", "BLANKET and the worlds built on it", "method", NOBEL, "low", NOBEL_NOTE)
    for p in (16590695, 13943645, 13901866, 14014715, 13942705, 5507209, 138419)
] + [
    ("C>S", "pins only: withC of STRICT, ALL, BLANKET", "contradiction",
     "No paper: program 09's rivalry written as one attack on the whole statement.", "high",
     "The kind follows from the aim (`Kinds.fill`)."),
    ("S>C", "pins only: withS of STRICT, ALL, BLANKET", "contradiction",
     "No paper: program 09's rivalry written as one attack on the whole statement.", "high",
     "The kind follows from the aim."),
    ("nobel>S", "pins only: wNobelContra", "contradiction",
     "The Nobel sentence (above) aimed at the whole hypothesis.", "low",
     "The kind follows from the aim. Program 11's review calls this reading too strong; it is a variant, not a result."),
    ("chemical intermediate>chemiosmotic", "wCycle", "contradiction",
     "No paper: `Attack.rivals` of the rivalry.", "high", "The kind follows from the aim."),
    ("chemiosmotic>chemical intermediate", "wCycle", "contradiction",
     "No paper: `Attack.rivals` of the rivalry.", "high", "The kind follows from the aim."),
]

# The pre-registration. Marks predicted before anything was run under a new rule.
# Reasoning used hand arithmetic on program 11's pinned numbers (evidence counts b/u and d/u).
SAME = "as baseline"
INERT13 = ("S1: no attack in any world of this study is aimed at an attack, so S1 has nothing to act on. "
           "S3: no attack is a retraction, so S3 is inert (Rules.s3_inert). ")
# id: (S1, S2, S3, S4, all on, reasoning)
PREDICTED = {
    "C9-01": ("PASS", "PASS", "PASS", "PASS", "PASS",
              "No attacks in w0, so every setting is program 09 (Rules.opinionAt_of_no_attacks)."),
    "C9-02": ("PASS", "PASS", "PASS", "PASS", "PASS",
              INERT13 + "S4: no attacker published by 1965 has disbelief. S2: the phosphohistidine attacker now "
              "counts 2 against Slater, so he pushes less: chemiosmosis by hand about 0.53/0.29, still contested."),
    "C9-03": ("FAIL", "SILENT", "FAIL", "FAIL", "SILENT",
              INERT13 + "S4: the lipoic acid attacker falls to 0, Slater gains a little, chemiosmosis stays "
              "contested. S2: Slater's own evidence gets about 4.5 counts against (PH 2, GS 1, AK 1, LA 1/2), his "
              "belief falls to about 0.50, and chemiosmosis reads about 0.78/0.18: unsupported, not established."),
    "C9-04": ("FAIL", "FAIL", "FAIL", "FAIL", "FAIL",
              INERT13 + "S4: Slater a little stronger. S2: by hand Slater about 0.36/0.58 under the rivalry: "
              "belief now under 1/2 but the verdict is still contested, not refuted. Griffiths and Chaplain 1962, "
              "Pinchot and the 1962 review are untouched by any switch."),
    "C9-05": ("PASS", "PASS", "PASS", "PASS", "PASS",
              "No switch changes an undercut by an undisputed attacker: 1/2 in 1963, 1/6 from 1964."),
    "C9-06": ("PASS", "FAIL", "PASS", "PASS", "FAIL",
              INERT13 + "S4: PH has no disbelief. S2: by design the re-identification now counts against the "
              "hypothesis as a whole (about 2 counts, what the two papers gave as refuting items). 'Correct' says "
              "they are not evidence against a chemical intermediate as such. A baseline PASS lost."),
    "C9-07": ("FAIL", "PASS", "FAIL", "FAIL", "PASS",
              INERT13 + "S4: no disputed attacker by 1974. S2: Slater's own evidence in 1974 gets 4 counts against "
              "(PH 2, GS 1, AK 1) on about 5.04 for: about 0.50/0.40, contested, so not established."),
    "C9-08": ("PASS", "PASS", "PASS", "PASS", "PASS",
              "Neither attacker of Painter and Hunter 1970 is disputed or answered: 1/2, 1/4, 1/8 under every setting."),
    "C9-09": ("PASS", "PASS", "PASS", "FAIL", "FAIL",
              INERT13 + "S2 leaves the undercut as it is (1/2 to 1/3). S4: one paper for and one against is belief "
              "1/3 minus disbelief 1/3 = 0, so the report keeps all its weight where 'correct' asks for some loss. "
              "A baseline PASS lost."),
    "C9-10": ("FAIL", "FAIL", "FAIL", "FAIL", "FAIL",
              "STRICT has no attack on Pinchot 1960 or 1962; no switch adds one."),
    "C9-11": ("FAIL", "FAIL", "FAIL", "FAIL", "FAIL",
              "Nobody attacks Griffiths and Chaplain 1962; no switch adds an attack."),
    "C9-12": ("FAIL", "PASS", "FAIL", "FAIL", "PASS",
              INERT13 + "S4: the lipoic acid attacker already has strength 0 in 1977. S2: by hand Slater's own "
              "belief is about 0.547 (6.04 for, 4 against), so chemiosmosis in 1977 is 17.5 / 21.71 = 0.806: "
              "established, by 0.006. LOW CONFIDENCE: it turns on gs>painter70 being reidentify; as method it is 0.795."),
    "C9-13": ("FAIL", "SILENT", "FAIL", "FAIL", "SILENT",
              INERT13 + "S4: as C9-03. S2: 1978 about 0.78/0.18, unsupported: no verdict where 'accepted' is due, "
              "which is today's mark."),
    "C9-14": ("PASS", "PASS", "PASS", "PASS", "PASS",
              "Van der Bend 1985 is a method attack with no disbelief and no reply: untouched by every switch."),
    "C9-15": ("FAIL", "FAIL", "FAIL", "FAIL", "FAIL",
              "No switch makes the one-step reading and the cycle agree. Under S4 the reviewer saw the cycle flip "
              "with one more round, so there it should be worse, not better."),
    "C9-16": ("SILENT", "PASS", "SILENT", "SILENT", "PASS",
              "S1, S3, S4 need no kind table and report nothing. With S2 the guard sees that the 1964 papers are "
              "already refuting items of Slater, adds nothing for them, and `kindNotes` says so."),
    "C9-17": ("PASS", "FAIL", "PASS", "PASS", "FAIL",
              INERT13 + "S4: the one changed attack has strength 0, so leaving it out changes nothing. S2: if 1977 "
              "is established by 0.006 (C9-12), leaving out one re-identification should undo it. A baseline PASS lost."),
    "C9-18": ("FAIL", "FAIL", "FAIL", "FAIL", "FAIL",
              "On the record as it is the 1978 exit needs Slater refuted; predicted contested under every setting (C9-04)."),
    "C9-19": ("INEXPRESSIBLE", "INEXPRESSIBLE", "INEXPRESSIBLE", "INEXPRESSIBLE", "INEXPRESSIBLE",
              "No switch adds 'this item rests on those items'."),
}


# ---------------------------------------------------------------------------------------------
# The grid. Typed from the Lean file; `test` names the theorem or says `#guard`.
# Four behaviours exist, not six: S1 and S3 are proved inert in every world of this study
# (theorems s1_changes_nothing, s3_changes_nothing), so S1 = S3 = baseline and all on = S2 with S4.
CONFIGS = ["baseline", "S1", "S2", "S3", "S4", "all"]
S1_NOTE = " [S1 only: identical to the baseline, proved: no attack is aimed at an attack.]"
S3_NOTE = " [S3 only: identical to the baseline, proved: no attack is a retraction.]"
EVERY = "The same under every setting. "

# id: (test, {behaviour: (observed, mark)}) with behaviours base, S2, S4, all.
GRID = {
    "C9-01": ("C9_01", {
        "base": ("Equal to program 09 in every year, as exact fractions.", "PASS"),
        "S2": (EVERY + "With no attacks every rule set is Statement.opinionAt (proved for every rule set and year).", "PASS"),
        "S4": (EVERY + "As S2.", "PASS"),
        "all": (EVERY + "As S2.", "PASS")}),
    "C9-02": ("C9_02", {
        "base": ("C 0.337/0.550 contested; S 0.550/0.337 contested.", "PASS"),
        "S2": ("C 0.532/0.289 contested; S 0.449/0.458 contested. Belief in chemiosmosis is up from 0.337: the "
               "phosphohistidine attacker now counts against Slater (2 evidence counts).", "PASS"),
        "S4": ("As baseline: C 0.337/0.550 contested; S 0.550/0.337 contested. No attacker published by 1965 is disputed.", "PASS"),
        "all": ("As S2: C 0.532/0.289 contested; S 0.449/0.458 contested.", "PASS")}),
    "C9-03": ("C9_03_04, wider_worlds; #guard (established years; the ALL and BLANKET decimals)", {
        "base": ("STRICT C 0.647/0.315 contested. ALL 0.685/0.275 contested. BLANKET 0.749/0.208 unsupported. "
                 "Never established in any year.", "FAIL"),
        "S2": ("STRICT C 0.774/0.181 unsupported; established in 1977 only. ALL 0.789/0.165 unsupported. "
               "BLANKET 0.802/0.151 established (unverified material).", "SILENT"),
        "S4": ("STRICT C 0.635/0.328 contested. ALL 0.678/0.283 contested. BLANKET 0.748/0.209 unsupported.", "FAIL"),
        "all": ("STRICT C 0.770/0.185 unsupported; established in 1977 only. ALL 0.787/0.167 unsupported. "
                "BLANKET 0.802/0.151 established (unverified material).", "SILENT")}),
    "C9-04": ("C9_03_04, S_never_refuted_s2, wider_worlds; #guard (refuted years; the ALL and BLANKET decimals)", {
        "base": ("STRICT S 0.507/0.400 contested. ALL 0.429/0.464 contested. BLANKET 0.257/0.604 contested. "
                 "Never refuted in any year.", "FAIL"),
        "S2": ("STRICT S 0.371/0.561 contested: belief now under 1/2, the verdict unchanged. Never refuted in any "
               "year (proved). ALL 0.280/0.650 contested. BLANKET 0.152/0.766 unsupported. Not refuted in any year "
               "in any of the three worlds (BLANKET from 1990: disbelief 0.782). REVIEW: 'refuted from 1990 "
               "(0.804)' in BLANKET, as first reported, rested on the lipoic acid attack read as nonreplication.", "FAIL"),
        "S4": ("STRICT S 0.529/0.383 contested. ALL 0.444/0.451 contested. BLANKET 0.260/0.602 contested.", "FAIL"),
        "all": ("STRICT S 0.391/0.543 contested. ALL 0.293/0.638 contested. BLANKET 0.154/0.764 unsupported. "
                "Not refuted in any year in any of the three worlds.", "FAIL")}),
    "C9-05": ("C9_05_08_09_10_11, C9_05_08_09_timing", {
        "base": ("Both count 1/2 in 1963 and 1/6 from 1964.", "PASS"),
        "S2": ("Weights as baseline: 1/2 in 1963, 1/6 from 1964. The attacker also counts once against the "
               "hypothesis (see C9-06).", "PASS"),
        "S4": ("As baseline: 1/2 in 1963, 1/6 from 1964. The attacker has no disbelief.", "PASS"),
        "all": ("As S2.", "PASS")}),
    "C9-06": ("C9_06_07, C9_06_rivalry, S_counters_s2, s2_counts, s2_no_double_count", {
        "base": ("Said directly: Slater's own evidence carries no disbelief (1964: 0.830/0; 1974: 0.834/0). "
                 "1974 C 0.617/0.334 contested, S 0.486/0.417 contested.", "PASS"),
        "S2": ("No longer true: the re-identification counts against the hypothesis as a whole. Slater's own "
               "evidence 0.620/0.253 in 1964 and 0.502/0.398 in 1974. The phosphohistidine statement counts 2/3, "
               "which is two evidence counts: what the two papers gave as refuting items in program 09. "
               "1974 C 0.764/0.176 unsupported, S 0.350/0.579 contested. From 1972 the three re-identifying "
               "statements give 4 evidence counts against Slater (2, 1, 1), where the three reports they "
               "re-identify gave 3 for; Painter and Hunter 1970, one report, draws 2 against because it has two "
               "attackers. No attacking paper is also an item of Slater's statement or of chemiosmosis.", "FAIL"),
        "S4": ("As baseline: no disbelief on Slater's own evidence. 1974 C 0.617/0.334, S 0.486/0.417.", "PASS"),
        "all": ("As S2: Slater's own evidence 0.620/0.253 in 1964, 0.502/0.398 in 1974.", "FAIL")}),
    "C9-07": ("C9_06_07, s2_no_double_count, ph_one_paper_s2; #guard (ALL)", {
        "base": ("STRICT S own 353/423 (0.834), no disbelief: ESTABLISHED. ALL 779/989 (0.787): unsupported.", "FAIL"),
        "S2": ("STRICT S own 353/703 (0.502), disbelief 280/703 (0.398): contested, so not established. "
               "ALL 0.382/0.514 contested. REVIEW: not a double count (no attacking paper is an item of Slater's "
               "statement), and it holds with the glutathione attack read as method (0.557/0.331) and with the "
               "phosphohistidine attacker cut to its one mitochondrial paper (0.570/0.322).", "PASS"),
        "S4": ("As baseline: STRICT S own 0.834, established. No disputed attacker is published by 1974.", "FAIL"),
        "all": ("As S2: STRICT S own 0.502/0.398 contested.", "PASS")}),
    "C9-08": ("C9_05_08_09_timing, C9_05_08_09_10_11", {
        "base": ("STRICT and ALL: 1/2 in 1970, 1/4 from 1971, 1/8 from 1972.", "PASS"),
        "S2": ("Weights as baseline: 1/2, 1/4, 1/8. Each of the two attackers also counts 1/2 against the hypothesis.", "PASS"),
        "S4": ("As baseline: 1/2, 1/4, 1/8. Neither attacker is disputed.", "PASS"),
        "all": ("As S2.", "PASS")}),
    "C9-09": ("C9_05_08_09_10_11, C9_05_08_09_timing, la_as_nonreplication, S_counters_s2, S_counters_all; #guard (ALL)", {
        "base": ("STRICT: attacker strength 0 in 1977 and 1/3 in 1978; the report goes from 1/2 to 1/3. "
                 "ALL: 1/4 in 1978, 1/5 from 1979.", "PASS"),
        "S2": ("Weights as baseline (1/2 to 1/3). REVIEW: the attack is now kind `method` (it was nonreplication: "
               "it is a failed replication of the E. coli report, not of this one), so S2 adds nothing against "
               "the hypothesis. Read as nonreplication it adds 1/3, half an evidence count, and no verdict on "
               "either rival differs in any year in STRICT.", "PASS"),
        "S4": ("STRICT: attacker strength 0 in 1977 and still 0 in 1978 (belief 1/3 minus disbelief 1/3). The "
               "report keeps 1/2: no weight lost, where 'correct' asks for some. ALL: strength 0, 1/4, 2/5 in "
               "1977 to 1979; the report is at 3/8 in 1978.", "FAIL"),
        "all": ("As S4: the report keeps 1/2 in STRICT, and the attacker adds nothing against the hypothesis.", "FAIL")}),
    "C9-10": ("C9_05_08_09_10_11", {
        "base": ("STRICT: un-attacked, 1/2 each. ALL: 1/4 each from 1972.", "FAIL"),
        "S2": ("STRICT: un-attacked, 1/2 each. ALL: 1/4 each from 1972, and the (unverified) attacker counts once "
               "against the hypothesis.", "FAIL"),
        "S4": ("As baseline: 1/2 each in STRICT.", "FAIL"),
        "all": ("As S2: 1/2 each in STRICT.", "FAIL")}),
    "C9-11": ("C9_05_08_09_10_11, dropped_untouched", {
        "base": ("Un-attacked in STRICT and ALL: 1/2 in every year. BLANKET: 1/10.", "FAIL"),
        "S2": (EVERY + "Un-attacked in STRICT and ALL: 1/2. There is no attack for a rule to act on.", "FAIL"),
        "S4": (EVERY + "1/2.", "FAIL"),
        "all": (EVERY + "1/2.", "FAIL")}),
    "C9-12": ("C9_12, knife_edge_1977_s2, gs_as_method, ph_one_paper_s2, la_as_nonreplication, loo_s2, wider_worlds", {
        "base": ("Own 35/41 established; under the rivalry STRICT 0.659/0.303 contested, ALL 0.708/0.251 contested.", "FAIL"),
        "S2": ("Under the rivalry STRICT 0.806/0.147 ESTABLISHED, by 0.006 (6125/7598). ALL 0.825/0.127 established. "
               "It turns on one kind that was hard to call: with gs>painter70 read as method, 0.795 unsupported. "
               "Leaving out either attack on Painter and Hunter 1970 also undoes it (0.793). REVIEW: so does "
               "cutting the phosphohistidine attacker to its one mitochondrial paper (0.792): the E. coli paper "
               "has to count against Slater as well.", "PASS"),
        "S4": ("STRICT as baseline, 0.659/0.303 contested (the disputed attacker already has strength 0 in 1977). "
               "ALL 0.694/0.266 contested.", "FAIL"),
        "all": ("STRICT 0.806/0.147 established, as S2 and with the same three caveats. ALL 0.822/0.130 established.", "PASS")}),
    "C9-13": ("C9_13, C9_03_04, maloff_decides_1978; #guard (ALL established years)", {
        "base": ("STRICT 1978 and 1990: C 0.647/0.315 contested; no paper attacks Maloff. ALL 1990: 0.705/0.253 contested.", "FAIL"),
        "S2": ("STRICT 1978 and 1990: C 0.774/0.181 unsupported: no verdict where 'accepted' is due. Maloff 1978, "
               "un-attacked, is what takes 1977's 'established' away: without it 1978 reads 0.809 established. "
               "ALL 1990 (the borderline attack on Maloff): 0.814/0.139 established.", "SILENT"),
        "S4": ("STRICT 1978 and 1990: C 0.635/0.328 contested. ALL 1990: 0.700/0.259 contested.", "FAIL"),
        "all": ("STRICT 1978 and 1990: C 0.770/0.185 unsupported. ALL 1990: 0.813/0.140 established.", "SILENT")}),
    "C9-14": ("C9_14", {
        "base": ("Hitchens and Kell 1982 1/2 to 1/4; Hitchens and Kell 1983 stays 1/2. Localised coupling 8/23 with "
                 "disbelief 9/23, contested; no disbelief is added.", "PASS"),
        "S2": (EVERY + "The attack is kind `method`, so S2 adds nothing against localised coupling: 8/23, 9/23.", "PASS"),
        "S4": (EVERY + "The attacker is undisputed: 8/23, 9/23.", "PASS"),
        "all": (EVERY + "8/23, 9/23.", "PASS")}),
    "C9-15": ("cycle_s2, cycle_all, cycle_s4_flip, baseline_C9_15; #guard (every year)", {
        "base": ("One step: C contested in 1974, 1977 and 1978. As a cycle: unsupported, ESTABLISHED, unsupported. "
                 "The two readings give different verdicts in 14 of the 18 years 1961 to 1978.", "FAIL"),
        "S2": ("In the three years asked the two readings now agree: C unsupported, established, unsupported; "
               "S contested; no verdict changes with one more round. They still differ in 4 of the 18 years "
               "(1965, 1968, 1970, 1976), so the verdict still depends on how the exclusion is written. "
               "Marked FAIL on that; on the three years asked alone it would be PASS.", "FAIL"),
        "S4": ("One step: C contested three times. As a cycle: unsupported, established, unsupported. NEW: in "
               "1977 the verdict on Slater changes with one more round (contested, then unsupported); such "
               "depth flips also in 1968, 1969, 1970. The readings differ in 15 of 18 years.", "FAIL"),
        "all": ("One step: C unsupported, established, unsupported. As a cycle: ESTABLISHED in all three years. "
                "The cycle settles exactly: Slater's strength against chemiosmosis is belief minus disbelief, "
                "which is 0 once chemiosmosis contradicts him (0.460 against 0.462 in 1978), so the weaker "
                "rival stops counting. The readings differ in 10 of 18 years.", "FAIL")}),
    "C9-16": ("C9_16, C9_16_numbers, s2_single_is_double", {
        "base": ("World.problems = [] and World.notes = []. 1978: C 0.749/0.207 unsupported, S 0.429/0.493 "
                 "contested, with the 1964 papers counted twice against Slater. (The baseline reads no kind table. "
                 "The 11b checker `kindNotes` prints its note whatever the switches; it is credited to S2, whose "
                 "guard it reports.)", "SILENT"),
        "S2": ("Seen and reported: `kindNotes` says pmid 5871845 of the attacker is already a refuting item of "
               "Slater, and S2 adds nothing for that attacker (1964: 49/79, 20/79, as baseline). It names the "
               "first matching paper only, not 5332854. 1978: C 0.774/0.181, S 0.371/0.561: the same fractions "
               "as the single-entry world, in every year checked.", "PASS"),
        "S4": ("Nothing reported (S4 needs no kind table). 1978: C 0.744/0.213 unsupported, S 0.450/0.475 contested.", "SILENT"),
        "all": ("Seen and reported, as S2. 1978: C 0.770/0.185, S 0.391/0.543, the same as the single-entry world.", "PASS")}),
    "C9-17": ("loo_s2, baseline_C9_16_17; #guard (every year, three worlds, six settings; the 1969 and 1977 decimals)", {
        "base": ("No single attack changes either rival's verdict in any year 1961 to 1978, in STRICT, ALL or BLANKET.", "PASS"),
        "S2": ("STRICT: two verdicts hang on single attacks. 1977: without gs>painter70 or without ak>painter70 "
               "chemiosmosis is unsupported (0.793), not established. 1969: leaving out either phosphohistidine "
               "attack changes a verdict (chemiosmosis's disbelief is 0.248, 0.002 under 1/4). 1978: none. "
               "ALL: 1969 only. BLANKET: 1969, and 1978 (gs>painter70, ak>painter70, nobel>13901866).", "FAIL"),
        "S4": ("No single attack changes a verdict in any year, in any of the three worlds.", "PASS"),
        "all": ("As S2 in STRICT (1969 and 1977) and ALL (1969). BLANKET: 1969, and 1978 (gs>painter70, "
                "ak>painter70, nobel>13901866, nobel>138419).", "FAIL")}),
    "C9-18": ("C9_18, C9_03_04, nobel_as_nonreplication; #guard (no-memory years)", {
        "base": ("Record as it is: fails in STRICT, ALL and BLANKET. With the six memory items dropped: STRICT "
                 "never refutes Slater; BLANKET passes.", "FAIL"),
        "S2": ("Record as it is: STRICT fails (1978 C 0.774 unsupported, S 0.371/0.561 contested); ALL fails; "
               "BLANKET C established, S unsupported (0.152/0.766). Memory items dropped, STRICT: C established in "
               "1977 and 1978 (0.887, 0.842), which the baseline never gives, and S unsupported (0.244/0.695), "
               "never refuted. A pass on the record as it is needs the Nobel sentence read as a failed "
               "replication (a variant, on unverified material): BLANKET 1978 C 0.806, S 0.823 refuted.", "FAIL"),
        "S4": ("Record as it is: fails in all three worlds, as baseline. Memory items dropped, STRICT 1978: "
               "contested, contested.", "FAIL"),
        "all": ("Record as it is: STRICT fails (C 0.770 unsupported, S 0.391/0.543 contested); BLANKET C "
                "established, S unsupported (0.154/0.764). Memory items dropped, STRICT 1978: C established "
                "(0.837), S contested (0.266/0.674).", "FAIL")}),
    "C9-19": ("C9_19, residue_alone", {
        "base": ("Cannot be said: no paper attacks the review. BLANKET 1978: the seven reports are at 1/40 to 1/10, "
                 "Slater's own belief is still 0.650.", "INEXPRESSIBLE"),
        "S2": ("Cannot be said: no switch adds 'this item rests on those items'. The review keeps 3/5. BLANKET "
               "1978: Slater's own evidence 0.236 with disbelief 0.635.", "INEXPRESSIBLE"),
        "S4": ("Cannot be said. The review keeps 3/5. BLANKET 1978: Slater's own belief 0.654.", "INEXPRESSIBLE"),
        "all": ("Cannot be said. The review keeps 3/5. BLANKET 1978: Slater's own evidence 0.239 with disbelief 0.633.", "INEXPRESSIBLE")}),
}

BEHAVIOUR = {"baseline": "base", "S1": "base", "S2": "S2", "S3": "base", "S4": "S4", "all": "all"}
PRED_COL = {"S1": 0, "S2": 1, "S3": 2, "S4": 3, "all": 4}
RANK = {"PASS": 3, "SILENT": 2, "INEXPRESSIBLE": 1, "FAIL": 0}


def mark_of(cid: str, config: str) -> str:
    return GRID[cid][1][BEHAVIOUR[config]][1]


def cell_of(cid: str, config: str) -> str:
    return f"[{config}] " + GRID[cid][1][BEHAVIOUR[config]][0]


def grid_rows(cs: list[dict]) -> list[list[str]]:
    rows = []
    for c in cs:
        test, cells = GRID[c["id"]]
        for config in CONFIGS:
            observed, mark = cells[BEHAVIOUR[config]]
            if config == "S1":
                observed += S1_NOTE
            if config == "S3":
                observed += S3_NOTE
            if config == "baseline":
                predicted = c["mark_attack"]  # program 11's mark: the baseline must reproduce it
            else:
                predicted = PREDICTED[c["id"]][PRED_COL[config]]
            rows.append([c["id"], config, observed, mark, predicted, "yes" if mark == predicted else "no",
                         f"{LEAN}: {test}"])
    return rows


# The 13 rows with an end-year mark. Program 11 ran the end year in Lean on program 09's own
# statements, which hold the same papers as this study's record; it is pinned again in the 11b file.
END_YEAR_NOTE = {
    "C9-02": "The end year did nothing to today's mark.",
    "C9-03": "The end year did nothing to today's mark. S2 gives the end year's mark and nearly its number (0.774 against 0.795).",
    "C9-04": "END YEAR CHANGED TODAY'S MARK. Not recovered: the end year takes Slater to 0.169/0.718 by retiring all seven reports; S2 leaves him at 0.371/0.561, contested, because three reports and the review have no attacker.",
    "C9-05": "END YEAR CHANGED TODAY'S MARK. Recovered already in program 11; no switch changes it.",
    "C9-06": "END YEAR CHANGED TODAY'S MARK. Recovered in program 11, and LOST AGAIN under S2 and all on: the 1964 papers count against the whole hypothesis.",
    "C9-07": "The end year did nothing to today's mark (both PASS). The baseline attack lost it; S2 gets it back.",
    "C9-08": "The end year did nothing to today's mark (both FAIL). Attacks pass under every setting.",
    "C9-09": "The end year did nothing to today's mark (both FAIL). Attacks pass, but S4 loses it.",
    "C9-10": "END YEAR CHANGED TODAY'S MARK. Not recovered: no verified attacking paper.",
    "C9-11": "END YEAR CHANGED TODAY'S MARK. Not recovered: no attacking paper exists.",
    "C9-12": "The end year did nothing to today's mark. S2 does better than the end year here (established in 1977, by 0.006, on a kind that was hard to call and on the E. coli paper of the phosphohistidine attacker).",
    "C9-13": "The end year did nothing to today's mark.",
    "C9-18": "END YEAR CHANGED TODAY'S MARK (FAIL to SILENT). Not recovered: Slater is contested, not unsupported. With the six memory items dropped the end year passes the exit (re-run here); attacks with S2 on the six verified attacks then give C established (0.842) and S unsupported (0.244/0.695), not refuted.",
}
END_YEAR_CHANGED = {"C9-04", "C9-05", "C9-06", "C9-10", "C9-11", "C9-18"}
END_YEAR_RUN = ("yes: run in Lean on this record in program 11 (program 09's statements, the same papers; "
                "dates = program 09's ernsterDates) and pinned again here: end_year_rerun, end_year_items, "
                "end_year_same_papers")
# Rows where program 11 had less than a theorem on this record. Re-run here on 2026-11-19.
END_YEAR_RUN_ROW = {
    "C9-06": ("yes: program 11 held this number as a #guard (program 09's second typed retirement, phosphoBoth, "
              "from 1964). Re-run here as a theorem on this record: end_year_other_rows (1974 C 26/43, 15/43; "
              "S 33/65, 2/5)"),
    "C9-07": ("yes: run in Lean on this record in program 11 (end_year_numbers, the phosphohistidine pair retired "
              "from 1964) and pinned again here: end_year_other_rows (11/17, 4/17, unsupported)"),
    "C9-18": (END_YEAR_RUN + ". The second half of the row (the exit passes with the six memory items dropped) "
              "was QUOTED from program 09 in program 11, not run. Re-run here on this record with program 09's "
              "ernsterDates: end_year_other_rows (1965 both contested; 1978 C 15/17 established, S 0 with "
              "disbelief 19/21, refuted). The mark is on the record as it is and does not change"),
}


def end_year_rows(cs: list[dict]) -> list[list[str]]:
    rows = []
    for c in cs:
        if c["mark_end_year"] == "n/a":
            continue
        new = {k: mark_of(c["id"], k) for k in ["S1", "S2", "S3", "S4", "all"]}
        best = max(new.values(), key=RANK.get)
        where = ", ".join(k for k, v in new.items() if v == best)
        # the observed text shown for the best new mark: S2 where it is among the best, else the first
        best_cfg = "S2" if new["S2"] == best else next(k for k, v in new.items() if v == best)
        changed = c["mark_today"] != c["mark_end_year"]
        assert changed == (c["id"] in END_YEAR_CHANGED), c["id"]
        rows.append([c["id"], c["title"], "yes" if changed else "no", c["mark_today"], c["mark_end_year"],
                     c["mark_attack"], best, where, new["S1"], new["S2"], new["S3"], new["S4"], new["all"],
                     END_YEAR_RUN_ROW.get(c["id"], END_YEAR_RUN), c["observed_end_year"], cell_of(c["id"], "baseline"),
                     cell_of(c["id"], best_cfg), END_YEAR_NOTE[c["id"]]])
    return rows


# Ideas that history dropped and no paper in print attacks.
DROPPED = [
    ("C9-11", "Griffiths and Chaplain 1962: a phosphorylated intermediate",
     "Never accepted (the Nobel sentence, blanket).",
     "None found: none of the 9 citing papers on Europe PMC is a refutation by its title (program 11).",
     "Not a statement of its own. As an item of Slater's hypothesis it counts 1/2 in every year under every "
     "setting. A statement holding it alone reads 1/2: unsupported.",
     "On its own, yes: one unconfirmed in-vitro report reads 'unsupported', which is what history says of it. "
     "Inside Slater's hypothesis, no: it goes on counting for him at full weight, and no switch can touch it.",
     "C9_05_08_09_10_11, dropped_untouched, residue_alone"),
    ("C9-10", "Pinchot 1960 and 1962: a high-energy intermediate in Alcaligenes faecalis",
     "Never confirmed (the Nobel sentence, blanket).",
     "One found, Adolfsen 1972 (PMID 4333687), direction UNVERIFIED (machine summary, no abstract). So none in "
     "the verified world.",
     "As items they count 1/2 each in STRICT under every setting. A statement holding the pair alone reads 2/3: "
     "unsupported. If the unverified attack is taken (ALL) they fall to 1/4 each, and with S2 the attacker also "
     "counts once against Slater.",
     "On their own, yes. Inside Slater's hypothesis, no, as for Griffiths and Chaplain.",
     "C9_05_08_09_10_11, residue_alone"),
    ("C9-19", "The 1962 review (Lehninger) that surveyed the reports of its day",
     "It rests on reports that were later re-identified or never confirmed. (Its direction is from memory in program 09.)",
     "None. A review is not attacked when the reports it surveyed are.",
     "Keeps 3/5 under every setting. With the three un-attacked reports it reads 9/11 = 0.818 on its own: "
     "ESTABLISHED.",
     "No. The four items nobody attacked are enough, alone, to read 'established' for Slater. 'Unsupported' is "
     "what history says; the system says more than that.",
     "C9_19, residue_alone"),
    ("C9-04", "Slater's chemical-intermediate hypothesis as a whole (partly dropped)",
     "Rejected by 1978.",
     "Four of the seven reports have a verified attacker, two an unverified one, one none; the review none. No "
     "paper refutes the hypothesis as such.",
     "1978, under the rivalry: baseline 0.507/0.400 contested; S2 0.371/0.561 contested; S4 0.529/0.383 "
     "contested; all on 0.391/0.543 contested. Never refuted. On his own evidence: baseline 0.847 established; "
     "S2 0.525/0.379 contested.",
     "The system never says 'unsupported' here. It says 'contested' under every setting, and 'established' on "
     "his own evidence in the baseline. 'Unsupported' would be an honest word for 1978 and is not reached: with "
     "S2 belief falls under 1/2, but three reports and a review keep it over 1/4.",
     "C9_03_04, C9_06_07, S_never_refuted_s2"),
    ("C9-13", "Maloff 1978: a late dissent against chemiosmosis that the field passed over",
     "Chemiosmosis stayed accepted; the giant-mitochondria result was not taken up.",
     "None verified. One 1990 paper is borderline: it names no report and its direction is not settled.",
     "Maloff counts against chemiosmosis at full weight in every year under every setting in STRICT. With S2 it "
     "is what takes chemiosmosis from 'established' in 1977 (0.806) to 'unsupported' in 1978 (0.774); left out, "
     "1978 reads 0.809 established.",
     "No. Here 'unsupported' lands on the idea that won. The dropped item is a refutation nobody answered in "
     "print, and it keeps voting.",
     "C9_12, C9_13, C9_03_04, maloff_decides_1978"),
]


def write_if_changed(name: str, header: list[str], rows: list[list[str]]) -> None:
    """Write a TSV, leaving the file (and its modification time) alone when nothing changed."""
    OUT.mkdir(parents=True, exist_ok=True)
    path = OUT / name
    lines = ["\t".join(header)] + ["\t".join(str(c) for c in r) for r in rows]
    for line in lines:
        assert "\n" not in line, line
    text = "\n".join(lines) + "\n"
    if path.exists() and path.read_text() == text:
        print(f"unchanged {path.relative_to(ROOT)}")
        return
    path.write_text(text)
    print(f"wrote {path.relative_to(ROOT)} ({len(rows)} rows)")


def cases() -> list[dict]:
    with P11.open() as f:
        return list(csv.DictReader(f, delimiter="\t"))


def main() -> None:
    cs = cases()
    assert [c["id"] for c in cs] == list(PREDICTED), "predictions must cover every case, in order"
    write_if_changed("attack_kinds.tsv", ["attack_id", "world", "kind", "sentence", "confidence", "note"],
                     [list(k) for k in KINDS])
    write_if_changed(
        "predicted.tsv",
        ["id", "mark_baseline_program11", "pred_S1", "pred_S2", "pred_S3", "pred_S4", "pred_all_on", "reasoning"],
        [[c["id"], c["mark_attack"], *PREDICTED[c["id"]]] for c in cs])
    assert list(GRID) == [c["id"] for c in cs]
    for c in cs:
        assert mark_of(c["id"], "baseline") == c["mark_attack"], f"baseline differs from program 11: {c['id']}"
    write_if_changed("grid.tsv", ["id", "config", "observed", "mark", "predicted_mark", "matched_prediction", "test"],
                     grid_rows(cs))
    write_if_changed(
        "end_year_rows.tsv",
        ["id", "title", "end_year_changed_todays_mark", "mark_today", "mark_end_year", "mark_attack_baseline",
         "best_new_mark", "best_new_mark_under", "mark_S1", "mark_S2", "mark_S3", "mark_S4", "mark_all_on",
         "end_year_run_on_this_record", "observed_end_year", "observed_attack_baseline", "observed_best_new", "note"],
        end_year_rows(cs))
    write_if_changed(
        "dropped.tsv",
        ["id", "idea", "what_history_says", "attacking_paper_in_print", "what_the_system_gives",
         "does_unsupported_read_as_honest", "test"],
        [list(d[:6]) + [f"{LEAN}: {d[6]}"] for d in DROPPED])
    for config in CONFIGS:
        marks = [mark_of(c["id"], config) for c in cs]
        print(config, {m: marks.count(m) for m in ["PASS", "FAIL", "SILENT", "INEXPRESSIBLE"]})
    missed = [(c["id"], k) for c in cs for k in PRED_COL if mark_of(c["id"], k) != PREDICTED[c["id"]][PRED_COL[k]]]
    print("predictions missed:", missed)


if __name__ == "__main__":
    main()
