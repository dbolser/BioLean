# /// script
# requires-python = ">=3.10"
# dependencies = []
# ///
"""Program 11b, case study "sirtuins": write the tables in data/stress/11b/sirtuins/.

    uv run scripts/stress/attack2_sirtuins.py            # write stage 1 if missing, then stage 2
    uv run scripts/stress/attack2_sirtuins.py --check    # also re-check every quote on Europe PMC

Stage 1 (pre-registration): `attack_kinds.tsv` and `predicted.tsv`. Both were written and saved on
2026-11-14 BEFORE any Lean was run under a new rule. This script never overwrites them: if they
exist it only checks that they still equal the constants below.

Stage 2 (after the run): `grid.tsv`, `end_year_rows.tsv`, `dropped.tsv`, from the numbers pinned as
theorems in BioLean/Stress/Attack2/Sirtuins.lean (each row names its theorem). This script does not
run Lean; it checks that every theorem it names is in that file.

Result (2026-11-14), PASS / FAIL / SILENT / INEXPRESSIBLE over the 17 cases: baseline 11, 2, 4, 0 (as
program 11); S1 alone 11, 1, 5, 0; S2 alone 11, 1, 5, 0; S3 alone and S4 alone 11, 2, 4, 0 (identical
to the baseline); S1+S2+S3 11, 1, 5, 0; all on 9, 4, 4, 0. No case becomes PASS under any setting.
All 119 predicted marks matched; they were worked out by hand from the rules.

Second reader (2026-11-14). The eight item-attack kinds were read again from the sixteen abstracts:
no kind changed, so stage 1 is as it was written. The marks were recounted from grid.tsv and each
against its theorem: the counts above stand. Flipping a doubtful kind: Burnett on the fly paper to
method changes 5 of 455 verdicts and one case mark (S15 under S2); Zhao 2019 to nonreplication
changes 3 verdicts and no case mark; Burnett on the low-copy line changes none. The S2 gain on S15 is
not a double count. Two S15 rows of the grid say so; no mark was changed.

Re-check (2026-11-19), by a third reader. The sixteen abstracts were fetched again and every kind read
again: no kind changed, every abstract and title sentence is in the record, the Lean file checks, the
counts above stand, and the "correct" column equals program 11's. ONE CORRECTION: flipping Zhao 2019
to nonreplication does move a case mark. S13 is marked on strengths, not verdicts, and under S1+S2+S3
Burnett's attack on the 2001 paper then gets stronger from 2013 to 2019 (0.226 to 0.327), so S13 would
be FAIL there (theorem zhao_as_nonreplication_S13). The S13 rows for S2 and S1+S2+S3 now say so; no
mark was changed, because the curated kind (method) stands: Zhao 2019's full text reports the
extension again with FUdR in the medium. All the doubtful kinds flipped at once change 8 of 455
verdicts and two case marks (S15 under S2, S13 under S1+S2+S3). Read in the full text on Europe PMC
this time: the Rizki 2011 sentence (PMC3164695), and in Zhao 2019 (PMC6841690) the three FUdR
sentences and that Burnett's low-copy line is pkIs1642 of Viswanathan 2005.

Papers. The sixteen attacking papers were looked up through the Europe PMC REST API on 2026-11-14
for this run, and each abstract was read for the kind. `--check` fetches them again and checks that
every sentence marked "abstract" or "title" is a substring of the record. Sentences marked "full
text (program 11)" are copied from data/stress/11/sirtuins/attacks.tsv, where program 11 checked
them against the full text; they were NOT re-read in this run. The requests carry a generic
User-Agent and nothing else. The "correct" column of program 11 is read, never changed.
"""
from __future__ import annotations

import argparse
import csv
import html
import json
import re
import sys
import time
import urllib.parse
import urllib.request
from pathlib import Path

ROOT = Path(__file__).resolve().parents[2]
P11 = ROOT / "data" / "stress" / "11" / "sirtuins"
OUT = ROOT / "data" / "stress" / "11b" / "sirtuins"
EPMC = "https://www.ebi.ac.uk/europepmc/webservices/rest"
UA = {"User-Agent": "python-urllib"}

# ----------------------------------------------------------------------------------------------
# Stage 1a. The kind of every attack.
# Key: (attack id, aim). The same id is an undercut in one world and a contradiction in another.
# Value: kind, attacking paper(s), sentence, where the sentence is from, confidence, hard to call, note.
# ----------------------------------------------------------------------------------------------

BURNETT = "PMID 21938067 (Burnett 2011)"
ZHAO = "PMID 31704915 (Zhao 2019)"
ZHAO_ABS = (
    "in a fln-2(+) background, sir-2.1 over-expression causes an FUDR (DNA synthesis inhibitor)-dependent "
    "reduction in pharyngeal infection and increase in lifespan"
)
ZHAO_WHY = (
    "HARD TO CALL. Zhao reproduces the extension when FUdR is in the medium, so it is not a failed "
    "replication under the old conditions; sir-2.1 is still the cause, so the result is not re-read as "
    "something else. What it shows is a condition of the old method that the old paper did not control. "
    "The other reading is nonreplication (no extension without FUdR). Program 11 itself notes that Zhao "
    "'calls FUdR a confound and does not say the old result is void'"
)
AIM = "the aim decides the kind (Kinds.fromAims)"

KIND: dict[tuple[str, str], tuple[str, str, str, str, str, str, str]] = {
    # ---- attacks on an item: the curator's reading ----
    ("fluor>howitz", "item Howitz 2003 (PMID 12939617) of actH"): (
        "reidentify",
        "PMID 15749705 (Borra 2005); also PMID 15684413, 19843076, 20061378",
        "resveratrol activation was completely dependent on the presence of a covalently attached fluorophore",
        "abstract", "high", "no",
        "The measured activation is re-read as a property of the fluorophore-tagged substrate. Beher 2009 "
        "(abstract): 'recent reports indicate that this finding might be an experimental artifact'. "
        "Kaeberlein 2005, Beher 2009 and Pacholec 2010 also report a direct null on substrates without the "
        "fluorophore, which is a failed replication. Either reading counts against the claim under S2",
    ),
    ("fluor>milne", "item Milne 2007 (PMID 18046409) of actSRT"): (
        "reidentify",
        "PMID 20061378 (Pacholec 2010)",
        "we provide evidence that these compounds directly interact with fluorophore-containing peptide substrates",
        "abstract", "high", "no",
        "Same abstract: the compounds 'do not lead to apparent activation of SIRT1 with native peptide or "
        "full-length protein substrates'. Re-identification and a direct null in one paper",
    ),
    ("bg>tissenbaum", "item Tissenbaum and Guarente 2001 (PMID 11242085) of sirW"): (
        "reidentify", BURNETT,
        "Instead, longevity co-segregated with a second-site mutation affecting sensory neurons",
        "abstract", "high", "no",
        "The longevity of the high-copy line is re-read as the effect of another mutation",
    ),
    ("bg>viswanathan", "item Viswanathan 2005 (PMID 16256736) of sirW"): (
        "nonreplication", BURNETT,
        "Outcrossing of a line with low-copy-number sir-2.1 overexpression also abrogated longevity",
        "abstract", "medium", "yes, harmless",
        "The abstract names no other cause for this line, so it is a failed replication after outcrossing "
        "rather than a re-identification. Reidentify is the other reading; both act alike under S2. That the "
        "low-copy line is the one of Viswanathan 2005 is from the full text (program 11 record)",
    ),
    ("bg>rogina", "item Rogina and Helfand 2004 (PMID 15520384) of sirF"): (
        "reidentify", BURNETT,
        "was long-lived relative to wild-type controls, as previously reported, but was not long-lived relative "
        "to the appropriate transgenic controls, and nor was a new line with stronger overexpression of dSir2",
        "abstract", "medium", "yes",
        "HARD TO CALL, and it matters (S15 under S2). 'The wrong controls' has the form of a method critique. "
        "Read as reidentify because Burnett reproduces the old difference, shows it is not due to dSir2 "
        "('the mutagenic effects of transgene insertions', same abstract), and adds a null in a new line: "
        "that is a finding against the claim, not only a doubt about the old method. Read as method, S2 adds "
        "nothing against the fly claim",
    ),
    ("zhao>tissenbaum", "item Tissenbaum and Guarente 2001 (PMID 11242085) of sirW"): (
        "method", ZHAO, ZHAO_ABS, "abstract", "medium", "yes",
        ZHAO_WHY + ". Full text (program 11): 'The third was the use of FUDR, which as we show here is required "
        "for sir-2.1(oe) to increase lifespan'",
    ),
    ("zhao>viswanathan", "item Viswanathan 2005 (PMID 16256736) of sirW"): (
        "method", ZHAO, ZHAO_ABS, "abstract", "medium", "yes",
        ZHAO_WHY + ". Full text (program 11): 'we observed that the longevity of the non-outcrossed pkIs1642 "
        "strain was, again, FUDR dependent'",
    ),
    ("zhao>vg", "item Viswanathan and Guarente 2011 (PMID 21938026) of resid"): (
        "method", ZHAO, ZHAO_ABS, "abstract", "low", "yes",
        ZHAO_WHY + ". The aim is the curator's reading: Zhao does not say the 2011 reply is void",
    ),
    ("zhao>vg", "item Viswanathan and Guarente 2011 (PMID 21938026) of sirW"): (
        "method", ZHAO, ZHAO_ABS, "abstract", "low", "yes",
        ZHAO_WHY + ". Variant worlds only: the 2011 reply entered as a supporting item of the worm claim",
    ),
    ("probe>zhao", "item Zhao 2019 (PMID 31704915) of zhao"): (
        "method", "none (SYNTHETIC probe)", "no paper: 'SYNTHETIC probe: some criticism of Zhao 2019'",
        "program 11 Lean file", "low", "cannot be judged",
        "No paper, so no kind can be read. Entered as method, which is what the evaluator assumes for an item "
        "attack with no kind. Not used in any case",
    ),
    # ---- attacks on an attack: kind reply, by the aim ----
    ("dai>fluorSRT", "attack fluor>milne"): (
        "reply", "PMID 20702418 (Dai 2010)",
        "are at odds with a recent claim that complex formation between STACs and fluorophore-labeled peptides "
        "plays a role in the activation of SIRT1",
        "abstract", "high", "no", AIM + ". The abstract names Pacholec 2010",
    ),
    ("allo>fluorRes", "attack fluor>howitz"): (
        "reply", "PMID 23471411 (Hubbard 2013)",
        "specific hydrophobic motifs found in SIRT1 substrates such as PGC-1α and FOXO3a facilitate SIRT1 "
        "activation by STACs",
        "abstract", "medium", "no",
        AIM + ". The abstract names neither resveratrol nor the attacking papers ('controversy exists around "
        "the mechanism'); that resveratrol is covered is from the full text (program 11 record)",
    ),
    ("allo>fluorSRT", "attack fluor>milne"): (
        "reply", "PMID 23471411 (Hubbard 2013)",
        "was critical for activation by all previously reported STAC scaffolds",
        "abstract", "medium", "no", AIM + ". Same statement, second aim",
    ),
    ("seq>fluorRes", "attack fluor>howitz"): (
        "reply", "PMID 23524286 (Lakshminarasimhan 2013)",
        "Resveratrol stimulated deacetylation of a small set of sites and inhibited deacetylation of another "
        "set, whereas most substrates were hardly affected",
        "abstract", "medium", "no",
        AIM + ". A partial answer: it also reports that most natural substrates are not activated",
    ),
    ("resid>bgW", "attack bg>tissenbaum"): (
        "reply", "PMID 24077178 (Schmeisser 2013); also PMID 21938026, 23870130",
        "In contrast with recent observations, here we find that overexpression of sir-2.1, the ortholog of "
        "mammalian SirT1, does extend Caenorhabditis elegans lifespan",
        "abstract", "low", "yes",
        AIM + ". LOW because what the three papers answer is Burnett's null after outcrossing, not the "
        "second-site mutation this attack reports. Viswanathan and Guarente 2011 has no abstract on Europe PMC; "
        "its first paragraph CONCEDES the mutation (program 11 record, second hand). Schmeisser 2013 is a "
        "repeat with the opposite result, which is a failed replication of the attacker, not a reply to the "
        "re-identification. Mouchiroud 2013's abstract does not state the finding (full text, program 11)",
    ),
    ("rizki>bgWlow", "attack bg>viswanathan"): (
        "reply", "PMID 21909281 (Rizki 2011)",
        "we outcrossed the pkIs1642 strain and showed that it continues to extend lifespan compared to its "
        "transgenic control",
        "full text (program 11)", "low", "yes",
        AIM + ". The abstract does not state this finding; the sentence is program 11's from the full text and "
        "was not re-read here. Published three weeks before Burnett 2011, so it does not name it: the same "
        "experiment with the opposite result, which is a counter-replication rather than a reply",
    ),
    ("rizki>bgWlow", "attack bg>tissenbaum"): (
        "reply", "PMID 21909281 (Rizki 2011)",
        "we outcrossed the pkIs1642 strain and showed that it continues to extend lifespan compared to its "
        "transgenic control",
        "full text (program 11)", "low", "yes",
        AIM + ". Variant world wContra only, where Burnett is one contradiction of the worm claim. As above",
    ),
    ("induc>bgF", "attack bg>rogina"): (
        "reply", "PMID 24036492 (Whitaker 2013); also PMID 23246004, 23765091",
        "Using the two transgenic dSir2 lines that were reported not to extend life span, we are able to show "
        "significant life span extension when dSir2 expression is induced between 2 and 5-fold",
        "abstract", "medium", "no",
        AIM + ". Banerjee 2012 (abstract): 'negates the effects of background genetic mutations'. Hoffmann "
        "2013 (abstract): 'when compared to genetically identical controls'. Mostly new experiments built to "
        "escape the criticism; only Whitaker 2013 re-tests the criticised lines. In wBauer the statement also "
        "holds Bauer 2009; in wFly1 it lacks Hoffmann 2013",
    ),
    ("zhao>bgW", "attack bg>tissenbaum"): (
        "reply", ZHAO,
        "We show how fln-2 variation explains previous discrepancies involving effects of sir-2.1",
        "abstract", "high", "no",
        AIM + ". In substance a re-identification of Burnett's null (his outcrossed strains carried a "
        "suppressor), but it is aimed at an attack, so the kind is reply",
    ),
    ("pooled>fluorRes", "attack fluor>howitz"): (
        "reply", "PMID 23471411 (Hubbard 2013) and PMID 23524286 (Lakshminarasimhan 2013)",
        "Thus, SIRT1 can be directly activated through an allosteric mechanism common to chemically diverse STACs",
        "abstract", "medium", "no",
        AIM + ". Variant world wPooled only: the two answering papers as one statement",
    ),
    ("zhao>nullW", "attack null>sirW"): (
        "reply", ZHAO,
        "We show how fln-2 variation explains previous discrepancies involving effects of sir-2.1",
        "abstract", "medium", "no", AIM + ". Variant world Twice.wt only",
    ),
    ("self>bgF", "attack bg>rogina"): (
        "reply", "none of its own: the fly claim's five papers (PMID 15520384, 19851477, 23246004, 23765091, 24036492)",
        "no sentence: an encoding probe in which the claim itself answers its attacker",
        "program 11 Lean file", "low", "cannot be judged",
        AIM + ". Variant world wSelf only (a cycle). Not a reading of any paper",
    ),
    # ---- attacks on a whole statement: kind contradiction, by the aim ----
    ("fluor>howitz", "statement actH"): (
        "contradiction", "PMID 19843076 (Beher 2009); also PMID 15684413, 15749705, 20061378",
        "Resveratrol is not a direct activator of SIRT1 enzyme activity",
        "title", "high", "no", AIM + ". Variant world wContra only",
    ),
    ("fluor>milne", "statement actSRT"): (
        "contradiction", "PMID 20061378 (Pacholec 2010)",
        "SRT1720, SRT2183, SRT1460, and resveratrol are not direct activators of SIRT1",
        "title", "high", "no", AIM + ". Variant world wContra only",
    ),
    ("bg>tissenbaum", "statement sirW"): (
        "contradiction", BURNETT,
        "standardization of genetic background and the use of appropriate controls abolished the apparent "
        "effects in both C. elegans and Drosophila",
        "abstract", "medium", "no",
        AIM + ". Variant world wContra only. MEDIUM: the same abstract says 'Our findings do not rule out a "
        "role for sirtuins in determination of metazoan lifespan'",
    ),
    ("bg>rogina", "statement sirF"): (
        "contradiction", BURNETT,
        "standardization of genetic background and the use of appropriate controls abolished the apparent "
        "effects in both C. elegans and Drosophila",
        "abstract", "medium", "no", AIM + ". Variant world wContra only. As above",
    ),
    ("null>sirW", "statement sirW"): (
        "contradiction", BURNETT,
        "standardization of genetic background and the use of appropriate controls abolished the apparent "
        "effects in both C. elegans and Drosophila",
        "abstract", "medium", "no",
        AIM + ". Variant world Twice.wt only: Burnett entered twice, as undercut and as contradiction",
    ),
    ("null>sirF", "statement sirF"): (
        "contradiction", BURNETT,
        "standardization of genetic background and the use of appropriate controls abolished the apparent "
        "effects in both C. elegans and Drosophila",
        "abstract", "medium", "no", AIM + ". Variant world Twice.wt only",
    ),
    ("null>actH", "statement actH"): (
        "contradiction", "PMID 19843076 (Beher 2009) and PMID 20061378 (Pacholec 2010)",
        "resveratrol does not activate SIRT1 in vitro in the presence of either a p53-derived peptide substrate "
        "or acetylated PGC-1alpha isolated from cells",
        "abstract", "high", "no",
        AIM + ". Variant world wNull only. The same two papers also sit in the attacker of fluor>howitz",
    ),
}

HOWITZ = "item Howitz 2003 (PMID 12939617) of actH"
MILNE = "item Milne 2007 (PMID 18046409) of actSRT"
TISS = "item Tissenbaum and Guarente 2001 (PMID 11242085) of sirW"
VISW = "item Viswanathan 2005 (PMID 16256736) of sirW"
ROG = "item Rogina and Helfand 2004 (PMID 15520384) of sirF"
VG_RESID = "item Viswanathan and Guarente 2011 (PMID 21938026) of resid"
VG_SIRW = "item Viswanathan and Guarente 2011 (PMID 21938026) of sirW"

LINK1 = [("fluor>howitz", HOWITZ), ("fluor>milne", MILNE), ("bg>tissenbaum", TISS), ("bg>viswanathan", VISW),
         ("bg>rogina", ROG)]
LINK2 = [("dai>fluorSRT", "attack fluor>milne"), ("allo>fluorRes", "attack fluor>howitz"),
         ("allo>fluorSRT", "attack fluor>milne"), ("seq>fluorRes", "attack fluor>howitz"),
         ("resid>bgW", "attack bg>tissenbaum"), ("rizki>bgWlow", "attack bg>viswanathan"),
         ("induc>bgF", "attack bg>rogina")]
ZFLN = ("zhao>bgW", "attack bg>tissenbaum")
ZVG = ("zhao>vg", VG_RESID)
ZTISS = ("zhao>tissenbaum", TISS)
ZVIS = ("zhao>viswanathan", VISW)

# Every world of BioLean/Stress/Attack/Sirtuins.lean that has attacks, in file order. `w0` has none.
# The `without w id` and `reKind w ..` worlds hold the attacks of `w` (one left out, or kinds of
# EVIDENCE moved); they need no rows of their own.
WORLDS: list[tuple[str, list[tuple[str, str]]]] = [
    ("w (main)", LINK1 + LINK2 + [ZFLN, ZVG, ZTISS, ZVIS]),
    ("w1", LINK1),
    ("w2", LINK1 + LINK2),
    ("w3only", LINK1 + LINK2 + [ZVG]),
    ("wPooled", [("fluor>howitz", HOWITZ), ("pooled>fluorRes", "attack fluor>howitz")]),
    ("wPach", [("fluor>howitz", HOWITZ), ("allo>fluorRes", "attack fluor>howitz"),
               ("seq>fluorRes", "attack fluor>howitz")]),
    ("AsSupport.ws", LINK1 + [ZTISS, ZVIS, ("zhao>vg", VG_SIRW)]),
    ("wContra", [("fluor>howitz", "statement actH"), ("fluor>milne", "statement actSRT"),
                 ("bg>tissenbaum", "statement sirW"), ("bg>rogina", "statement sirF"),
                 ("dai>fluorSRT", "attack fluor>milne"), ("allo>fluorRes", "attack fluor>howitz"),
                 ("allo>fluorSRT", "attack fluor>milne"), ("seq>fluorRes", "attack fluor>howitz"),
                 ("resid>bgW", "attack bg>tissenbaum"), ("rizki>bgWlow", "attack bg>tissenbaum"),
                 ("induc>bgF", "attack bg>rogina"), ZFLN, ZVG]),
    ("Twice.wt", [("bg>tissenbaum", TISS), ("bg>viswanathan", VISW), ("bg>rogina", ROG),
                  ("null>sirW", "statement sirW"), ("null>sirF", "statement sirF"),
                  ("zhao>nullW", "attack null>sirW"), ("zhao>vg", VG_SIRW), ZTISS, ZVIS]),
    ("wSelf", [("bg>rogina", ROG), ("self>bgF", "attack bg>rogina")]),
    ("wBauer", [("bg>rogina", ROG), ("induc>bgF", "attack bg>rogina")]),
    ("wFly1", [("bg>rogina", ROG), ("induc>bgF", "attack bg>rogina")]),
    ("wNull", [("fluor>howitz", HOWITZ), ("allo>fluorRes", "attack fluor>howitz"),
               ("seq>fluorRes", "attack fluor>howitz"), ("null>actH", "statement actH")]),
    ("w.add xZhao (probe)", [("probe>zhao", "item Zhao 2019 (PMID 31704915) of zhao")]),
]

KIND_COLS = ["attack_id", "world", "aim", "kind", "attacking_paper", "sentence", "sentence_from", "confidence",
             "hard_to_call", "note"]


def kind_rows() -> list[list[str]]:
    rows = []
    for world, attacks in WORLDS:
        for aid, aim in attacks:
            kind, paper, sentence, src, conf, hard, note = KIND[(aid, aim)]
            rows.append([aid, world, aim, kind, paper, sentence, src, conf, hard, note])
    return rows


# ----------------------------------------------------------------------------------------------
# Stage 1b. Predicted marks, written before any run under a new rule.
# Configurations: baseline (program 11 as built), S1, S2, S3, S4 alone, S1+S2+S3 (strength = belief),
# all (S1+S2+S3 and strength = belief minus disbelief).
# ----------------------------------------------------------------------------------------------

CONFIGS = ["baseline", "S1", "S2", "S3", "S4", "S1+S2+S3", "all"]
P, F, S = "PASS", "FAIL", "SILENT"

# Marking rules fixed in advance for the three cases whose "correct" is a shape, not a verdict.
RULE_S12 = ("PASS only if Tissenbaum 2001 keeps at most half of its weight in 2011 (at most 7/20) and more "
            "than 0. Program 11 marked 79 percent kept as FAIL ('the attack does too little')")
RULE_S13 = ("PASS only if all three show between 2013 and 2019: the 2011 reply paper loses weight; Burnett's "
            "attack on the 2001 paper gets weaker; both old papers lose weight")
RULE_S16 = ("PASS only if Rogina 2004 falls in 2011, rises again by 2013, and in 2013 is still strictly below "
            "its original 7/10 ('partly returns')")

# id -> (marks in CONFIGS order, marking rule or '', one line of reasoning)
PRED: dict[str, tuple[list[str], str, str]] = {
    "S01": ([P] * 7, "", "No attacking paper exists by 2004. Timing is proved for every setting (Rules.opinionAt_before)"),
    "S02": ([P] * 7, "", "No reply exists by 2005, so S1 and S4 change nothing; S2 leaves the undercut in place. Howitz 2003 stays 1/2 to 1/6"),
    "S03": ([P] * 7, "", "The weight still comes back in part and never above 1/2. Expected in 2013: baseline 2/5; S1 3/14 (two replies of count 1 against four papers of count 4: 4/7 left); all 5/14 (4/7 minus 2/7)"),
    "S04": ([S] * 7, "", "Correct is contested. S2 adds disbelief (expected 5/8) but the undercut still takes the support (expected belief 1/16, under the 1/4 floor): the same four papers lower belief and raise disbelief, so the claim is unsupported, not contested"),
    "S05": ([S] * 7, "", "Correct is contested. Expected: S1 3/14 and 0; S2 8/23 and 3/23; S1+S2+S3 9/86 and 44/86; all 25/88 and 18/88. Each misses one of the two 1/4 floors"),
    "S06": ([S] * 7, "", "Correct is contested. One attacking paper against two replies. Expected: S1 3/8 and 0; S2 49/121 and 9/121; all 1/2 and 0 (attack cancelled outright: belief 1/4 minus disbelief 1/2)"),
    "S07": ([P] * 7, "", "No attack is aimed at the claim: every setting gives today's core"),
    "S08": ([P] * 7, "", "No attack is aimed at the claim"),
    "S09": ([P] * 7, "", "No attack is aimed at the claim"),
    "S10": ([P] * 7, "", "No attack is aimed at the claim"),
    "S11": ([P] * 7, "", "No attack is aimed at the claim"),
    "S12": ([F] * 7, RULE_S12, "Expected weight of Tissenbaum 2001 in 2011: baseline, S2, S3, S4 553/1000 (79 percent kept); S1 and S1+S2+S3 7/17 (59 percent: better, still over half); all 7/10 (the conceding reply cancels the attack outright: worse)"),
    "S13": ([P, P, P, P, P, P, F], RULE_S13, "S1: Burnett's attack on the 2001 paper goes about 0.226 to 0.220, so both directions still show, barely. all: that attack is already 0 in 2013 (belief 7/31 minus disbelief 21/31), so Zhao's answer to Burnett cannot show"),
    "S14": ([S] * 7, "", "Correct is contested. Zhao is read as method, so S2 adds only Burnett's answered attack (expected about 0.26 for, 0.16 against). S1 about 0.25 and 0; S1+S2+S3 about 0.17 and 0.34; all about 0.35 and 0. Unsupported each time"),
    "S15": ([F, S, S, F, F, S, F], "", "Correct is contested; baseline reads established at 0.804. S1: Burnett's attack keeps 7/31 against three replies, Rogina 2004 falls to about 0.54, claim about 0.78: unsupported. S2: Burnett counts once against (strength 7/80), claim about 0.789: unsupported. all: the attack is cancelled outright, claim back at 14/17: established"),
    "S16": ([P, P, P, P, P, P, F], RULE_S16, "S1: 21/100, then 7/17, then about 0.54: the shape asked for. all: one reply of equal weight cancels the attack in 2012 (7/17 minus 7/17), so Rogina 2004 is back at exactly 7/10: returns in full, not in part"),
    "S17": ([P] * 7, "", "Rules.reinstate_of_defends holds for every setting under World.defends, which depends on the world and not on the rules"),
}

PRED_COLS = ["id", "year asked", "correct"] + [f"pred_{c}" for c in CONFIGS] + ["marking_rule", "reasoning"]


def p11_cases() -> list[dict[str, str]]:
    with open(P11 / "cases.tsv", newline="") as f:
        return list(csv.DictReader(f, delimiter="\t"))


def pred_rows() -> list[list[str]]:
    rows = []
    for c in p11_cases():
        marks, rule, why = PRED[c["id"]]
        assert marks[0] == c["mark_attack"], (c["id"], marks[0], c["mark_attack"])  # baseline is program 11's mark
        rows.append([c["id"], c["year asked"], c["correct"]] + marks + [rule, why])
    return rows


# ----------------------------------------------------------------------------------------------
# Stage 2. What was observed, from the theorems of BioLean/Stress/Attack2/Sirtuins.lean.
# Marks are against the UNCHANGED "correct" column of program 11, with the three marking rules above.
# ----------------------------------------------------------------------------------------------

GRID: dict[tuple[str, str], tuple[str, str, str]] = {}   # (case id, config) -> (observed, mark, theorems)


def put(cid: str, cfgs: str | list[str], obs: str, mark: str, thm: str) -> None:
    for cfg in (CONFIGS if cfgs == "every" else cfgs):
        assert (cid, cfg) not in GRID and cfg in CONFIGS, (cid, cfg)
        GRID[(cid, cfg)] = (obs, mark, thm)


AS_BASE = ["baseline", "S3", "S4"]          # S3 and S4 alone are the baseline exactly (s3_s4_alone_are_baseline)
S1ISH = ["S1", "S1+S2+S3"]                  # the strengths and item weights are those of S1
INERT = "s3_s4_alone_are_baseline"

put("S01", "every", "Howitz 2003 weight 1/2 of 1/2; the claim equals its un-attacked opinion (proved for every setting, not only these seven)", P, "S01_every_setting, S02_S03_howitz")
put("S02", AS_BASE + ["S1"], "Howitz 2003: 1/2 to 1/6. The attack has strength 2/3; no reply exists yet", P, "S02_S03_howitz, S03_attack")
put("S02", ["S2", "S1+S2+S3", "all"], "Howitz 2003: 1/2 to 1/6, as the baseline. The attack has strength 2/3 and now also counts against the claim (disbelief 5/8, see S04)", P, "S02_S03_howitz, S03_attack, S04_2005")
put("S03", AS_BASE + ["S2"], "Howitz 2003: 1/8 in 2009, 1/10 from 2010 to 2012, 2/5 from 2013 (original 1/2). The attack falls from 4/5 to 1/5. Never above 1/2", P, "S02_S03_howitz, S03_attack, never_above")
put("S03", S1ISH, "Howitz 2003: 1/8 in 2009, 1/10 from 2010 to 2012, 3/14 (0.214) from 2013. The attack falls from 4/5 to 4/7: the two replies add, so less comes back than in the baseline. Never above 1/2", P, "S02_S03_howitz, S03_attack, never_above")
put("S03", ["all"], "Howitz 2003: 1/8 in 2009, 1/10 from 2010 to 2012, 5/14 (0.357) from 2013. The attack falls from 4/5 to 2/7 (belief 4/7 minus disbelief 2/7). Never above 1/2", P, "S02_S03_howitz, S03_attack, never_above")
put("S04", AS_BASE + ["S1"], "unsupported, belief 1/6, disbelief 0", S, "S04_2005, S04_2005_verdicts")
put("S04", ["S2", "S1+S2+S3", "all"], "unsupported, belief 1/16, disbelief 5/8. The disbelief is there now, but the same papers took the support first: belief is under the 1/4 floor", S, "S04_2005, S04_2005_verdicts, actH_never_any_verdict")
put("S05", AS_BASE, "unsupported, belief 2/5, disbelief 0", S, "S05_2026, S05_2026_verdicts")
put("S05", ["S1"], "unsupported, belief 3/14 (0.214), disbelief 0", S, "S05_2026, S05_2026_verdicts")
put("S05", ["S2"], "unsupported, belief 8/23 (0.348), disbelief 3/23 (0.130)", S, "S05_2026, S05_2026_verdicts")
put("S05", ["S1+S2+S3"], "unsupported, belief 9/86 (0.105), disbelief 22/43 (0.512)", S, "S05_2026, S05_2026_verdicts")
put("S05", ["all"], "unsupported, belief 25/88 (0.284), disbelief 9/44 (0.205): the nearest to contested, 0.045 short on disbelief", S, "S05_2026, S05_2026_verdicts")
put("S06", AS_BASE, "unsupported, belief 7/16, disbelief 0. Milne 2007: 1/2, then 3/8 in 2010, 7/16 from 2013", S, "S06_2026, S06_2026_verdicts, S06_milne")
put("S06", ["S1"], "unsupported, belief 3/8, disbelief 0. Milne 2007: 1/2, then 1/3 in 2010, 3/8 from 2013", S, "S06_2026, S06_2026_verdicts, S06_milne")
put("S06", ["S2"], "unsupported, belief 49/121 (0.405), disbelief 9/121 (0.074)", S, "S06_2026, S06_2026_verdicts")
put("S06", ["S1+S2+S3"], "unsupported, belief 9/29 (0.310), disbelief 5/29 (0.172). From 2010 to 2012 it reads contested, exactly 1/4 and 1/4", S, "S06_2026, S06_2026_verdicts, srt_2010, changed_verdicts")
put("S06", ["all"], "unsupported, belief 1/2, disbelief 0. The attack is cancelled outright (belief 1/4 minus disbelief 1/2): Milne 2007 is 1/2 in every year, as if Pacholec 2010 had not been published", S, "S06_2026, S06_2026_verdicts, S06_milne")
UNTOUCHED = "lifespan_claims_untouched, S07_S11_verdicts"
put("S07", "every", "contested, belief 7/17, disbelief 7/17 (nothing is aimed at it: today's core under every setting)", P, UNTOUCHED)
put("S08", "every", "contested, belief 7/12, disbelief 7/24 (nothing is aimed at it)", P, UNTOUCHED)
put("S09", "every", "contested, belief 7/17, disbelief 7/17 (nothing is aimed at it)", P, UNTOUCHED)
put("S10", "every", "refuted, belief 0, disbelief 7/8 (nothing is aimed at it)", P, UNTOUCHED)
put("S11", "every", "unsupported, belief 7/10, disbelief 0 (nothing is aimed at it)", P, UNTOUCHED)
put("S12", AS_BASE + ["S2"], "Tissenbaum 2001: 7/10 to 553/1000 in 2011 (79 percent kept). Burnett's attack on it has strength 21/100. RE-CHECK: the FAIL comes from the placement, not a rule. With the conceding 2011 reply not entered as an answer, the 2001 paper keeps 30 percent under every setting", F, "S12_S13_tissenbaum, S12_S13_burnett, conceding_reply_out_2011")
put("S12", S1ISH, "Tissenbaum 2001: 7/10 to 7/17 (0.412) in 2011 (59 percent kept). Burnett's attack on it has strength 7/17. Better than the baseline, still over half. RE-CHECK: the FAIL comes from the placement, not a rule. With the conceding 2011 reply not entered as an answer, the 2001 paper keeps 30 percent under every setting", F, "S12_S13_tissenbaum, S12_S13_burnett, one_reply_of_equal_weight, conceding_reply_out_2011")
put("S12", ["all"], "Tissenbaum 2001: 7/10 in 2011, unchanged (100 percent kept). Burnett's attack has strength 0: the authors' reply, which concedes the artefact, cancels it outright. The worm claim reads ESTABLISHED in 2011 at 14/17. Worse than the baseline. RE-CHECK: the FAIL comes from the placement, not a rule. With the conceding 2011 reply not entered as an answer, the 2001 paper keeps 30 percent under every setting", F, "S12_S13_tissenbaum, S12_S13_burnett, worm_2011, changed_verdicts, conceding_reply_out_2011")
put("S13", AS_BASE, "Both show. The reply paper: 7/10 to 21/100. Burnett's attack on the 2001 paper: 7/80 to 4977/140600 (0.088 to 0.035). Tissenbaum 2001: 0.639 to 0.203. Viswanathan 2005: 0.553 to 0.166. The claim: 0.750 to 0.312, unsupported", P, "S13_reply_paper, S12_S13_burnett, S12_S13_tissenbaum, S13_viswanathan, S13_claim")
put("S13", ["S2"], "Both show, with the baseline's weights and strengths. The claim: 0.704 for and 0.062 against, to 0.264 for and 0.155 against, unsupported. RE-CHECK: with Zhao 2019 read as a failed replication Burnett's attack still gets weaker, by 0.003 (0.088 to 0.085)", P, "S13_reply_paper, S12_S13_burnett, S12_S13_tissenbaum, S13_viswanathan, S13_claim, zhao_as_nonreplication_S13")
put("S13", ["S1"], "Both show, one of them barely. The reply paper: 7/10 to 21/100. Burnett's attack on the 2001 paper: 7/31 to 553/2512 (0.226 to 0.220). Tissenbaum 2001: 0.542 to 0.164. Viswanathan 2005: 0.412 to 0.124. The claim: 0.653 to 0.252, unsupported", P, "S13_reply_paper, S12_S13_burnett, S13_s1_still_shows, S12_S13_tissenbaum, S13_viswanathan, S13_claim")
put("S13", ["S1+S2+S3"], "Both show, one of them barely: weights and strengths as under S1. The claim: 0.526 for and 0.195 against, to 0.165 for and 0.344 against, unsupported. RE-CHECK: this PASS rests on reading Zhao 2019 as a method attack. Read as a failed replication, Burnett's attack on the 2001 paper gets STRONGER from 2013 to 2019 (0.226 to 0.327) and the mark would be FAIL", P, "S13_reply_paper, S12_S13_burnett, S13_s1_still_shows, S12_S13_tissenbaum, S13_viswanathan, S13_claim, zhao_as_nonreplication_S13")
put("S13", ["all"], "One direction only. The reply paper: 7/10 to 21/100. Both old papers: 7/10 to 21/100. Burnett's attack on the 2001 paper is 0 in 2013 and 0 in 2019, so Zhao's answer to Burnett has nothing left to weaken. The claim: 14/17 (ESTABLISHED in 2013) to 42/121 (0.347), unsupported", F, "S13_reply_paper, S12_S13_burnett, S12_S13_tissenbaum, S13_viswanathan, S13_claim, changed_verdicts")
put("S14", AS_BASE, "unsupported, belief 0.312, disbelief 0", S, "S14_2026, S14_2026_verdicts")
put("S14", ["S1"], "unsupported, belief 0.252, disbelief 0", S, "S14_2026, S14_2026_verdicts")
put("S14", ["S2"], "unsupported, belief 0.264, disbelief 0.155 (Burnett counted once, at strength 21/100)", S, "S14_2026, S14_2026_verdicts, s2_counters")
put("S14", ["S1+S2+S3"], "unsupported, belief 0.165, disbelief 0.344", S, "S14_2026, S14_2026_verdicts")
put("S14", ["all"], "unsupported, belief 42/121 (0.347), disbelief 0 (Burnett's two attacks are at 0; only Zhao's two method attacks are left). ESTABLISHED at 14/17 from 2011 to 2018", S, "S14_2026, S14_2026_verdicts, changed_verdicts")
put("S15", AS_BASE, "ESTABLISHED from 2013, belief 3556/4423 (0.804), disbelief 0", F, "S15_2026, S15_2026_verdicts")
put("S15", ["S1"], "unsupported, belief 749/962 (0.779), disbelief 0. Burnett's attack keeps 7/31 against three replies (baseline 7/80), so Rogina 2004 is 0.542, not 0.639", S, "S15_2026, S15_2026_verdicts, S16_rogina, S16_burnett")
put("S15", ["S2"], "unsupported, belief 0.789, disbelief 0.018. Burnett counts once against the claim, at strength 7/80. This rests on reading his fly attack as a re-identification; read as a method attack it is ESTABLISHED at 0.804 again. REVIEW: not a double count (Burnett 2011 is not an item of the fly claim in this record). The gain is thin: 0.018 of disbelief takes belief 0.011 under the 0.8 bar", S, "S15_2026, S15_2026_verdicts, s2_counters, fly_as_method, fly_as_method_every_verdict, no_paper_counted_twice")
put("S15", ["S1+S2+S3"], "unsupported, belief 0.731, disbelief 0.061. REVIEW: not a double count, and S1 carries this one without the kind: with Burnett's fly attack read as a method attack it is still unsupported, at 0.779", S, "S15_2026, S15_2026_verdicts, fly_as_method, fly_as_method_verdicts, no_paper_counted_twice")
put("S15", ["all"], "ESTABLISHED from 2012, belief 14/17 (0.824), disbelief 0. Burnett's attack is cancelled outright from 2012, so the claim is back at its un-attacked value", F, "S15_2026, S15_2026_verdicts, S16_burnett, changed_verdicts")
put("S16", AS_BASE + ["S2"], "Rogina 2004: 7/10, then 21/100 in 2011, 553/1000 in 2012, 511/800 from 2013. Never above 7/10", P, "S16_rogina, S16_burnett, never_above")
put("S16", S1ISH, "Rogina 2004: 7/10, then 21/100 in 2011, 7/17 (0.412) in 2012, 84/155 (0.542) from 2013. Never above 7/10", P, "S16_rogina, S16_burnett, never_above")
put("S16", ["all"], "Rogina 2004: 7/10, then 21/100 in 2011, then the full 7/10 from 2012. Banerjee 2012 alone (one paper against one) takes Burnett's attack to 0. It returns in full, not in part", F, "S16_rogina, S16_burnett, one_reply_of_equal_weight")
put("S17", "every", "No. All eight answering attacks pass World.defends, which does not depend on the rules, so under every setting none lowers a disputed claim's belief or raises its disbelief, in any year at any depth", P, "S17_every_setting")

END_YEAR: list[list[str]] = [
    ["id", "year asked", "correct", "mark_today", "end_year_program11", "end_year_mark_program11",
     "end_year_program11_was_run_on", "end_year_rerun_here", "end_year_rerun_mark", "end_year_changed_todays_mark",
     "attack_baseline", "attack_baseline_mark", "best_new_setting", "best_new", "best_new_mark", "pinned_in", "note"],
    ["S05", "2026", "Contested (see data/stress/11/sirtuins/cases.tsv)", P,
     "contested, belief 1/3, disbelief 1/2", P,
     "COPIED: program 10a's case R05 with its own five papers, not this record",
     "contested, belief 3/8, disbelief 1/2", P,
     "no: today's core is PASS with and without it. This row is one of the 27 where the end year does nothing, not one of the 21 where it changed the mark",
     "unsupported, belief 2/5, disbelief 0", S,
     "none: SILENT under every setting. Nearest is all on",
     "unsupported, belief 25/88 (0.284), disbelief 9/44 (0.205)", S,
     "no_end_year_here, end_year_S05, end_year_leaves_targets, S05_2026, S05_2026_verdicts",
     "RE-RUN HERE on this record: the seven papers of the dispute as today's core takes them (Core.actH), with the dates "
     "program 10a used: the year of a retraction notice (Weights10a.retractedIn, 15 papers) and its supersession table "
     "(two entries). No paper of this study is on either list, so no item has an end year and the result is today's core. "
     "The end year is right here only because it does nothing; attacks are silent because the refuting papers were "
     "re-entered as undercuts and the answers as replies"],
]

DROPPED: list[list[str]] = [
    ["id", "title", "qualifies", "history", "attacking_paper_on_record", "verdict_baseline", "verdict_all_on",
     "unsupported_reads_as_honest", "note"],
    ["S11", "Resveratrol extends lifespan in mice on a high-calorie diet", "no",
     "not dropped: one study (Baur 2006), no independent repeat found, still cited", "none, and none is needed",
     "unsupported, 7/10 and 0", "unsupported, 7/10 and 0", "yes",
     "The nearest candidate. The idea did not fall; it was never repeated. 'Unsupported' is what the record says"],
    ["S06", "SRT1720 directly activates human SIRT1", "no",
     "the compound's development stopped, but the claim was attacked in print", "Pacholec 2010 (PMID 20061378)",
     "unsupported, 7/16 and 0", "unsupported, 1/2 and 0", "not applicable",
     "An attacking paper exists, so this is not a dropped idea. Expected answer is contested"],
    ["S10", "Resveratrol extends lifespan in mice on a standard diet", "no",
     "fell, through three null trials that are on record as refuting items",
     "Pearson 2008, Miller 2011, Strong 2013 (refuting items, not attacks)",
     "refuted, 0 and 7/8", "refuted, 0 and 7/8", "not applicable",
     "Refuted by evidence on record. No case of this study has an idea that history dropped with no paper against it"],
]


# ----------------------------------------------------------------------------------------------
def write(name: str, cols: list[str], rows: list[list[str]]) -> None:
    OUT.mkdir(parents=True, exist_ok=True)
    with open(OUT / name, "w", newline="") as f:
        w = csv.writer(f, delimiter="\t", lineterminator="\n", quoting=csv.QUOTE_NONE, escapechar=None)
        w.writerow(cols)
        for r in rows:
            assert all("\t" not in x and "\n" not in x for x in r), r
            w.writerow(r)


def frozen(name: str, cols: list[str], rows: list[list[str]]) -> None:
    """Write a stage 1 table once. If it exists, only check it against the constants."""
    path = OUT / name
    if not path.exists():
        write(name, cols, rows)
        print(f"wrote {path.relative_to(ROOT)} ({len(rows)} rows)")
        return
    with open(path, newline="") as f:
        have = list(csv.reader(f, delimiter="\t", quoting=csv.QUOTE_NONE))
    if have != [cols] + rows:
        sys.exit(f"{path.relative_to(ROOT)} differs from the constants in this script. It is the "
                 "pre-registration: do not change either side")
    print(f"{path.relative_to(ROOT)}: unchanged ({len(rows)} rows)")


def norm(s: str) -> str:
    return re.sub(r"\s+", " ", html.unescape(re.sub(r"<[^>]+>", "", s))).strip()


def check_quotes(cache: Path | None) -> None:
    seen: dict[str, str] = {}
    bad = 0
    for (aid, aim), (kind, paper, sentence, src, *_rest) in KIND.items():
        if src not in ("abstract", "title"):
            continue
        pmid = re.search(r"PMID (\d+)", paper).group(1)
        if pmid not in seen:
            f = cache / f"{pmid}.json" if cache else None
            if f is not None and f.exists():
                text = f.read_text()
            else:
                q = urllib.parse.urlencode({"query": f"EXT_ID:{pmid} AND SRC:MED", "format": "json", "resultType": "core"})
                with urllib.request.urlopen(urllib.request.Request(f"{EPMC}/search?{q}", headers=UA), timeout=90) as r:
                    text = r.read().decode("utf8", "replace")
                time.sleep(0.2)
                if f is not None:
                    cache.mkdir(parents=True, exist_ok=True)
                    f.write_text(text)
            res = json.loads(text)["resultList"]["result"]
            if not res:
                sys.exit(f"PMID {pmid}: not found on Europe PMC")
            seen[pmid] = norm(res[0].get("title", "")) + " || " + norm(res[0].get("abstractText", "") or "")
        ok = norm(sentence) in seen[pmid]
        bad += not ok
        print(f"{'ok ' if ok else 'NOT FOUND'}  {aid:18} PMID {pmid} ({src})")
    if bad:
        sys.exit(f"{bad} sentence(s) not found in the Europe PMC record")


def main() -> None:
    ap = argparse.ArgumentParser()
    ap.add_argument("--check", action="store_true", help="check the abstract and title sentences on Europe PMC")
    ap.add_argument("--cache", type=Path, default=None, help="folder for the Europe PMC JSON (read as data only)")
    args = ap.parse_args()
    if args.check:
        check_quotes(args.cache)
    frozen("attack_kinds.tsv", KIND_COLS, kind_rows())
    frozen("predicted.tsv", PRED_COLS, pred_rows())
    if not GRID:
        print("stage 2 not written: no results recorded yet")
        return
    cases = p11_cases()
    rows = []
    for c in cases:
        for i, cfg in enumerate(CONFIGS):
            obs, mark, thm = GRID[(c["id"], cfg)]
            pred = PRED[c["id"]][0][i]
            rows.append([c["id"], cfg, c["year asked"], c["correct"], obs, mark, pred,
                         "yes" if pred == mark else "no", "no", thm])
    lean = (ROOT / "BioLean" / "Stress" / "Attack2" / "Sirtuins.lean").read_text()
    for (cid, cfg), (_, _, thm) in GRID.items():
        for t in thm.split(", "):
            if not re.search(rf"^theorem {re.escape(t)}\b", lean, flags=re.M):
                sys.exit(f"{cid} {cfg}: theorem {t} is not in BioLean/Stress/Attack2/Sirtuins.lean")
    for row in END_YEAR[1:]:
        for t in row[END_YEAR[0].index("pinned_in")].split(", "):
            if not re.search(rf"^theorem {re.escape(t)}\b", lean, flags=re.M):
                sys.exit(f"end_year_rows: theorem {t} is not in the Lean file")
    write("grid.tsv", ["id", "config", "year asked", "correct", "observed", "mark", "predicted_mark",
                       "matched_prediction", "dropped_with_no_attack_in_print", "pinned_in"], rows)
    write("end_year_rows.tsv", END_YEAR[0], END_YEAR[1:])
    write("dropped.tsv", DROPPED[0], DROPPED[1:])
    for cfg in CONFIGS:
        ms = [GRID[(c["id"], cfg)][1] for c in cases]
        print(f"{cfg:10}", {m: ms.count(m) for m in (P, F, S, "INEXPRESSIBLE")})
    n = sum(GRID[(c["id"], cfg)][1] == PRED[c["id"]][0][i] for c in cases for i, cfg in enumerate(CONFIGS))
    print(f"predictions matched: {n} of {len(cases) * len(CONFIGS)}")


if __name__ == "__main__":
    main()
