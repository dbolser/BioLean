# /// script
# requires-python = ">=3.10"
# dependencies = []
# ///
"""Program 11, case study "hpylori": write the three tables in data/stress/11/hpylori/.

    uv run scripts/stress/attack_hpylori.py

The numbers in `cases.tsv` are the ones pinned as theorems in
BioLean/Stress/Attack/Hpylori.lean (each cell names its theorem). This script does not run Lean; it
writes the tables. Nothing is fetched from the web here: every paper was checked by hand through the
Europe PMC REST API on 2026-11-14, and `HOW` below says what was read.

The CORRECT column was written on 2026-11-14 before any Lean was run for this case, from the sources
named in it. One exception, marked in its row: H18 was added after the main world had been run and
before its own variant was run.

REVIEW (2026-11-14, a second pass by a reviewer who did not write the case). Every PMID was looked up
again in Europe PMC and every abstract read again; the 1983 letter was read in full and each quote
checked word for word. What the review changed is marked "REVIEW" in the rows below. The CORRECT
column for H01 to H17 is word for word the text of a file saved before the tables were written, apart
from sources added at review; no mark was changed.
"""
from __future__ import annotations

import csv
from pathlib import Path

OUT = Path(__file__).resolve().parents[2] / "data" / "stress" / "11" / "hpylori"

# How each paper was checked.
ABS = "Europe PMC record and abstract read"
REC = "Europe PMC record (title, year, journal) found; it has no abstract"
LETTER = "text of PMID 6134060 read in full (text layer of a scanned copy; every quote checked word for word at review)"
RADOMSKI = "Radomski et al. 2021, full text read through Europe PMC (PMID 34735634, PMC8568761)"
KIDD = "Kidd and Modlin 1998, abstract (PMID 9468093)"
ELBEHIRY = "Elbehiry et al. 2023, full text read through Europe PMC (PMID 36830102, PMC9952126)"
NIH_ABS = "the abstract of the same statement in its own series, NIH Consens Statement 12:1-23 (PMID 7920747), read"

# ----------------------------------------------------------------------------------------------
# record.tsv: every paper used
# ----------------------------------------------------------------------------------------------
RECORD_COLS = ["pmid", "year", "first_author", "journal", "kind", "statement", "direction", "finding",
               "verified", "how_verified"]
RECORD = [
    (0, 1938, "Doenges JL", "Proc Soc Exp Biol Med 38:536-538", "observational", "bacteria", "supports",
     "'spirochaetes' in 43% of 242 stomachs at necropsy; no conclusion drawn because of autolysis",
     "second hand", f"no PMID; original not read; citation and figures from the {LETTER}; 'organisms associated with gastritis in both man and monkey', {KIDD}. REVIEW: Radomski et al. 2021 do not mention Doenges"),
    (0, 1940, "Freedberg AS", "Am J Dig Dis 7:443-445", "observational", "bacteria", "supports",
     "'spirochaetes' in 37% of 35 partial gastrectomy specimens, after a long search; concluded they colonise tissue near ulcers as non-pathogenic opportunists",
     "second hand", f"no PMID; original not read; citation and figures from the {LETTER}; citation also in {RADOMSKI}"),
    (1184762, 1975, "Steer HW", "J Clin Pathol 28:639-646", "observational", "bacteria", "supports",
     "'Bacteria have been found related to the gastric epithelium. Arguments in favour of these bacteria not being contaminants ... are presented.'",
     "partly", ABS + ". REVIEW: the abstract does not give the shape of the bacteria, so 'spiral' is a reading. Steer and Colin-Jones 1975 (Gut 16:590-597, PMID 810394, abstract read) name the bacteria they found in gastric specimens Pseudomonas aeruginosa, 'not a contaminant'. The Palmer paper in Steer's reference list is another one ('Gastritis: a revaluation', Medicine 1954), so this is not an answer to Palmer's spirochaete paper. " + ELBEHIRY + ": 'since the 1970s, when bacteria in the guts of stomach ulcer patients were visualized', citing this paper"),
    (6145023, 1984, "Marshall BJ", "Lancet 1:1311-1315", "observational", "bacteria", "supports",
     "spiral or curved bacilli in biopsies from 58 of 100 patients; cultured from 11 (program 03 has this paper on 'H. pylori causes peptic ulcer'; here it is entered once, on the existence claim)",
     "yes", ABS),
    (3982345, 1985, "Marshall BJ", "Med J Aust 142:436-439", "mechanistic", "bacteria", "supports",
     "a volunteer with histologically normal mucosa took the organism by mouth; gastritis proven on day 10",
     "yes", ABS + "; the kind (mechanistic, one volunteer) is my assignment. REVIEW: the abstract reports gastritis after ingestion, not recovery of the organism, so its support for 'lives in the stomach' is a reading (Morris 1987 does report culture on days 5 and 11)"),
    (3982346, 1985, "Marshall BJ", "Med J Aust 142:439-444", "observational", "bacteria", "supports",
     "isolated from 114 of 267 patients having antral biopsy; never from histologically normal mucosa",
     "yes", ABS),
    (3826027, 1987, "Morris A", "Am J Gastroenterol 82:192-199", "mechanistic", "bacteria", "supports",
     "second volunteer; organism cultured from antral biopsies on day 5, with acute gastritis",
     "yes", ABS + "; the kind (mechanistic, one volunteer) is my assignment"),
    (13183283, 1954, "Palmer ED", "Gastroenterology 27:218-220", "observational",
     "palmer (main world); bacteria, as a refuting item (today's core and variant wItem)", "supports palmer",
     "no spirochaetes in over 1,000 gastric suction biopsies (1,140 in the 1983 letter, 1,180 in Radomski et al.); concluded the 'spirochaetes' were oral contaminants that multiply post mortem or close to ulcers; no silver stain",
     "second hand", f"{REC}; paper not read; count, stain and conclusion from the {LETTER} and from {RADOMSKI}, which disagree on the count. REVIEW: {ELBEHIRY} also give 1180; Suzuki, Hibi and Marshall 2007 (PMID 17322988, full text read): Palmer 'denied the existence of microorganisms in the human stomach, claiming that spiral bacteria were seen only post-mortem'. No copy of the paper itself could be fetched"),
    (6134060, 1983, "Warren JR", "Lancet 1:1273-1275", "observational", "stain", "supports",
     "Warren: the bacilli 'were difficult to see with haematoxylin and eosin stain, but stained well by the Warthin-Starry silver method'. Marshall: Palmer 'did not use silver stains, so, not surprisingly, he found no structure'",
     "yes", f"{REC}; {LETTER}; one PubMed record covers both letters; the kind (observational, a letter) is my assignment. REVIEW: Warren also writes that the bacteria are present 'in numbers large enough to see on routine histology', so the letter says hard to see without silver, not invisible"),
    (24986431, 2014, "Seselja D", "Acta Biotheor 62:429-454", "review", "stain", "supports",
     "'The perceived refutatory impact of Palmer's study was disproportionate to its methodological rigor'",
     "partly", ABS + "; a history and philosophy paper entered as kind review. REVIEW: the abstract does not say that the lack of rigour is the stain; that link is from Radomski et al. 2021, footnote 7 ('see also Seselja and Strasser 2014, Sect. 5')"),
    (0, 1940, "Freedberg AS", "Am J Dig Dis 7:443-445 (same paper as row 2, second use)", "observational",
     "stain (variant wWarned only)", "supports",
     "advised against haematoxylin and eosin, which did not show the bacteria; silver staining did",
     "second hand", f"{RADOMSKI}, footnote 7; original not read"),
    (9199901, 1997, "Laine L", "Gastrointest Endosc 45:463-467", "observational", "stain (variant wDisputed only)", "refutes",
     "'The sensitivities of H&E and special stains are comparable at around 90%' (H and E 92%), specificity of H and E lower",
     "yes", ABS + ". REVIEW: it disputes the inference 'no silver stain, so nothing found', not Warren's observation: the same abstract opens 'H. pylori is more easily visualized with special stains than with H&E' and gives 70% sensitivity at low density"),
    (9432319, 1997, "Fallone CA", "Helicobacter 2:32-35", "observational", "stain (variant wDisputed only)", "refutes",
     "haematoxylin and eosin against culture in 133 biopsies: sensitivity 93%, specificity 87%",
     "yes", ABS + ". REVIEW: the abstract concludes 'test performance characteristics inferior to Giemsa, Genta, or silver stains'"),
    (2904568, 1988, "Marshall BJ", "Lancet 2:1437-1442", "rct", "H. pylori (main world); relapse, alone (variant wOnce, where it is taken off H. pylori)", "supports",
     "'When C pylori persisted, 61% of duodenal ulcers healed and 84% relapsed. When C pylori was cleared 92% of ulcers healed and only 21% relapsed'",
     "yes", ABS),
    (1971318, 1990, "Rauws EA", "Lancet 335:1233-1235", "rct", "H. pylori", "supports",
     "no relapse in 12 months after eradication; 89% relapse where the organism stayed; eradication 'without altering acid output ... cures the disease'",
     "yes", ABS),
    (1558340, 1992, "Graham DY", "Ann Intern Med 116:705-708", "rct", "H. pylori", "supports",
     "duodenal ulcer recurrence 12% after triple therapy plus ranitidine, 95% after ranitidine alone",
     "yes", ABS),
    (8419816, 1993, "Hentschel E", "N Engl J Med 328:308-312", "rct", "H. pylori", "supports",
     "antibiotics with no direct action on the mucosa eradicated H. pylori (89% against 2%) and were followed by a marked fall in recurrence",
     "yes", ABS),
    (8007082, 1994, "NIH Consensus Panel", "JAMA 272:65-69", "review", "H. pylori", "supports",
     "NIH consensus conference, 'Helicobacter pylori in peptic ulcer disease': 'ulcer patients with H. pylori infection require treatment with antimicrobial agents in addition to antisecretory drugs'",
     "yes", f"{REC}. REVIEW: {NIH_ABS}. Note 'in addition to antisecretory drugs': the panel did not drop acid suppression"),
    (11809181, 2002, "Huang JQ", "Lancet 359:14-22", "metaAnalysis", "H. pylori", "supports",
     "H. pylori infection and NSAID use each raise ulcer risk, independently and together",
     "yes", ABS),
    (0, 1934, "Alexander F", "Psychoanal Q 3:501-539", "hypothesis", "acid/stress", "supports (weight 0)",
     "psychogenic hypothesis: ulcer as the result of suppressed tendencies",
     "second hand", f"no PMID; original not read; {RADOMSKI}"),
    (21005197, 1945, "Dragstedt LR", "Ann Surg 122:973-989", "observational", "acid/stress", "supports",
     "vagotomy, which cuts acid secretion, as treatment for gastroduodenal ulcer; 'appeared to work'",
     "second hand", f"{REC}; direction from {RADOMSKI}. REVIEW: a candidate attack on this item exists and is not entered, because only its title could be read: Dragstedt, Camp and Fritz 1949, 'Recurrence of gastric ulcer after complete vagotomy', Ann Surg 130:843-854 (PMID 17859471, no abstract)"),
    (73797, 1976, "Blackwood WS", "Lancet 2:174-176", "rct", "acid/stress", "supports",
     "cimetidine healed 9 of 11 duodenal ulcers at six weeks, placebo 3 of 12 (entered as support because that is how healing trials were read; the trial shows healing, not cause)",
     "yes", ABS + ". REVIEW: the paper is a randomised trial of HEALING; as evidence that acid is the primary CAUSE its kind is the weak point of the rivalry result (see H16)"),
    # ---- REVIEW: papers added at review, used in variants only (section 8 of the Lean file)
    (6707219, 1984, "Rollason TP", "J Clin Pathol 37:23-26", "observational",
     "bacteria (variants bacteriaR, bacteriaRJ); H. pylori, as a refuting item (variant wR)", "supports the bacteria; against H. pylori as cause of ulcer",
     "'Spiral bacteria were found in 42% of cases' (310 consecutive endoscopic gastric biopsies, light microscopy); 'a significant association between the occurrence of spiral bacteria and gastritis was noted but not with carcinoma, peptic ulceration, or high pH'",
     "yes", ABS + "; added at review. Two findings of one paper on two statements that are not rivals"),
    (6470176, 1984, "Jones DM", "J Clin Pathol 37:1002-1006", "observational", "bacteria (variant bacteriaRJ)", "supports",
     "'A campylobacter like organism was grown from 31 patients (62%) and the organism was seen in sections from 27 biopsies' (50 patients)",
     "yes", ABS + "; added at review"),
    (0, 1967, "Ito S", "Handbook of Physiology, section 6, Alimentary canal, vol. II: 705-741 (American Physiological Society)", "observational",
     "bacteria (variant bacteriaIto)", "supports",
     "the one work the 1983 letter cites for 'the spiral bacteria have rarely been mentioned, except as curiosities'",
     "second hand", f"no PMID; chapter not read; {LETTER}; added at review"),
    (810394, 1975, "Steer HW", "Gut 16:590-597", "observational", "not entered (context for Steer 1975)", "n/a",
     "'Pseudomonas aeruginosa was found in many specimens obtained, and evidence is presented that this was not a contaminant'",
     "yes", ABS + "; added at review"),
]

# ----------------------------------------------------------------------------------------------
# attacks.tsv: every attack edge
# ----------------------------------------------------------------------------------------------
ATTACK_COLS = ["attack_id", "world", "attacker_statement", "target", "type", "paper", "quote_or_paraphrase", "verified"]
ATTACKS = [
    ("palmer>doenges", "main (w)", "palmer", "bacteria, item Doenges 1938", "undercut",
     "Palmer 1954, PMID 13183283",
     "As reported by Marshall in PMID 6134060: Palmer 'concluded that the gastric \"spirochaetes\" were oral contaminants which multiplied only in post mortem specimens or close to ulcers'. Doenges's stomachs were necropsy specimens. Kidd and Modlin 1998: Doenges's finding 'was buried by the observations of Palmer'.",
     "second hand: the paper exists (Europe PMC), has no abstract and was not read. REVIEW: whether Palmer names Doenges is not verified; the aim at this report is a reading of 'post mortem specimens'"),
    ("palmer>freedberg", "main (w)", "palmer", "bacteria, item Freedberg and Barron 1940", "undercut",
     "Palmer 1954, PMID 13183283",
     "Same conclusion, 'or close to ulcers': Freedberg and Barron's material was partial gastrectomy specimens. Radomski et al. 2021: Palmer cited Freedberg and Barron.",
     "second hand: the paper exists (Europe PMC), has no abstract and was not read. REVIEW: that Palmer cites Freedberg and Barron is confirmed by Radomski et al. 2021"),
    ("stain>palmer", "main (w)", "stain", "palmer, item PMID 13183283", "attack-on-attack (undercut of the attacker's paper)",
     "Warren and Marshall 1983, PMID 6134060; Seselja and Strasser 2014, PMID 24986431",
     "PMID 6134060: 'When Palmer examined 1140 gastric suction biopsy specimens he did not use silver stains, so, not surprisingly, he found \"no structure which could reasonably be considered to be of a spirochaetal nature\".' PMID 24986431: 'The perceived refutatory impact of Palmer's study was disproportionate to its methodological rigor.'",
     "yes (letter read in full, quote checked word for word; abstract read)"),
    ("H. pylori>cimetidine", "main (w)", "H. pylori", "acid/stress, item PMID 73797", "undercut",
     "Marshall et al. 1988, PMID 2904568; Rauws and Tytgat 1990, PMID 1971318; Graham et al. 1992, PMID 1558340",
     "PMID 2904568: 'C pylori persisted in all of the cimetidine-treated patients ... When C pylori persisted, 61% of duodenal ulcers healed and 84% relapsed.' PMID 1971318: eradication, 'without altering acid output, ... cures the disease'. None of them names the 1976 trial: aiming at that paper is curation.",
     "yes (abstracts read); the aim at PMID 73797 is my reading. REVIEW: the attacking statement is 'H. pylori causes peptic ulcer' itself, which also excludes the acid view through the stored rivalry, so its trials act on the acid view twice; see relapse>cimetidine"),
    ("relapse>cimetidine", "variant wOnce (REVIEW)", "relapse", "acid/stress, item PMID 73797", "undercut",
     "Marshall et al. 1988, PMID 2904568",
     "'C pylori persisted in all of the cimetidine-treated patients ... When C pylori persisted, 61% of duodenal ulcers healed and 84% relapsed.' The one eradication trial with cimetidine arms, in a statement of its own and taken off 'H. pylori', so no trial is used twice against the acid view. It does not name the 1976 trial either.",
     "yes (abstract read); the aim at PMID 73797 is still a reading"),
    ("stain>palmer-item", "variant wItem", "stain", "bacteria, refuting item PMID 13183283", "undercut (of a refuting item)",
     "Warren and Marshall 1983, PMID 6134060", "As stain>palmer, with Palmer's series entered as a refuting item of the statement.",
     "yes"),
    ("stain>palmer", "variant wWarned", "stain, with the 1940 warning added", "palmer, item PMID 13183283", "attack-on-attack",
     "Freedberg and Barron 1940 (no PMID), with PMID 6134060 and PMID 24986431",
     "Radomski et al. 2021, footnote 7: Freedberg and Barron 'explicitly advise against the employment of hematoxylin-eosin staining technique (later on used by Palmer) ... since in contrast to silver staining ... it did not reveal the spiral bacteria'.",
     "second hand for the 1940 warning"),
    ("stain>palmer", "variant wDisputed", "stain, with two refuting papers added", "palmer, item PMID 13183283", "attack-on-attack",
     "as main; against the attacker: Laine et al. 1997, PMID 9199901; Fallone et al. 1997, PMID 9432319",
     "PMID 9199901: 'The sensitivities of H&E and special stains are comparable at around 90%'. These are evidence against the attacking statement, not attack edges.",
     "yes (abstracts read)"),
    ("palmer>bacteria", "variant wBoth", "palmer", "bacteria, the whole statement", "contradiction",
     "Palmer 1954, PMID 13183283",
     "As reported in PMID 6134060: in 1140 suction biopsies 'no structure which could reasonably be considered to be of a spirochaetal nature'. A second use of the same paper.",
     "second hand"),
    ("bacteria>palmer", "variants wCycle, wCycleDisputed", "bacteria", "palmer, the whole statement", "contradiction",
     "Marshall and Warren 1984, PMID 6145023 (and the other papers of the statement)",
     "PMID 6145023: 'Spiral or curved bacilli were demonstrated in specimens from 58 patients', against 'the living stomach has none'. Europe PMC lists PMID 6145023 among the papers citing Palmer 1954.",
     "yes (abstract read; citation link seen)"),
    ("H. pylori>acid", "variant wOneWay", "H. pylori", "acid/stress, the whole statement", "contradiction",
     "Rauws and Tytgat 1990, PMID 1971318",
     "'H pylori eradication, without altering acid output, will become the mainstay of duodenal ulcer treatment because it cures the disease.'",
     "yes (abstract read)"),
    ("H. pylori>acid/stress", "variant wRivalAttacks", "H. pylori", "acid/stress, the whole statement", "contradiction",
     "as H. pylori>acid", "Written by Attack.rivals from the stored rivalry.", "yes"),
    ("acid/stress>H. pylori", "variant wRivalAttacks", "acid/stress", "H. pylori, the whole statement", "contradiction",
     "none found", "Written by Attack.rivals from the stored rivalry. No paper was found that makes this attack; the exclusion is program 03's framing ('primary cause').",
     "no"),
]

# ----------------------------------------------------------------------------------------------
# cases.tsv
# ----------------------------------------------------------------------------------------------
SRC_L = "Warren and Marshall 1983 Lancet letters (PMID 6134060, text read)"
SRC_K = "Kidd and Modlin 1998 abstract (PMID 9468093)"
SRC_R = "Radomski et al. 2021 full text (PMID 34735634)"
SRC_S = "Seselja and Strasser 2014 abstract (PMID 24986431)"
# Sources added at review: independent reviews used to check the CORRECT column.
SRC_E = "Elbehiry et al. 2023 full text (PMID 36830102)"
SRC_EO = "Egan and O'Morain 2007 abstract (PMID 17382281)"
SRC_SHM = "Suzuki, Hibi and Marshall 2007 full text (PMID 17322988)"
SRC_G = "Graham 2014 abstract (PMID 24833849)"

# id -> (title, probes, year asked, correct with source). Written before any Lean was run (H18: see docstring).
CORRECT = {
    "H01": ("Early reports stand, 1940", "baseline before any attack", "1940",
            "Spiral bacteria in the human stomach are supported by two series (Doenges 1938, 43% of 242 necropsy stomachs; Freedberg and Barron 1940, 37% of 35 gastrectomy specimens) but not settled: neither drew a firm conclusion. Supported, not established, not refuted. Source: " + SRC_L + "; " + SRC_R + " ('small in scale and the results inconclusive', said of Freedberg and Barron). Checked at review: " + SRC_EO + " ('isolated accounts of spiral-shaped bacteria in the stomach')."),
    "H02": ("After Palmer, 1954", "undercut: an attack lowers the weight of the items it names", "1954",
            "Both early reports weigh less than in 1940 and belief in the statement is below its 1940 value; not established. The record does not show the bacteria disproved, so refuted is acceptable only as the view of the time. Source: " + SRC_K + " ('buried by the observations of Palmer'); " + SRC_L + " (Palmer: oral contaminants, post mortem or close to ulcers). Checked at review: " + SRC_E + " (the 1954 study 'did not find the bacteria. This led to a decline in enthusiasm for research on these bacteria')."),
    "H03": ("Nothing happens, 1970", "no decay: an idea nobody attacks further and nobody builds on stays as it is", "1970",
            "Exactly the 1954 state: no new paper for or against is in the record used here, so nothing may move. The idea is down, not gone ('rarely mentioned, except as curiosities'). Source: " + SRC_L + "."),
    "H04": ("A sighting in the dropped years, 1975", "rediscovery: a new item is counted in full while the old ones are still weakened", "1975",
            "Belief rises above its 1954-1970 value because Steer 1975 saw bacteria on the gastric epithelium and argued they were not contaminants; still not established; the early reports stay at their weakened weight (nothing has answered Palmer yet). Source: Steer 1975 abstract (PMID 1184762). Checked at review: " + SRC_E + " ('since the 1970s, when bacteria in the guts of stomach ulcer patients were visualized')."),
    "H05": ("Warren and Marshall, 1984", "attack on an attack: the early reports' weight returns", "1984",
            "The early reports weigh more than in 1970 and no more than in 1940; belief in the statement is above its 1940 value (new direct evidence: bacilli in 58 of 100 patients, cultured from 11). Established or just short of it; unsupported at low belief, contested or refuted would be wrong. Source: " + SRC_L + " ('he did not use silver stains, so, not surprisingly, he found no structure'); Marshall and Warren 1984 abstract (PMID 6145023)."),
    "H06": ("The bacteria are accepted, 1990, 1994, 2005", "the end state", "1990, 1994, 2005",
            "Established in all three years, with no standing disbelief from Palmer: his negative result is explained (wrong stain), not an open counter-finding. Source: NIH consensus 1994 (PMID 8007082) takes the infection as given; " + SRC_R + " ('a method unsuitable for detecting spiral bacteria'). Checked at review: " + SRC_SHM + " ('totally reversed the false dogma that the stomach was sterile')."),
    "H07": ("Never above the original", "the bound on reinstatement", "every year",
            "In every year each early report weighs at most what it weighed in 1940, and belief in the statement is at most what its own evidence gives un-attacked. Source: the agreed design ('the original belief does not get stronger'); history agrees, the early reports are read today as genuine sightings and no more."),
    "H08": ("Is the reinstatement full?", "how much of the lost weight comes back", "2005",
            "Full: the early reports are accepted today as real sightings of gastric helicobacters ('prescient identification by Doenges'), and Palmer's objection is regarded as answered. Each early report should be back at, or very close to, its 1940 weight. Source: " + SRC_K + "; " + SRC_R + ". Checked at review: " + SRC_SHM + " ('microorganisms had been described in the gastric mucosa since the 1890s')."),
    "H09": ("Palmer's attack by year", "timing from the year filter, no date field", "1953, 1954, 1982, 1983",
            "No effect before 1954 (Palmer unpublished). Full effect 1954 to 1982. Weaker from 1983, when the answer to it is published. No year is set by hand anywhere. Source: publication years of PMID 13183283 and PMID 6134060 (Europe PMC)."),
    "H10": ("The staining warning is older than Palmer", "an attack whose answer was already in print; a disputed history", "1954",
            "Contested. On the evidence, Palmer's attack should be weak from the day it appeared: Freedberg and Barron 1940 had already warned that haematoxylin and eosin does not show the bacteria and silver does, and Palmer cited them (" + SRC_R + ", footnote 7; " + SRC_S + ": 'perceived refutatory impact ... disproportionate to its methodological rigor'). In the field it was taken at full strength (" + SRC_K + "), or the idea was already abandoned before 1954 (" + SRC_R + "). Direction: entering the 1940 warning must weaken Palmer's attack in 1954, not only from 1983."),
    "H11": ("Palmer entered as a refuting item instead", "undercut of a refuting item; the 'spares' hypothesis", "1954, 1984, 2005",
            "Same story by another route: Palmer's negative series counts against the statement from 1954, and counts less from 1983 once its method is undercut. Belief must not rise above what the supporting papers give alone. Source: " + SRC_L + "."),
    "H12": ("Palmer also contradicts the statement", "an attack that may do too much: one paper used as undercut and as contradiction", "1954, 2005",
            "Palmer's paper should count once. Used both to undercut the early reports and to contradict the statement it is counted twice, and belief in 1954 falls further than the record supports; by 2005 the contradiction should be gone with the undercut, because the same answer (no silver stain) applies to both. Source: " + SRC_L + "; program 03 rule (each paper once)."),
    "H13": ("The new findings contradict Palmer's statement", "a cycle: Palmer undercuts the reports, the statement they support contradicts Palmer", "1954, 1984, 2005",
            "Palmer's statement ('no spirochaetes in the living stomach') is false and should end refuted or near it once bacilli are seen in 58 of 100 living patients and cultured; its attack then weighs close to nothing and the early reports are close to fully restored. The answer must not depend on how many rounds the evaluator runs. Source: Marshall and Warren 1984 abstract (PMID 6145023); " + SRC_L + "."),
    "H14": ("H. pylori causes peptic ulcer, own evidence", "the causal claim, apart from the existence claim", "1984, 1990, 1994, 2005",
            "1984: proposed, not established ('may be an important factor'). 1990: strongly supported by two randomised trials, either established or not yet. 1994 and 2005: established. Source: Marshall and Warren 1984 abstract (PMID 6145023); NIH consensus 1994 (PMID 8007082); Huang et al. 2002 (PMID 11809181)."),
    "H15": ("Stress and acid as the primary cause, 1984", "the rival before the trials", "1984",
            "The dominant view: acid suppression heals ulcers (cimetidine trials) and vagotomy works, so stress-driven acid as the primary cause is the accepted reading; H. pylori as cause is not established. Source: " + SRC_R + " (acid research line, vagotomy 'the most effective and reliable treatment' until the late 1970s); Blackwood et al. 1976 abstract (PMID 73797)."),
    "H16": ("The rivalry after the eradication trials", "do the old acid papers keep voting against the winner?", "1994, 2005",
            "H. pylori established as a cause; stress-driven acid as the PRIMARY cause refuted (acid stays a co-factor). The healing trials are not wrong, they do not show cause: ulcers relapse unless the bacterium is eradicated, and eradication cures 'without altering acid output'. Source: NIH consensus 1994 (PMID 8007082); Rauws and Tytgat 1990 abstract (PMID 1971318); Marshall et al. 1988 abstract (PMID 2904568); program 03 case R05 (Lanas and Chan 2017, PMID 28242110). Checked at review: " + SRC_G + " ('H. pylori infection underlies gastric ulcer disease, gastric cancer and duodenal ulcer disease'); the NIH panel's own wording is treatment 'with antimicrobial agents in addition to antisecretory drugs' (PMID 7920747), so 'refuted' fits only the PRIMARY-cause reading."),
    "H17": ("Leave each attack out in turn", "which attack edges carry the result", "1954, 1984, 2005",
            "Palmer's two undercuts are what lower the statement in 1954; the 1983 answer is what restores the early reports; no single attack should change the 2005 verdict on the bacteria (established on the modern evidence alone). Source: the record above."),
    "H18": ("The answer to Palmer is itself disputed", "a third link: evidence against the attacker of the attacker", "1996, 1997, 2005",
            "Contested as to the stain: Laine et al. 1997 (PMID 9199901) and Fallone et al. 1997 (PMID 9432319) found haematoxylin and eosin about 92% sensitive for H. pylori, so 'he used the wrong stain' is not the whole reason Palmer saw nothing. Direction: these papers weaken the answer to Palmer. But the early reports must not lose standing in 1997: Palmer is contradicted by direct observation whatever the reason for his failure, and nobody re-opened the question. (Written after the main world was run, before this variant was run.) Added at review: Warren's own 1983 letter says the bacteria are present 'in numbers large enough to see on routine histology' and only 'difficult to see' with haematoxylin and eosin."),
}

# id -> (observed_today, mark_today, observed_attack, mark_attack, why)
# "Today" is today's core with no attacks. For the bacteria it is the best curation today has:
# Palmer's series as a refuting item on the statement (`bacteriaToday`).
OBSERVED = {
    "H01": ("belief 2/3, disbelief 0, unsupported [today_bacteria]", "PASS",
            "belief 2/3, disbelief 0, unsupported; both early reports weigh 1/2 [bacteria_nums, items_1940]", "PASS",
            "Two observational series give 2/3, short of the 4/5 line: supported, not established. Before Palmer the two systems agree exactly (before_palmer)."),
    "H02": ("belief 1/2, disbelief 1/4, contested; the early reports still weigh 1/2 each [today_bacteria]", "PASS",
            "belief 2/5, disbelief 0, unsupported; each early report 1/2 -> 1/4; Palmer's two attacks at strength 1/2 [bacteria_nums, items_1954, strengths_by_year]", "PASS",
            "Both get the conclusion (below 1940, not established). Today does it with a counter-item: the early reports keep full weight and disbelief appears. The attack does what the record says: the reports themselves weigh less, and nothing is disbelieved. REVIEW: the mark is on the statement (belief and verdict). The first clause of the correct column, the reports weighing less, is not met by today's core; that is what H07 to H09 mark."),
    "H03": ("belief 1/2, disbelief 1/4, contested: same as 1954 [today_bacteria]", "PASS",
            "belief 2/5 in every year from 1954 to 1974 [no_decay]", "PASS",
            "No decay in either system. Nothing in the attack layer moves without a publication year. REVIEW: 'nothing happens' is a property of the record entered. The sentence quoted in the correct column cites a 1967 sighting (Ito); with it entered, belief is 5/8 from 1967, not 2/5, and the early reports stay at 1/4 (ito_1967). The no-decay result is unaffected."),
    "H04": ("belief 3/5, disbelief 1/5, unsupported (1954: 1/2) [today_between]", "PASS",
            "belief 5/8, unsupported (1954: 2/5); Steer's paper at full weight 1/2, early reports still 1/4 [between_years]", "PASS",
            "A new sighting counts in full on a weakened statement: the idea can be rediscovered without first answering the old attack. REVIEW: Steer's abstract does not say the bacteria were spiral, and a companion paper of the same year names Pseudomonas aeruginosa; the item supports 'bacteria live on the gastric epithelium' and its use here is a reading. Without it 1975 equals 1970 and 1985 is still established (leave_one_paper_out)."),
    "H05": ("belief 2/3, disbelief 1/6, unsupported: exactly the 1940 belief, in the year the organism was cultured; no item weight can change [today_bacteria]", "FAIL",
            "belief 16/21 (0.762), unsupported; each early report 1/4 -> 3/8; Palmer's attack 1/2 -> 1/4 [bacteria_nums, items_1984, strengths_by_year]", "PASS",
            "Today: Palmer's item cannot be answered, so it holds the statement at its 1940 level. Attack: the weight returns (to 3/8, not above 1/2) and belief is just short of the line. Un-attacked the statement is established in 1984 at exactly 4/5: this is the one asked year where the attacks change a verdict (flip_1984). Established follows in 1985 either way. REVIEW: the 1984 verdict sits on the line and depends on how many 1984 confirmations are entered. With Rollason et al. 1984 added: un-attacked 5/6 established, attacked with no answer 11/14 unsupported, attacked and answered 21/26 established, today's core (5/7, 1/7) unsupported: there the answer to Palmer carries the verdict and today's core misses it. With Jones et al. 1984 as well, the attacked statement is established with or without the answer and today's core is still unsupported at (3/4, 1/8) (second_confirmation_1984). Both marks hold in all three records."),
    "H06": ("established in all three, belief 29/35 (0.829), disbelief 3/35 standing [today_bacteria]", "PASS",
            "established in all three, belief 133/148 (0.899), disbelief 0 [bacteria_timeline, bacteria_nums, never_disbelieved]", "PASS",
            "Today's core gets the end state right here: seven supporting papers outvote one refuting series. What it keeps is Palmer's vote, 3/35 of disbelief for ever. With attacks the disbelief is 0 in every year. REVIEW: today's PASS is on the verdict only; the second clause of the correct column (no standing disbelief) is not met by today's core."),
    "H07": ("cannot be asked: nothing falls, so nothing returns", "INEXPRESSIBLE",
            "each early report at most 1/2 in every year; belief in the statement at most its un-attacked belief in every year; adding the answer never lowers either, at any depth [early_never_above, never_above, reinstated]", "PASS",
            "Three theorems over all years, from the prototype's general results: forall_opinionAt, opinionAt_belief_le, reinstate_of_defends."),
    "H08": ("cannot be asked: item weights do not move, and Palmer's refuting item never loses weight", "INEXPRESSIBLE",
            "each early report 3/8 in 2005 against 1/2 in 1940: half of the lost 1/4 is back (in 2014: weight 3/7, so 5/28 of the lost 7/28 is back). The answering statement has belief 1/2 and reads 'unsupported' [half_restored]", "FAIL",
            "The attack on the attack does too little. Its one 1983 paper is a letter, kind observational, weight 1/2, so it removes half of Palmer's attack. Full reinstatement needs the answer believed near 1; no single paper below kind definitional can do that. With the cycle variant (H13) the reports reach 0.485 of 0.5. REVIEW: 'half' is nothing but the weight of the kind given to the letter. Entered as text-mined, review or mechanistic, the share that comes back is 3/10, 3/5 or 7/10 and the report weighs 13/40, 2/5 or 17/40 in 2005; no verdict on the bacteria changes (half_is_the_kind)."),
    "H09": ("Palmer's item counts from 1954 (the year filter) at weight 1/2 and never weakens [today_bacteria]", "FAIL",
            "Palmer's attacks: 0 in 1953, 1/2 in 1954 and 1982, 1/4 in 1983 and 2005, 1/7 in 2014; before 1954 the statement equals its own opinion [strengths_by_year, before_palmer]", "PASS",
            "All timing comes from the publication years of the attacking statements' papers. Today's core has the start right and no way to weaken the item afterwards."),
    "H10": ("cannot be stated: no attack on an item", "INEXPRESSIBLE",
            "with the 1940 warning entered on the answering statement, Palmer's attack has strength 1/4 in 1954 (not 1/2), each early report 3/8 (not 1/4), belief 6/11 (not 2/5) [warned_from_the_start]", "PASS",
            "Direction right. The main world (warning left out) matches what the field did; this variant matches what the evidence warranted. The prototype cannot hold both: it has no way to say an answer was valid and unheeded. The 1940 paper is used twice here (as a report and as the warning) and no check reports that."),
    "H11": ("cannot be stated: no attack on an item", "INEXPRESSIBLE",
            "1954 (1/2, 1/4) contested; 1984 (3/4, 1/16) unsupported; 2005 (29/33, 1/33) established; Palmer's item 1/2 -> 1/4; ceiling 29/32 [palmer_as_item, palmer_as_item_bound, palmer_as_item_ceiling]", "PASS",
            "Works, and stays under what the supporting papers give alone. But a refuting item is undercut, so World.spares is false and the 'never above its own evidence' theorem does not apply; World.notes says so. In this encoding the early reports never lose weight, so it does not show the curve the case is about."),
    "H12": ("cannot be stated: no attacks", "INEXPRESSIBLE",
            "1954: belief 1/4, disbelief 3/8, contested (undercut alone 2/5 and 0; refuting item alone 1/2 and 1/4). 2005: (133/153, 5/153) established. problems = [] and notes = [] [palmer_twice]", "FAIL",
            "The paper counts twice and nothing reports it: the checks catch the same statement with the same aim, not one statement with two aims at one target. The damage fades by 2005 because the one undercut of Palmer's paper weakens both uses."),
    "H13": ("cannot be stated: no attacks", "INEXPRESSIBLE",
            "a cycle of three attacks. Belief bracket: 1954 170/341 to 86/171 (0.499 to 0.503); 1984 0.7896 to 0.7897; 2005 0.9052. Palmer's statement: contested 1954, unsupported 1984 (disbelief 0.74), refuted 2005 (14/457, 401/457). Early reports 0.485 of 0.5 in 2005 [cycle_found, cycle_bracket, cycle_between, cycle_restores]", "PASS",
            "The result does not depend on the cycle treatment beyond the third decimal, and no verdict depends on it. This is the encoding that gives a near-full reinstatement and a refuted Palmer. Its odd side: in 1954 the two reports Palmer undercuts already count against him, so his attack starts at 0.33, not 0.5."),
    "H14": ("1984 unsupported (0, 0); 1990 established 34/37; 1994 established 145/151; 2005 established 199/205 [ulcer_own]", "PASS",
            "the same: nothing attacks this statement [ulcer_own]", "PASS",
            "In this file Marshall and Warren 1984 sits on the existence claim, so the causal claim has no paper until the first trial in 1988."),
    "H15": ("acid/stress established 20/23; H. pylori refuted, disbelief 20/23, with no paper of its own either way [rivalry_today]", "PASS",
            "the same: no attack is published yet [rivalry_attack]", "PASS",
            "Right as the view of the time. But 'refuted' at 0.87 for a claim nobody had tested comes only from the exclusion, which is how the core Rivalry reads a rival; the attack layer does not touch it. REVIEW: the pass leans on 'as the view of the time'. Nothing had tested the claim, and Rollason et al. 1984 found no association with ulcer; a reader who wants 'unsupported' for an untested claim would mark both columns FAIL. It also depends on the cimetidine trial being graded rct: as mechanistic, 1984 is unsupported for both rivals (rivalry_one_step)."),
    "H16": ("1990 both contested; 1994 both unsupported: H. pylori (145/191, 40/191), acid/stress (40/191, 145/191); 2005 established and refuted [rivalry_today]", "SILENT",
            "1990, 1994 and 2005: H. pylori established, acid/stress refuted; 1994 H. pylori (211555/229369, 60/1519), about 0.92 and 0.04; the cimetidine trial 17/20 -> 51/1510 [rivalry_attack, acid_items_1994]", "PASS",
            "Today the 1976 cimetidine trial keeps voting against H. pylori through the exclusion, so in the year of the NIH consensus the core says nothing. One undercut fixes it, and it is the only attack that matters here (rivalry_leave_one_out). Program 03 passed this case because it entered no support for the acid view. A contradiction alone is slower: acid/stress is refuted only in 2005 (one_way_contradiction). Vagotomy is not attacked (no paper found) and keeps weight 1/2. No end year is emulated for this case in programs 03, 09 or 10a. REVIEW, three checks. (1) Today's SILENT is fragile: with the cimetidine trial one step lighter (17/20 to 4/5) today's core reads H. pylori established in 1994 at 145/181 = 0.801, and as mechanistic at 145/171; the trial is a randomised trial of healing, not of cause (rivalry_one_step). (2) The attack's PASS is robust: with the undercut carried by its own statement and its own paper (Marshall et al. 1988, taken off 'H. pylori', so no trial acts twice on the acid view), 1994 and 2005 are still established and refuted; 1990 becomes unsupported (once_only). (3) With the 1984 null result of Rollason et al. entered against the causal claim, today's core never reads H. pylori established, not even in 2005; the attack world does from 1994 (rollason_against_cause)."),
    "H17": ("cannot be asked: no attacks to leave out", "INEXPRESSIBLE",
            "1954 belief: 4/7 with one of Palmer's two attacks left out (2/5 with both); 2005: 25/28 without the answer (133/148 with). No single attack changes any verdict on the bacteria in any asked year; with both Palmer attacks out, 1984 is established. In the rivalry only the cimetidine undercut matters (1990 and 1994) [leave_one_out, leave_one_out_verdicts, both_palmer_attacks_out, rivalry_leave_one_out, leave_one_paper_out]", "PASS",
            "On the existence claim the attacks move numbers, not verdicts, except 1984, which sits exactly on the 4/5 line un-attacked. Leaving out any one modern paper keeps 1985 established (lowest 21/26). REVIEW: with Rollason et al. 1984 entered, leaving out the answer to Palmer does change a verdict (1984: established to unsupported); with Jones et al. as well, no attack changes any verdict (second_confirmation_1984). One step of evidence kind for the 1983 letter, Palmer's paper, the two early reports, the first volunteer paper or Marshall and Warren 1984 changes no verdict on the bacteria in any asked year (half_is_the_kind, one_step_kinds)."),
    "H18": ("cannot be stated: no attacks", "INEXPRESSIBLE",
            "in 1997 the answering statement falls 1/2 -> 1/4, Palmer's attack rises 1/4 -> 3/8, and each early report falls 3/8 -> 5/16; belief in the statement 133/148 -> 283/316. With the cycle variant the reports go 0.485 -> 0.473 [stain_disputed]", "FAIL",
            "The attack does too much. A fair quarrel about staining travels down the chain and takes weight from papers of 1938 and 1940, sixty years on. The reinstatement guarantee still holds (never below the unanswered 1/4), so no theorem is broken; the history is. A reinstatement that rests only on one answer is as fragile as that answer. Resting it on the direct contradiction of Palmer (H13) nearly removes the effect."),
}

CASE_COLS = ["id", "title", "probes", "year_asked", "correct", "observed_today", "mark_today", "observed_end_year",
             "mark_end_year", "observed_attack", "mark_attack", "why"]


def write(name: str, cols: list[str], rows: list[tuple]) -> None:
    for r in rows:
        assert len(r) == len(cols), (name, r[0], len(r), len(cols))
        assert all("\t" not in str(c) and "\n" not in str(c) for c in r), (name, r[0])
    with (OUT / name).open("w", newline="") as f:
        wr = csv.writer(f, delimiter="\t", quoting=csv.QUOTE_NONE, quotechar=None, escapechar=None, lineterminator="\n")
        wr.writerow(cols)
        wr.writerows(rows)


def main() -> None:
    OUT.mkdir(parents=True, exist_ok=True)
    write("record.tsv", RECORD_COLS, RECORD)
    write("attacks.tsv", ATTACK_COLS, ATTACKS)
    assert CORRECT.keys() == OBSERVED.keys()
    cases = []
    for cid, (title, probes, year, correct) in CORRECT.items():
        today, mark_today, attack, mark_attack, why = OBSERVED[cid]
        cases.append((cid, title, probes, year, correct, today, mark_today, "n/a", "n/a", attack, mark_attack, why))
    write("cases.tsv", CASE_COLS, cases)
    for col, idx in (("today", 6), ("attack", 10)):
        tally = {m: sum(1 for c in cases if c[idx] == m) for m in ("PASS", "FAIL", "SILENT", "INEXPRESSIBLE")}
        print(f"{len(cases)} cases, {col}: {tally}")
    print(f"{len(RECORD)} record rows, {len(ATTACKS)} attack rows -> {OUT}")


if __name__ == "__main__":
    main()
