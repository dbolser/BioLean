"""Program 11b, case study "weights10a": the pre-registration and the grid.

Two steps, run in this order.

  prereg   writes data/stress/11b/weights10a/attack_kinds.tsv and predicted.tsv from the tables in
           this file. The tables KINDS and PREDICTED were written, and this step was run, BEFORE
           anything was evaluated under a new rule. They were not edited afterwards.
  grid     reads the `GRID` and `ENDYEAR` lines that BioLean/Stress/Attack2/Weights10a.lean prints
           and writes grid.tsv, end_year_rows.tsv and dropped.tsv. It marks each observed verdict
           against the UNCHANGED `correct` column of data/stress/11/weights10a/cases.tsv, with one
           rule (see `mark`), and stops if that rule does not give program 11's attack mark at
           the baseline.
           ADDED AT REVIEW (a second reader): it also writes kinds_review.tsv (every kind derived
           again from the attacking paper), kind_flips.tsv (each doubtful kind turned on its own,
           from the `FLIP` lines) and changed_marks.tsv (each case whose mark changed: is it a
           double count, and is it right for the right reason).

Nothing here computes a belief: the numbers come from Lean, and the same verdicts are theorems in
the Lean file. No request is made to any outside service by this script.

usage: uv run scripts/stress/attack2_weights10a.py prereg
       uv run scripts/stress/attack2_weights10a.py grid --lean-output FILE
"""
import argparse
import csv
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parents[2]
P11 = ROOT / "data/stress/11/weights10a"
OUT = ROOT / "data/stress/11b/weights10a"
CONFIGS = ["baseline", "S1", "S2", "S3", "S4", "all"]

# --------------------------------------------------------------------------------------------
# STEP 1a. The kind of every attack. Judged from the attacking paper's abstract (Europe PMC,
# read 2026-11-14), not from what would help a verdict.
# (attack id, worlds it appears in, kind, sentence that justifies the kind, confidence, note)
# --------------------------------------------------------------------------------------------
NOTICE = "Europe PMC types PMID {n} 'Retraction Notice' and links it 'Retraction of {t}'; the notice has no abstract"
ANVERSA = [(22955965, 24714642), (23281411, 30507606), (18202313, 30582469), (20522802, 30582463), (21088285, 30582470),
           (21403094, 30586777), (21546606, 30582465), (22275487, 30582467), (22851539, 30582468)]
KINDS = [
    ("redfield/ws", "wG", "method",
     "Redfield 2011 (PMID 21622706): 'the presence of contaminating phosphate in the growth medium, as well as the omission of "
     "important DNA purification steps, cast doubt on the authors' conclusion'",
     "high", "a comment on the method, with no new data; entered as kind hypothesis, so it weighs 0 under every rule"),
    ("basturea/ws", "wG, wGalt, wGK", "reidentify",
     "Basturea 2012 (PMID 22798070): 'we provide an alternative explanation for these observations ... arsenate induces massive "
     "ribosome degradation, which provides a source of phosphate ... without invoking replacement of phosphorus by arsenic in "
     "biological macromolecules'",
     "medium", "HARD TO CALL. It says the growth was really something else (re-identify). It re-explains the growth, not the arsenate "
     "measured in DNA, and the claim as typed is about DNA; a stricter reader could call it method"),
    ("reaves-erb>gfaj", "wG, wGref, wGboth", "contradiction",
     "Reaves 2012 (PMID 22773140): 'no detectable covalently bound arsenate'; Erb 2012 (PMID 22773139): 'GFAJ-1 is an "
     "arsenate-resistant, but still a phosphate-dependent, bacterium'",
     "high", "the aim decides: an attack on the whole statement"),
    ("thorp/ws", "wG, wGnot, wGK, wGboth", "retraction", NOTICE.format(n=40705905, t=21127214), "high", "notice text not read"),
    ("reaves-erb/ws", "wGund, wGboth", "nonreplication",
     "Reaves 2012 (PMID 22773140): 'we have found that arsenate does not contribute to growth of GFAJ-1 when phosphate is limiting "
     "and that DNA purified from cells grown with limiting phosphate and abundant arsenate ... contains only trace amounts of free "
     "arsenate and no detectable covalently bound arsenate'",
     "high", "the same strain and the same measurement, repeated, with the opposite result. Variant worlds only. 'Only free arsenate' "
     "could also be read as re-identify; the two kinds act the same"),
    ("histories/painter", "wC", "method",
     "Harper 2006 (PMID 16463025): 'the reasons why previous investigators persistently misidentified the precise number. The "
     "necessity for multiple technological advances'; Kottler 1974 (PMID 4618149), title: 'cytological technique, preconception, "
     "and the counting of human chromosomes'",
     "low", "HARD TO CALL. The histories say the old technique could not count right (method) and also that the number was "
     "misidentified (re-identify). Kottler's title and Ferguson-Smith's abstract speak of technique only, so: method. Kottler has no "
     "abstract"),
    ("1956/painter", "wC56, wC56r", "nonreplication",
     "about the papers, from Ferguson-Smith 2015 (PMID 25810762): 'Tjio and Levan in 1956 showed that the correct number was 46 ... "
     "confirmed immediately by Ford and Hamerton'",
     "low", "HARD TO CALL, and UNVERIFIED as in program 11: neither 1956 paper has an abstract and neither was read. A recount "
     "that gets another number is a failed replication of the count"),
    ("46>48", "wCm", "contradiction", "from Ferguson-Smith 2015: 'Tjio and Levan in 1956 showed that the correct number was 46'",
     "high", "the aim decides. The stored rivalry written as two attacks (a cycle)"),
    ("48>46", "wCm", "contradiction", "none: this edge is the exclusion (46 and 48 cannot both hold), not a paper's attack",
     "high", "the aim decides"),
    ("notice/a", "wS, wS10a, wSfull, wSfull10a", "retraction", NOTICE.format(n=24990753, t=24476887), "high", "notice text not read"),
    ("notice/b", "wS, wS10a, wSfull, wSfull10a", "retraction", NOTICE.format(n=24990752, t=24476891), "high", "notice text not read"),
    ("konno/a", "wS, wSfull", "reidentify",
     "Konno 2015 (PMID 26399834), title: 'STAP cells are derived from ES cells'; Europe PMC links it 'Comment on 24476887'",
     "medium", "the title says what the cells really were. No abstract, so the title and the link are all that was read"),
    ("konno/b", "wS, wSfull", "reidentify",
     "Konno 2015 (PMID 26399834), title: 'STAP cells are derived from ES cells'; Europe PMC links it 'Comment on 24476891'",
     "medium", "the same statement, second aim"),
    ("kennedy/2004", "wH", "retraction", NOTICE.format(n=16410485, t=14963337), "high", "notice text not read"),
    ("kennedy/2005", "wH", "retraction", NOTICE.format(n=16410485, t=15905366), "high", "the same notice, second aim"),
    ("kim/2004", "wH", "reidentify",
     "Kim 2007 (PMID 18371368): 'the human ES cell line SCNT-hES-1, previously claimed to have been derived by SCNT ... represents "
     "a human parthenogenetic ES cell line'",
     "high", "the line was really something else"),
] + [
    (f"notice/{t}", "wA, wAfull", "retraction", NOTICE.format(n=n, t=t), "high", "notice text not read") for t, n in ANVERSA
] + [
    ("murch/wakefield", "wM, wMplus", "retraction",
     "Murch 2004 (PMID 15016483), title: 'Retraction of an interpretation'; Europe PMC types it 'Retraction Notice' and links it "
     "'Retraction of 9500320'",
     "medium", "a partial retraction, by ten of the authors, of an interpretation and not of the paper. No other kind fits better"),
    ("lancet/wakefield", "wM, wMplus", "retraction", NOTICE.format(n=20137807, t=9500320), "high", "notice text not read"),
    ("fluor/howitz", "wR1, wR", "reidentify",
     "Borra 2005 (PMID 15749705): 'resveratrol activation was completely dependent on the presence of a covalently attached "
     "fluorophore'; Pacholec 2010 (PMID 20061378): 'these compounds directly interact with fluorophore-containing peptide "
     "substrates'; Kaeberlein 2005 (PMID 15684413): 'has no effect on binding and deacetylation of acetylated peptides lacking the "
     "fluorophore'",
     "medium", "HARD TO CALL. The three papers reproduce the activation and say what it really is: an effect of the fluorophore on "
     "the substrate (re-identify). It could also be read as 'the assay was weak' (method)"),
    ("hubbard/fluor", "wR, wRc", "reply",
     "Hubbard 2013 (PMID 23471411): 'specific hydrophobic motifs found in SIRT1 substrates such as PGC-1alpha and FOXO3a facilitate "
     "SIRT1 activation by STACs ... SIRT1 can be directly activated through an allosteric mechanism'",
     "high", "the aim decides: an attack on an attack (on fluor/howitz in wR, on fluor>resv in wRc)"),
    ("fluor>resv", "wRc, wRs", "contradiction", "Pacholec 2010: 'resveratrol are not direct activators of SIRT1'", "high",
     "the aim decides. Variant worlds only"),
    ("fluor05/howitz", "wRsplit, wRsplitC", "reidentify",
     "Borra 2005 (PMID 15749705): 'resveratrol activation was completely dependent on the presence of a covalently attached "
     "fluorophore ... binding of resveratrol to SIRT1 promotes a conformational change that better accommodates the attached "
     "coumarin group'; Kaeberlein 2005 (PMID 15684413): 'enhances binding and deacetylation of peptide substrates that contain "
     "Fluor de Lys, a non-physiological fluorescent moiety, but has no effect ... lacking the fluorophore'",
     "medium", "HARD TO CALL, as fluor/howitz"),
    ("pacholec>resv", "wRsplit, wRsplitC", "contradiction",
     "Pacholec 2010 (PMID 20061378): 'we conclude that SRT1720, SRT2183, SRT1460, and resveratrol are not direct activators of SIRT1'",
     "high", "the aim decides"),
    ("hubbard/pacholec", "wRsplitC", "reply", "Hubbard 2013 (PMID 23471411): 'Thus, SIRT1 can be directly activated through an "
     "allosteric mechanism'", "high", "the aim decides. Variant world only"),
    ("racker74/int65", "wK, wO, wOonce", "method",
     "none. Racker and Stoeckenius 1974 (PMID 4272126) has no abstract; its title, 'Reconstitution of purple membrane vesicles "
     "catalyzing light-driven proton uptake and adenosine triphosphate formation', says nothing of the 1965 reports",
     "low", "HARD TO CALL: no kind is justified by the paper. The target is ILLUSTRATIVE and the edge is 10a's judgement, ported. "
     "Entered as method, the kind that removes support and adds nothing"),
    ("chemiosmotic/int65", "wOself", "method", "none: the six items of the chemiosmotic statement, an ILLUSTRATIVE target", "low",
     "HARD TO CALL, as racker74/int65. Variant world only"),
    ("notice/0 to notice/24", "wResidue 25", "retraction", "SYNTHETIC", "high", "25 synthetic edges, one row"),
]

# --------------------------------------------------------------------------------------------
# STEP 1b. Predicted marks, written before any run under a new rule. Worked by hand in evidence
# counts (belief over uncertainty): in vitro or observational 1, review 3/2, mechanistic 7/3,
# curatedDb 4, definitional 999. (case, S1, S2, S3, S4, all, reasoning)
# --------------------------------------------------------------------------------------------
PREDICTED = [
    ("B02", "PASS", "PASS", "PASS", "PASS", "PASS",
     "No attack with weight is published by 2011, so no rule can act. The paper keeps 1/2: unsupported."),
    ("R02a", "SILENT", "SILENT", "SILENT", "SILENT", "SILENT",
     "S2: Basturea (re-identify, strength 1/2) adds one count against: 1/13 for, 9/13 = 0.692 against. Refuted needs 4 counts against "
     "and the record has 3. S3: the notice is from 2025. No reply, no disputed attacker: S1 and S4 do nothing."),
    ("R02b", "SILENT", "SILENT", "SILENT", "SILENT", "SILENT",
     "S2: 57/77 = 0.740 against. S3: the paper keeps 1/4000, disbelief 0.6667 (the end year's number). All on: about 0.750. Still 3 "
     "counts against where 4 are needed."),
    ("R01", "SILENT", "PASS", "SILENT", "SILENT", "PASS",
     "S2: Konno (re-identify, strength 1/2) counts once against STAP: 5 counts against, 465/572 = 0.813, REFUTED. S3 alone: 4 counts "
     "against and a residue above 0 gives 0.7999, just short. All on: about 0.833."),
    ("R03", "PASS", "PASS", "PASS", "PASS", "PASS",
     "Unsupported under every rule. S2 adds disbelief from Kim 2007 (about 0.46) but belief stays under 1/4, so no verdict changes."),
    ("R04", "SILENT", "SILENT", "SILENT", "SILENT", "SILENT",
     "Three in-vitro papers give 3/4 whatever happens to Hwang's. S2 makes it worse: Kim 2007 now counts against human SCNT itself, "
     "belief about 0.61, disbelief about 0.19. Still no verdict."),
    ("D01", "FAIL", "FAIL", "FAIL", "FAIL", "FAIL",
     "No re-identification in the record, so S2 does nothing. S3: nine papers keep 1/1000 each; Beltrami 2003 against van Berlo 2014 "
     "is about 0.41 each way, contested, as the end year."),
    ("D06", "FAIL", "FAIL", "FAIL", "FAIL", "FAIL", "No attack is published by 2002: today's core, contested."),
    ("D06x", "PASS", "PASS", "PASS", "PASS", "PASS", "Refuted by the Cochrane review under every rule; S3 only lowers the residue."),
    ("D05", "PASS", "PASS", "PASS", "PASS", "PASS", "Refuted under every rule."),
    ("O01", "FAIL", "FAIL", "FAIL", "FAIL", "FAIL",
     "The histories date from 1974, so in 1960 no rule can act: contested and contested, as today."),
    ("O01u", "SILENT", "SILENT", "SILENT", "SILENT", "SILENT",
     "S2: the 1956 papers (failed replication) now count against 48: 1/16 for, 5/8 against. Not refuted, and 46 stays at 2/3 on its "
     "own two counts. Both unsupported."),
    ("O02", "PASS", "PASS", "PASS", "PASS", "PASS",
     "The rivalry already refutes 48. The histories are method, so S2 adds nothing; if they were re-identify it would still pass."),
    ("O02u", "SILENT", "PASS", "SILENT", "SILENT", "PASS",
     "S2: the 46 statement (belief 14/15 in 2013) counts once against 48: about 0.93 against, REFUTED; 46 established. The fair case "
     "of 10a is recovered without the rivalry."),
    ("O03", "SILENT", "SILENT", "SILENT", "SILENT", "SILENT",
     "The attacked item is a refuting item, and S2 adds only for a supporting item. No notice, no reply, no disputed attacker. 15/19."),
    ("M2", "PASS", "PASS", "PASS", "PASS", "PASS", "The attack's paper is from 1974; 1965 is today's core under every rule."),
    ("R05", "SILENT", "SILENT", "SILENT", "SILENT", "SILENT",
     "S1: Hubbard's reply adds, so the artefact attack keeps 3/5 (3/8 before) and Howitz falls to 1/5: less restored. S2: 25/113 = "
     "0.221 for, 33/113 = 0.292 against: belief just under 1/4, so not contested. All on: about 0.20 for, 0.32 against. Unsupported."),
    ("R05s", "PASS", "SILENT", "PASS", "PASS", "SILENT",
     "LOST UNDER S2. The two 2005 papers (re-identify, strength 2/3) add two counts against: 3/13 = 0.231 for, 15/26 = 0.577 "
     "against. Belief drops under 1/4, so contested becomes unsupported."),
    ("S01", "FAIL", "FAIL", "PASS", "FAIL", "PASS",
     "S3: 25 residues of 7/10000 give belief about 0.017: unsupported, which is right. Without S3: established at 0.802."),
]


def write(name, header, rows):
    OUT.mkdir(parents=True, exist_ok=True)
    with open(OUT / name, "w", newline="") as f:
        w = csv.writer(f, delimiter="\t", lineterminator="\n")
        w.writerow(header)
        w.writerows(rows)
    print(f"wrote {OUT / name}: {len(rows)} rows")


def p11_cases():
    with open(P11 / "cases.tsv", newline="") as f:
        return list(csv.DictReader(f, delimiter="\t"))


def prereg():
    for name in ("attack_kinds.tsv", "predicted.tsv"):
        if (OUT / name).exists():
            sys.exit(f"{OUT / name} exists: the pre-registration is written once and not overwritten")
    write("attack_kinds.tsv", ["attack_id", "worlds", "kind", "sentence", "confidence", "note"], KINDS)
    base = {c["id"]: c["mark_attack"] for c in p11_cases()}
    rows = [[cid, base[cid], s1, s2, s3, s4, al, why] for cid, s1, s2, s3, s4, al, why in PREDICTED]
    if [r[0] for r in rows] != list(base):
        sys.exit("the predictions do not cover the cases of program 11 in order")
    write("predicted.tsv", ["id", "baseline_mark_program11", "pred_S1", "pred_S2", "pred_S3", "pred_S4", "pred_all", "reasoning"], rows)


# --------------------------------------------------------------------------------------------
# STEP 3. The grid. Everything below was written after the pre-registration.
# --------------------------------------------------------------------------------------------
# The verdict or verdicts each `correct` cell asks for, as program 11 read it. The `correct` text is
# copied from data/stress/11/weights10a/cases.tsv unchanged.
EXPECT = {
    "B02": ["unsupported"], "R02a": ["refuted"], "R02b": ["refuted"], "R01": ["refuted"], "R03": ["unsupported"],
    "R04": ["established"], "D01": ["refuted"], "D06": ["refuted"], "D06x": ["refuted"], "D05": ["refuted"],
    "O01": ["established", "refuted"], "O01u": ["established", "refuted"], "O02": ["established", "refuted"],
    "O02u": ["established", "refuted"], "O03": ["established"], "M2": ["contested", "contested"],
    "R05": ["contested"], "R05s": ["contested"], "S01": ["unsupported"],
}
# How program 11 got its end-year column for each row.
COPIED = {"O01", "O01u", "O02", "O02u", "O03", "M2"}
ORDER = {"PASS": 0, "SILENT": 1, "FAIL": 2, "INEXPRESSIBLE": 3}
THEOREM = {"baseline": "grid_baseline, baseline_reproduces", "S1": "grid_S1", "S2": "grid_S2", "S3": "grid_S3",
           "S4": "grid_S4", "all": "grid_all"}

# Cases where history says the idea fell and no attacking paper is in print (decision 5 of
# docs/reflect-2026-11-14.md: they stay "unsupported", recorded here, never by re-marking).
# id -> (flag, the idea, the attack in print, does "unsupported" read as honest)
DROPPED = {
    # CHANGED AT REVIEW: "yes" became "partly". A paper against 48 is in print in 1960 and is in this record: the 1956
    # counts of 46, which count against 48 through the stored rivalry (48 reads 1/2 against). So this is not an idea
    # dropped with nothing in print against it, and the wrong verdict here is "contested", not "unsupported".
    "O01": ("partly", "48 human chromosomes, asked in 1960",
            "a contrary count is in print and in the record: the 1956 counts of 46, entered as the rival. What is missing "
            "before Kottler 1974 (a history, title only) is a paper that says Painter's own count was a miscount",
            "The system does not say unsupported here. It says contested for both, under every setting, which is wrong. From 1974 "
            "to 2012 it says unsupported for both: honest for 48 (8/13 against), not for 46"),
    "O01u": ("partly", "48 human chromosomes, asked in 1960 (the same episode as O01)",
             "the 1956 papers themselves, read as a failed replication of Painter's count. UNVERIFIED: neither paper was read",
             "Yes under S2 and with all on: 48 is unsupported at 1/16 for and 5/8 against. Not under the baseline: 1/6 for and "
             "nothing against says only that support went"),
    "O03": ("yes", "the 1965 reports of an isolated high-energy intermediate (an ILLUSTRATIVE item), asked in 1974",
            "none verified. The edge from Racker and Stoeckenius 1974 is program 10a's judgement; the paper has no abstract and "
            "its title does not name the reports",
            "Honest about this record, not about history. Chemiosmosis is unsupported at 15/19 under every setting: one report "
            "nobody answered in print keeps half its weight, and no rule here can reach it"),
}

# --------------------------------------------------------------------------------------------
# ADDED AT REVIEW (a second reader, 2026-11-14). Nothing above this line was changed except the
# flag of O01 in DROPPED and the reading of `FLIP` lines.
# --------------------------------------------------------------------------------------------
# Every kind derived again from the attacking paper's Europe PMC record, fetched again at review.
# (attack id, kind at review, what was read, verdicts that change if the kind is turned, note)
RET = "record type 'Retraction Notice' and the link 'Retraction of' to the target, both present; no abstract"
AIM = "the aim decides the kind"
KINDS_REVIEW = [
    ("redfield/ws", "method", "abstract of PMID 21622706", "none (it weighs 0)", "names contaminating phosphate and omitted purification steps"),
    ("basturea/ws", "reidentify", "abstract of PMID 22798070", "none",
     "'an alternative explanation for these observations', reproduced in E. coli. It re-explains the growth, not the DNA "
     "measurement, so under S2 it counts against a claim about DNA that it did not test"),
    ("reaves-erb>gfaj", "contradiction", "abstracts of PMID 22773140 and 22773139", "not turned", AIM),
    ("thorp/ws", "retraction", RET, "not turned", ""),
    ("reaves-erb/ws", "nonreplication", "abstract of PMID 22773140", "not turned (variant worlds only)",
     "the growth and the DNA measurement repeated on the same strain, with the opposite result"),
    ("histories/painter", "method", "abstract of PMID 16463025; title of PMID 4618149; full text of PMID 25810762 (PMC4373004)", "none",
     "Harper: 'multiple technological advances' and 'the power of previously accepted conclusions'. The sentence program 11 "
     "quotes from Ferguson-Smith 2015 is in the full text, not in the abstract"),
    ("1956/painter", "not derivable from the attacking papers", "no abstract for PMID 13378517; Tjio and Levan 1956 is not on Europe "
     "PMC. Read instead: the full text of Ferguson-Smith 2015 (PMC4373004)", "O02u (S2, all): PASS becomes SILENT",
     "Second hand: Tjio and Levan got 46 'by using cell cultures and colchicine', "
     "hypotonic treatment and squashes; Ford and Hamerton 'confirmed' it 'in human meiotic chromosomes'. That is a contrary count "
     "by a new technique, so it does count against 48; it is not shown to be a DIRECT repeat of Painter's count. 'reidentify' "
     "would act the same. Left as entered"),
    ("46>48", "contradiction", "as 1956/painter", "not turned", AIM),
    ("48>46", "contradiction", "no paper", "not turned", AIM),
    ("notice/a", "retraction", RET, "not turned", ""),
    ("notice/b", "retraction", RET, "not turned", ""),
    ("konno/a", "reidentify", "title of PMID 26399834 and its links 'Comment on 24476887' and 'Comment on 24476891'; no abstract",
     "R01 (S2, all): PASS becomes SILENT", "the title states what the cells were. The first version did not list this kind as doubtful"),
    ("konno/b", "reidentify", "as konno/a", "as konno/a", ""),
    ("kennedy/2004", "retraction", RET, "not turned", "one notice, two links"),
    ("kennedy/2005", "retraction", RET, "not turned", ""),
    ("kim/2004", "reidentify", "abstract of PMID 18371368", "none",
     "a re-identification of one cell line. Under S2 it counts against human SCNT itself, which the paper does not dispute"),
] + [(f"notice/{t}", "retraction", RET, "not turned", "") for t, _ in ANVERSA] + [
    ("murch/wakefield", "retraction", "record type 'Comment; Journal Article; Retraction Notice', the link 'Retraction of 9500320', and "
     "the title 'Retraction of an interpretation'; no abstract", "none", "a partial retraction"),
    ("lancet/wakefield", "retraction", RET, "not turned", ""),
    ("fluor/howitz", "reidentify", "abstracts of PMID 15684413, 15749705 and 20061378", "none",
     "all three reproduce the activation and tie it to the fluorophore on the substrate"),
    ("hubbard/fluor", "reply", "abstract of PMID 23471411", "not turned", AIM + "; the abstract does not name the fluorophore papers"),
    ("fluor>resv", "contradiction", "abstract of PMID 20061378", "not turned", AIM),
    ("fluor05/howitz", "reidentify", "abstracts of PMID 15684413 and 15749705", "R05s (S2, all): SILENT becomes PASS", "as fluor/howitz"),
    ("pacholec>resv", "contradiction", "abstract of PMID 20061378", "not turned", AIM),
    ("hubbard/pacholec", "reply", "abstract of PMID 23471411", "not turned", AIM),
    ("racker74/int65", "method", "title of PMID 4272126; no abstract", "none", "no kind is justified by the paper; method adds nothing"),
    ("chemiosmotic/int65", "method", "no paper", "not turned (variant world only)", "as racker74/int65"),
    ("notice/0 to notice/24", "retraction", "SYNTHETIC", "not turned", ""),
]

# The four cases whose mark changes. id -> (what is added, is it a double count, the kind it rests on,
# is the verdict right, is the reason right, test)
CHANGED = {
    "R01": ("S2 counts Konno 2015 (PMID 26399834, 'STAP cells are derived from ES cells') once against the claim, at 1/2, beside "
            "the four failed replications already in the record",
            "no: PMID 26399834 is not an item of the claim. (Its companion in the same issue, PMID 26399835, is a refuting item: "
            "another paper, with other data)",
            "konno/a and konno/b as reidentify, read from the title (no abstract). Turned to method: not recovered",
            "yes", "yes: a paper saying the cells were ES cells is evidence against the claim. It rests on a title",
            "stap_refuted, s2_changes_are_not_double_counts, one_kind_at_a_time"),
    "O02u": ("S2 counts the whole '46' statement once against 48, at 14/15 in 2013: two papers of 1956 (2 counts) and three "
             "textbook items of 2013 (12 counts)",
             "no in this row (no rivalry is read in it). The same papers already refute 48 through the stored rivalry in row O02, "
             "which passes in program 11, so this is not a new right answer about 48",
             "1956/painter as nonreplication, UNVERIFIED (neither 1956 paper was read). Turned to method: not recovered",
             "yes", "partly: 46 does exclude 48, but the three textbook items give the verdict, and they are not failed replications "
             "of Painter. With the 1956 papers alone 48 is unsupported in 2013 (5/8 against)",
             "chrom_48_refuted, chrom_48_what_refutes, one_kind_at_a_time"),
    "R05s": ("S2 counts Kaeberlein 2005 and Borra 2005 once against the claim, at 2/3 (two counts)",
             "no: neither paper is an item of the claim; Pacholec 2010 counts once, as the contradiction it already was",
             "fluor05/howitz as reidentify, from two abstracts. Turned to method: not lost",
             "no: no verdict where 'contested' is expected (belief 3/13, under the 1/4 line by 0.019)",
             "the rule does what it says, on a kind the abstracts support. The loss is the rule's, not an error of entry",
             "resv_split_lost, s2_changes_are_not_double_counts, one_kind_at_a_time"),
    "S01": ("S3 weighs each of 25 synthetic notices as definitional, so each retracted paper keeps 7/10000 of its weight, not 7/50",
            "not applicable: S3 adds nothing against",
            "retraction, SYNTHETIC", "yes", "yes, by construction: the case is synthetic", "residues_no_longer_establish"),
}


def mark(observed, expected):
    """PASS: the verdicts asked for. FAIL: some verdict is wrong (it differs and is not 'unsupported').
    SILENT: no verdict where one is due. This one rule gives every attack mark and every end-year
    mark of program 11 on these 19 cases; `grid` stops if it does not."""
    if observed == expected:
        return "PASS"
    if any(o != e and o != "unsupported" for o, e in zip(observed, expected)):
        return "FAIL"
    return "SILENT"


def verdicts(obs):
    return [part.split()[-1] for part in obs.split(" ; ")]


def counts(marks):
    return {m: marks.count(m) for m in ("PASS", "FAIL", "SILENT", "INEXPRESSIBLE")}


def grid(lean_output):
    cases = p11_cases()
    ids = [c["id"] for c in cases]
    with open(OUT / "predicted.tsv", newline="") as f:
        pred = {r["id"]: r for r in csv.DictReader(f, delimiter="\t")}
    obs, exact, end, alt, flips = {}, {}, {}, {}, []
    for line in Path(lean_output).read_text().splitlines():
        f = line.split("\t")
        if f[0] == "GRID":
            obs[(f[1], f[2])], exact[(f[1], f[2])] = f[3], f[4]
        elif f[0] == "ENDYEAR":
            end[f[1]] = f[2]
        elif f[0] == "ALT":
            alt[(f[1], f[2])] = f[3]
        elif f[0] == "FLIP":
            flips.append(f[1:6])
    if len(obs) != len(ids) * len(CONFIGS) or len(end) != len(ids) or len(alt) != len(obs):
        sys.exit(f"expected {len(ids) * len(CONFIGS)} GRID, {len(ids)} ENDYEAR and as many ALT lines; got {len(obs)}, {len(end)}, {len(alt)}")

    # 1. The baseline must be program 11, to the printed digit, and the rule must give its marks.
    for c in cases:
        if obs[(c["id"], "baseline")] != c["observed_attack"]:
            sys.exit(f"{c['id']}: baseline says {obs[(c['id'], 'baseline')]}, program 11 says {c['observed_attack']}")
        if mark(verdicts(obs[(c["id"], "baseline")]), EXPECT[c["id"]]) != c["mark_attack"]:
            sys.exit(f"{c['id']}: the marking rule does not give program 11's attack mark {c['mark_attack']}")
        if mark(verdicts(end[c["id"]]), EXPECT[c["id"]]) != c["mark_end_year"]:
            sys.exit(f"{c['id']}: the end year run here marks differently from program 11's {c['mark_end_year']}")
    print("baseline: the same observed text and the same mark as program 11 on all", len(cases), "cases")
    print("end year: run here on all", len(cases), "rows; every mark is program 11's")

    # 2. grid.tsv
    marks = {(i, k): mark(verdicts(obs[(i, k)]), EXPECT[i]) for i in ids for k in CONFIGS}
    rows = []
    for c in cases:
        for k in CONFIGS:
            p = c["mark_attack"] if k == "baseline" else pred[c["id"]][f"pred_{k}"]
            rows.append([c["id"], k, obs[(c["id"], k)], exact[(c["id"], k)], c["correct"], marks[(c["id"], k)], p,
                         "yes" if p == marks[(c["id"], k)] else "no",
                         "changed" if verdicts(obs[(c["id"], k)]) != verdicts(obs[(c["id"], "baseline")]) else "",
                         "BioLean.Stress.Attack2.Weights10a: " + THEOREM[k]])
    write("grid.tsv", ["id", "config", "observed", "exact_belief_disbelief", "correct", "mark", "predicted_mark",
                       "matched_prediction", "verdict_against_baseline", "test"], rows)
    for k in CONFIGS:
        print(f"{k:9s}", counts([marks[(i, k)] for i in ids]),
              "predictions matched:", sum(r[7] == "yes" for r in rows if r[1] == k), "of", len(ids))
    for k in CONFIGS[1:]:
        fixed = [i for i in ids if marks[(i, k)] == "PASS" and marks[(i, "baseline")] != "PASS"]
        broken = [i for i in ids if marks[(i, "baseline")] == "PASS" and marks[(i, k)] != "PASS"]
        print(f"{k:9s} fixed {fixed} broken {broken}")

    # 3. end_year_rows.tsv
    rows = []
    for c in cases:
        i = c["id"]
        new = {k: marks[(i, k)] for k in CONFIGS[1:]}
        best = min(new.values(), key=ORDER.get)
        rows.append([i, c["mark_today"], c["mark_end_year"], "yes" if c["mark_today"] != c["mark_end_year"] else "no",
                     "copied from program 10a's table" if i in COPIED else "run in Lean (endYearAt)",
                     "re-run here with 10a's dates (Painter 1923 from 1956; the 1965 reports from 1974) on the same statements"
                     if i in COPIED else "run again here, the same emulation (the year of each retraction notice)",
                     end[i], mark(verdicts(end[i]), EXPECT[i]), c["mark_attack"], best,
                     ", ".join(k for k in CONFIGS[1:] if new[k] == best), marks[(i, "all")], obs[(i, "all")]])
    write("end_year_rows.tsv", ["id", "mark_today", "mark_end_year_program11", "end_year_changed_todays_mark",
                                "end_year_in_program11", "end_year_here", "observed_end_year_here", "mark_end_year_here",
                                "mark_attack_baseline", "best_new_mark", "settings_with_best_mark", "mark_all_on",
                                "observed_all_on"], rows)
    moved = [r for r in rows if r[3] == "yes"]
    print("rows where the end year changed today's mark:", len(moved))
    for r in moved:
        print(f"  {r[0]:5s} end year {r[2]:7s} baseline attack {r[8]:7s} best new {r[9]:7s} ({r[10]})")
    print("  right: end year", sum(r[2] == "PASS" for r in moved), "baseline attack", sum(r[8] == "PASS" for r in moved),
          "best new", sum(r[9] == "PASS" for r in moved), "all on", sum(r[11] == "PASS" for r in moved))

    # 4. dropped.tsv: the separate column of decision 5. No expected answer is changed.
    rows = []
    for c in cases:
        i = c["id"]
        flag, idea, attack, honest = DROPPED.get(i, ("no", "", "", ""))
        rows.append([i, flag, idea, attack, obs[(i, "baseline")], obs[(i, "all")], c["mark_attack"], marks[(i, "all")], honest])
    write("dropped.tsv", ["id", "dropped_with_no_attack_in_print", "the_idea", "attack_in_print", "observed_baseline",
                          "observed_all_on", "mark_baseline", "mark_all_on", "does_unsupported_read_as_honest"], rows)

    # 5. kind_sensitivity.tsv: the kinds that were hard to call, each read the other way.
    rows = []
    for i in ids:
        for k in CONFIGS:
            m = mark(verdicts(alt[(i, k)]), EXPECT[i])
            rows.append([i, k, alt[(i, k)], m, marks[(i, k)], "yes" if m != marks[(i, k)] else "no"])
    write("kind_sensitivity.tsv", ["id", "config", "observed_hard_kinds_other_way", "mark_hard_kinds_other_way",
                                   "mark_kinds_as_classified", "mark_differs"], rows)
    for k in CONFIGS:
        print(f"hard kinds the other way, {k:9s}", counts([r[3] for r in rows if r[1] == k]),
              "differs on", [r[0] for r in rows if r[1] == k and r[5] == "yes"])

    # 6. ADDED AT REVIEW. kinds_review.tsv: every kind derived again by a second reader.
    with open(OUT / "attack_kinds.tsv", newline="") as f:
        table = {r["attack_id"]: r["kind"] for r in csv.DictReader(f, delimiter="\t")}
    if set(table) != {r[0] for r in KINDS_REVIEW}:
        sys.exit("kinds_review does not cover attack_kinds.tsv")
    rows = [[a, table[a], k, "yes" if k == table[a] else "cannot tell" if k.startswith("not derivable") else "NO", basis, flip, note]
            for a, k, basis, flip, note in KINDS_REVIEW]
    write("kinds_review.tsv", ["attack_id", "kind_in_table", "kind_at_review", "agree", "what_was_read_at_review",
                               "verdicts_changed_if_turned", "note"], rows)
    print("kinds at review: agree on", sum(r[3] == "yes" for r in rows), "of", len(rows), "rows; cannot tell",
          sum(r[3] == "cannot tell" for r in rows), "; disagree", sum(r[3] == "NO" for r in rows))

    # 7. ADDED AT REVIEW. kind_flips.tsv: each doubtful kind turned on its own.
    if not flips:
        sys.exit("no FLIP lines in the Lean output")
    rows = []
    for name, k, cid, was, now in flips:
        if cid:
            m0, m1 = mark(was.split(" ; "), EXPECT[cid]), mark(now.split(" ; "), EXPECT[cid])
            rows.append([name, k, 1, cid, was, now, m0, m1])
        else:
            rows.append([name, k, 0, "", "", "", "", ""])
    write("kind_flips.tsv", ["kind_turned", "config", "verdicts_changed", "id", "verdict_as_classified", "verdict_kind_turned",
                             "mark_as_classified", "mark_kind_turned"], rows)
    names = list(dict.fromkeys(r[0] for r in rows))
    for k in CONFIGS:
        hit = [(r[0], r[3]) for r in rows if r[1] == k and r[2]]
        print(f"one kind turned, {k:9s} {len(hit)} of {len(names)} flips change a verdict:", hit)

    # 8. ADDED AT REVIEW. changed_marks.tsv: each case whose mark changes under some setting.
    changed = [i for i in ids if any(marks[(i, k)] != marks[(i, "baseline")] for k in CONFIGS)]
    if changed != list(CHANGED):
        sys.exit(f"the cases whose mark changes are {changed}; the review table has {list(CHANGED)}")
    rows = []
    for i in changed:
        ks_ = [k for k in CONFIGS if marks[(i, k)] != marks[(i, "baseline")]]
        rows.append([i, ", ".join(ks_), marks[(i, "baseline")], marks[(i, ks_[0])], obs[(i, "baseline")], obs[(i, ks_[0])], *CHANGED[i]])
    write("changed_marks.tsv", ["id", "settings", "mark_baseline", "mark_new", "observed_baseline", "observed_new",
                                "what_is_added", "double_count", "rests_on_kind", "right_verdict", "right_reason", "test"], rows)


if __name__ == "__main__":
    ap = argparse.ArgumentParser()
    ap.add_argument("step", choices=["prereg", "grid"])
    ap.add_argument("--lean-output", help="the output of `lake env lean BioLean/Stress/Attack2/Weights10a.lean`")
    args = ap.parse_args()
    if args.step == "prereg":
        prereg()
    elif not args.lean_output:
        sys.exit("grid needs --lean-output FILE")
    else:
        grid(args.lean_output)
