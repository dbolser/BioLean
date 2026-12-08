"""Program 11, case study "amyloid": the record, the attack edges and the case table.

The spec below is the single source for data/stress/11/amyloid/{record,attacks,cases}.tsv. The Lean
file BioLean/Stress/Attack/Amyloid.lean is written by hand; this script checks it against the spec.

What it does
  1. Fetches every PMID from the Europe PMC REST API (core record) and takes the YEAR, FIRST AUTHOR
     and JOURNAL from there, never from the spec. A paper is "verified" when Europe PMC returns it
     and the first author's surname matches the one expected in the spec.
  2. Checks every attack quote: the quote must be a substring of the fetched abstract or title
     (whitespace and HTML tags normalised). Quotes taken from a publisher page are marked so and are
     not machine-checked here.
  3. Flags any paper Europe PMC marks as retracted, with the notice it points to.
  4. Checks that every `pmid := N, year := Y, kind := .k` item in the Lean file agrees with the
     spec (kind) and with Europe PMC (year).
  5. Writes the three tables.

Run:  uv run scripts/stress/attack_amyloid.py [--cache DIR]
The requests carry a generic User-Agent and nothing else. Downloads are untrusted data: with
--cache they go to DIR as JSON and are only ever parsed as JSON.

Reviewed 2026-11-14 by a second reader: every PMID fetched again and every abstract read for
direction. Rows whose direction is only partly what the statement says are marked "partly" (was
"supports"). Papers the review added are at the end of PAPERS; the edges it added are in
VARIANT_ATTACKS and are pinned in the Lean file as variants, not as part of the world W.

Year rule: Europe PMC `pubYear` (the issue year). Five weighed papers were online the year before:
36449413 (lecanemab, online 2022-11), 33135381 (Knopman, 2020-11), 36043526 (Pang, 2022-08),
16369530 (Rovelet-Lecrux, 2005-12) and, found at review, 20031278 (Reed, online 2010-01). The earlier programs use pubYear too (36449413 is 2023 in 03).
"""
import argparse, csv, json, os, re, sys, time, urllib.request

ROOT = os.path.abspath(os.path.join(os.path.dirname(os.path.abspath(__file__)), "..", ".."))
OUT = os.path.join(ROOT, "data", "stress", "11", "amyloid")
LEAN = os.path.join(ROOT, "BioLean", "Stress", "Attack", "Amyloid.lean")
EPMC = "https://www.ebi.ac.uk/europepmc/webservices/rest/search?query=EXT_ID:{}%20AND%20SRC:MED&format=json&resultType=core"

# ---------------------------------------------------------------------------------------------
# Papers. (pmid, expected first-author surname, kind, statement, direction, finding)
# kind is an EvidenceKind of the core, or "warrant" (cited for an aim, not weighed) or "source"
# (cited for a "correct" answer, not weighed). direction: supports = supports the statement it is
# entered on. The finding is a close paraphrase of the abstract (or the title when there is none).
# ---------------------------------------------------------------------------------------------
PAPERS = [
    # cascade: amyloid-beta accumulation causes Alzheimer's disease
    (1671712, "Goate", "observational", "cascade", "supports", "an APP missense mutation segregates with familial Alzheimer's disease"),
    (1566067, "Hardy", "hypothesis", "cascade", "supports", "proposes the amyloid cascade hypothesis (no abstract; title)"),
    (7596406, "Sherrington", "observational", "cascade", "supports", "missense mutations in a new gene (S182, later PSEN1) in early-onset familial AD"),
    (7638622, "Levy-Lahad", "observational", "cascade", "supports", "a point mutation in STM2 (later PSEN2) in Volga German AD kindreds"),
    (8705854, "Scheuner", "mechanistic", "cascade", "supports", "PS1, PS2 and APP mutations linked to familial AD raise Abeta42 in vivo (blinded plasma comparison, carriers against controls)"),
    (16369530, "Rovelet-Lecrux", "observational", "cascade", "supports", "duplication of the APP locus causes early-onset AD with cerebral amyloid angiopathy"),
    (22801501, "Jonsson", "observational", "cascade", "supports", "the APP A673T variant protects against AD and age-related cognitive decline"),
    # dissociation: plaque burden is dissociated from dementia
    (1549228, "Arriagada", "observational", "dissociation", "supports", "dementia severity tracks neurofibrillary tangles, not the degree of senile plaque deposition"),
    (19001171, "Aizenstein", "observational", "dissociation", "supports", "9 of 43 unimpaired elderly had amyloid deposition; it was not associated with worse cognition"),
    # preclinical: amyloid changes precede symptoms by decades
    (22784036, "Bateman", "observational", "preclinical", "supports", "in dominantly inherited AD, Abeta deposition is detected 15 years before expected symptom onset"),
    (23477989, "Villemagne", "observational", "preclinical", "supports", "Abeta deposition reaches positivity about 17 years before dementia: a prolonged preclinical phase"),
    # rejectCascade: the cascade hypothesis should be rejected
    (25231068, "Morris", "review", "rejectCascade", "supports", "reviews inconsistencies: Abeta in the cognitively normal, weak plaque-cognition correlation; genetics can be read without Abeta"),
    (26007212, "Herrup", "review", "rejectCascade", "supports", "argues that the time has come to reject the amyloid cascade hypothesis"),
    # defence: the objections are answered
    (27025652, "Selkoe", "review", "defence", "supports", "review at 25 years: new evidence supports Abeta imbalance as an early, often initiating factor"),
    # noBenefit: in these trials, lowering or targeting amyloid did not slow decline
    (18640458, "Holmes", "observational", "noBenefit", "supports", "AN1792 follow-up: plaques cleared, but no improvement in survival or time to severe dementia"),
    (23883379, "Doody", "rct", "noBenefit", "supports", "semagacestat did not improve cognition; the higher dose worsened functional ability"),
    (24450891, "Salloway", "rct", "noBenefit", "supports", "bapineuzumab did not improve clinical outcomes"),
    (24450890, "Doody", "rct", "noBenefit", "supports", "solanezumab failed to improve cognition or functional ability"),
    (29365294, "Honig", "rct", "noBenefit", "supports", "solanezumab in mild AD did not significantly affect cognitive decline"),
    (29719179, "Egan", "rct", "noBenefit", "supports", "verubecestat did not reduce cognitive or functional decline in mild-to-moderate AD"),
    (30970186, "Egan", "rct", "noBenefit", "supports", "verubecestat in prodromal AD: no benefit; some measures worse than placebo"),
    (31764959, "Wessels", "rct", "noBenefit", "supports", "lanabecestat did not slow cognitive or functional decline"),
    (33632704, "Ackley", "metaAnalysis", "noBenefit", "supports", "instrumental-variable meta-analysis of 14 trials: amyloid reduction does not substantially improve cognition"),
    (36121669, "Ostrowitzki", "rct", "noBenefit", "supports", "crenezumab did not reduce clinical decline in early AD"),
    (37966285, "Bateman", "rct", "noBenefit", "supports", "gantenerumab lowered plaque burden but was not associated with slower clinical decline"),
    # tooLate: the trials tested the drugs too late in the disease
    (22133718, "Sperling", "review", "tooLate", "supports", "asks why drugs aimed at the initial stages are tested in patients at the end stage"),
    # earlyAlsoFails: anti-amyloid treatment before symptoms also failed
    (33464300, "Sperling", "rct", "earlyAlsoFails", "supports", "atabecestat in preclinical AD: dose-related cognitive worsening"),
    (34155411, "Salloway", "rct", "earlyAlsoFails", "partly", "gantenerumab and solanezumab in dominantly inherited AD: no benefit on cognitive measures. REVIEW: the abstract reports the failure in the symptomatic ('did not slow cognitive decline in symptomatic DIAD') and says 'the asymptomatic groups showed no cognitive decline', so treatment before symptoms was not tested by it. Moving it to noBenefit changes no verdict (theorem dian_tu_moved)"),
    (37458272, "Sperling", "rct", "earlyAlsoFails", "supports", "solanezumab in preclinical AD (A4) did not slow cognitive decline over 240 weeks"),
    # removalInsufficient: the failed drugs did not remove enough plaque
    (35177833, "Karran", "review", "removalInsufficient", "supports", "plaque must fall to about 20 centiloids to show clinical benefit; drug properties differ"),
    # lowering: lowering brain amyloid slows cognitive decline
    (33720637, "Mintun", "rct", "lowering", "supports", "donanemab phase 2: better composite score than placebo at 76 weeks; secondary outcomes mixed"),
    (35542991, "Budd Haeberlein", "rct", "lowering", "partly", "aducanumab: EMERGE met its primary endpoint, ENGAGE did not (one paper, two trials, opposite results; entered as support, as the sponsor and the FDA read it)"),
    (36449413, "van Dyck", "rct", "lowering", "supports", "lecanemab: moderately less decline than placebo at 18 months (CDR-SB difference -0.45)"),
    (37459141, "Sims", "rct", "lowering", "supports", "donanemab phase 3 significantly slowed clinical progression at 76 weeks"),
    (36043526, "Pang", "metaAnalysis", "lowering", "supports", "instrumental-variable meta-analysis of 16 trials: each 0.1 SUVR drop goes with less decline; corrects the 2021 analysis"),
    # aduNotShown
    (33135381, "Knopman", "review", "aduNotShown", "supports", "re-analysis: aducanumab's efficacy cannot be proven by trials with divergent outcomes"),
    # lecanemabDoubt
    (37334596, "Kepp", "review", "lecanemabDoubt", "supports", "16 cautionary notes: lecanemab's efficacy is not clinically meaningful; possible unblinding and dropout bias"),
    # belowMCID: the antibody effects are too small to matter
    (38253509, "Ebell", "metaAnalysis", "belowMCID", "partly", "19 publications, 23,202 participants: small improvements, none exceeding the minimal clinically important difference. REVIEW: supports the statement's text; opposes its formal claim (no effect): 'provide small benefits on cognitive and functional scales' (AM-13)"),
    (41985900, "Nonino", "metaAnalysis", "belowMCID", "partly", "Cochrane review, 17 trials, 20,342 participants: effect on cognition and dementia severity at 18 months is trivial. REVIEW: supports the statement's text; the pooled effect excludes zero (SMD -0.11, CI -0.16 to -0.06), worded 'little to no difference' (AM-13)"),
    # cochraneDisputed
    (42516031, "Snyder", "review", "cochraneDisputed", "supports", "the Cochrane review pooled antibodies that do and do not clear amyloid; serious flaws"),
    (42625495, "Bernath", "review", "cochraneDisputed", "supports", "a dilution effect from monomer-selective antibodies hides the benefit of lecanemab and donanemab"),
    (42150345, "Frederiksen", "review", "cochraneDisputed", "supports", "class-level aggregation obscures clinically relevant heterogeneity (no abstract; title)"),
    # star56: the Abeta*56 oligomer impairs memory
    (16541076, "Lesné", "mechanistic", "star56", "supports", "a 56 kDa Abeta assembly from Tg2576 brain, given to young rats, disrupts memory (RETRACTED 2024)"),
    (17251414, "Billings", "mechanistic", "star56", "partly", "in 3xTg-AD mice training lowers Abeta*56 and tau pathology and delays decline. REVIEW: a correlation in an in vivo study (training lowers the oligomer and improves performance); Abeta*56 is named in the title, the abstract says 'Abeta oligomers associated with cognitive decline'. Kind kept as mechanistic (in vivo); one rung down changes the 2024 and 2025 verdicts (theorem star56_2024_one_rung)"),
    (17548355, "Cheng", "mechanistic", "star56", "supports", "hAPP mice matched for Abeta*56 have similar deficits whatever the plaque load (Lesné and Ashe are co-authors)"),
    (20031278, "Reed", "mechanistic", "star56", "supports", "Abeta*56 given to rats impairs cognition in a concentration-dependent way (RETRACTED 2026)"),
    (23576130, "Lesné", "observational", "star56", "partly", "human brain: Abeta*56 correlates with pathological tau in the cognitively intact; lowest in probable AD. REVIEW: no memory measure; entered as support because the authors 'propose that Abeta*56 may play a pathogenic role very early'"),
    (28487416, "Amar", "inVitro", "star56", "supports", "Abeta*56, not dimers or trimers, alters neuronal signalling and tau phosphorylation in cultured neurons (RETRACTED 2025)"),
    (38433923, "Liu", "mechanistic", "star56", "supports", "Ashe laboratory, without Lesné: Abeta*56 from Tg2576 injected into mouse hippocampus impairs memory"),
    # the notices
    (35862524, "Piller", "review", "lesne06Unreliable", "supports", "news investigation: signs of fabrication in scores of Alzheimer's articles (kind: no kind fits journalism; entered as review). LINK TO LESNE 2006: not in the one-line abstract. REVIEW: corroborated at second hand, not from the article itself: the Wikipedia page on Sylvain Lesné (read 2026-11-14) cites this piece for questioned Western blots in Lesné's Abeta*56 work, and Desai 2024 (PMID 38375650, 'Abeta*56: the star that never was') discusses 'a report of alleged fraud'. Two letters in Science reply to it (PMID 36007030, 36007039), neither read"),
    (38914864, "Lesné", "curatedDb", "lesne06Unreliable", "supports", "retraction note for Lesné 2006: figures show signs of excessive manipulation (kind: no kind fits a notice; entered as curatedDb)"),
    (35727863, "Foley", "review", "amar17Unreliable", "supports", "editorial expression of concern for Amar 2017 (no abstract; entered as review)"),
    (41433422, "Foley", "curatedDb", "amar17Unreliable", "supports", "retraction of Amar 2017 (no abstract; entered as curatedDb)"),
    (41896061, "Reed", "curatedDb", "reed11Unreliable", "supports", "retraction notice for Reed 2011 (no abstract; entered as curatedDb)"),
    # oligomerDoubt
    (22286176, "Benilova", "review", "oligomerDoubt", "supports", "no agreed experimental description of the toxic Abeta oligomer; data cannot be compared between groups"),
    # cited only
    (30273553, "Mullane", "warrant", "edge trials>cascade", "n/a", "drugs that reduce brain amyloid had no effect on decline, so the hypothesis is incorrect or the disease becomes independent of Abeta"),
    (30610216, "Panza", "warrant", "edge trials>cascade", "n/a", "drugs that removed monomeric Abeta or plaques should have produced clinical benefit"),
    (36797987, "Hardy", "warrant", "edge success>trialsC", "n/a", "commentary: the lecanemab trial 'is proof that reducing brain amyloid has a clear clinical benefit, consistent with the amyloid hypothesis'; also 'most earlier amyloid antibody trials slowed or prevented amyloid build-up but did not cause amyloid removal' (no abstract; full text read by the reviewer)"),
    (12130773, "Hardy", "source", "correct answers AM-02", "n/a", "2002 review: accumulation of Abeta is the primary influence driving AD pathogenesis"),
    (42878647, "Lasserson", "source", "correct answers AM-01, AM-12", "n/a", "2026 Cochrane editorial: competing values, conflicting views (no abstract; title)"),
    # added by the review, 2026-11-14. The first three are items of variant statements in the Lean file, not of W.
    (37183523, "Kepp", "review", "postTrialCritique", "supports", "MISSING FROM THE RECORD. Updated critical review after the antibody trials: the trials show 'no or uncertain clinical effect on cognition'; 'the data point to Abeta playing a minor aetiological role'. 201 citations in Europe PMC. Variant WK"),
    (37833948, "Fedele", "review", "postTrialCritique2", "supports", "review: results of the anti-Abeta trials 'indicate that this peptide plays a minor role in the pathogenesis of AD'. Variant WK2"),
    (38375650, "Desai", "review", "fraudEssay", "supports", "commentary, 'Alzheimer Disease research and Abeta*56: The star that never was': 'discusses a report of alleged fraud'. Title and two-line abstract only; text not read; kind: no kind fits a commentary"),
    (39532243, "Castellani", "source", "missing papers, AM-01", "n/a", "2025 review, not weighed: 'it appears that Abeta neither drives nor mitigates the disease process'. A third post-trial critique"),
    (38641654, "Selkoe", "source", "missing papers, AM-01", "n/a", "2024 perspective, not weighed: antibodies to Abeta, 'long debated as a causative factor', 'slow cognitive decline'. A post-trial defence; its abstract does not answer Kepp 2023"),
    (39119857, "Daly", "source", "correct answers AM-01", "n/a", "2024 review by a philosopher of science: 'Disputes about the scientific validity of the amyloid-beta hypothesis ... have been held since the early 1990s, with little constructive progress made between opposing sides despite recent therapeutic progress'"),
    (24289820, "Hayden", "source", "correct answers AM-06", "n/a", "2013 review of Abeta oligomers: 'the amyloid beta-protein oligomer system remains enigmatic'; the text reports the Abeta*56 result without dispute"),
    (29843241, "Cline", "source", "correct answers AM-06", "n/a", "2018 review of the oligomer hypothesis: lists Abeta*56 with dimers and trimers as species found in AD brain, without dispute (full text)"),
    (36007030, "Selkoe", "source", "reply to PMID 35862524, not weighed", "n/a", "letter: 'News story miscasts Alzheimer's science' (no abstract; title). A published reply to the 2022 report that the record does not weigh"),
    (36007039, "Ashe", "source", "reply to PMID 35862524, not weighed", "n/a", "letter: 'Alzheimer's target still viable but untested' (no abstract; title). A published reply to the 2022 report that the record does not weigh"),
]

PUBLISHER_CHECKED = {
    38914864: "retraction text read on the publisher page https://www.nature.com/articles/s41586-024-07691-8 (2026-11-14) by the case author; Crossref lists it as a retraction of 10.1038/nature04533. REVIEW: the page asked the reviewer for a login; the quoted wording was confirmed at second hand only (Wikipedia page on Sylvain Lesné)",
    36797987: "REVIEW: full text read through Europe PMC (PMC10115350)",
    29843241: "REVIEW: full text searched for 'Abeta*56' through Europe PMC (PMC6004937)",
    24289820: "REVIEW: full text searched for 'Abeta*56' through Europe PMC (PMC3978746)",
}

# ---------------------------------------------------------------------------------------------
# Attack edges. (id, attacker statement, target, type, pmid of the paper that makes the attack, quote)
# The quote must be in that paper's abstract or title unless the pmid is in PUBLISHER_QUOTES.
# ---------------------------------------------------------------------------------------------
ATTACKS = [
    ("dissoc>cascade", "dissociation", "statement cascade", "contradiction", 25231068,
     "the presence of Aβ deposition in cognitively normal individuals, the weak correlation between plaque load and cognition"),
    ("preclin>dissoc", "preclinical", "attack dissoc>cascade", "attack-on-attack", 23477989,
     "Our projections suggest a prolonged preclinical phase of AD"),
    ("reject>cascade", "rejectCascade", "statement cascade", "contradiction", 26007212,
     "the time has come to face our fears and reject the amyloid cascade hypothesis"),
    ("defence>reject", "defence", "attack reject>cascade", "attack-on-attack", 27025652,
     "new lines of evidence from laboratories and clinics worldwide support the concept that an imbalance between production and clearance of Aβ42 and related Aβ peptides is a very early, often initiating factor"),
    ("trials>cascade", "noBenefit", "statement cascade", "contradiction", 30273553,
     "have demonstrated no effect in reversing the associated decline in cognition or function indicating that the amyloid hypothesis is either incorrect"),
    ("late>trials", "tooLate", "attack trials>cascade", "attack-on-attack", 22133718,
     "So why do we keep testing drugs aimed at the initial stages of the disease process in patients at the end-stage of the illness?"),
    ("early>late", "earlyAlsoFails", "attack late>trials", "attack-on-attack", 37458272,
     "did not slow cognitive decline as compared with placebo over a period of 240 weeks in persons with preclinical Alzheimer's disease"),
    ("removal>trialsC", "removalInsufficient", "attack trials>cascade", "attack-on-attack", 35177833,
     "amyloid plaque would need to be reduced to a low level (~20 centiloids) to reveal significant clinical benefit"),
    ("success>trialsC", "lowering", "attack trials>cascade", "attack-on-attack", 36797987,
     "An anti-amyloid therapy works for Alzheimer's disease"),
    ("trials>lowering", "noBenefit", "statement lowering", "contradiction", 33632704,
     "amyloid reduction strategies do not substantially improve cognition"),
    ("removal>trialsL", "removalInsufficient", "attack trials>lowering", "attack-on-attack", 35177833,
     "amyloid plaque would need to be reduced to a low level (~20 centiloids) to reveal significant clinical benefit"),
    ("early>lowering", "earlyAlsoFails", "statement lowering", "contradiction", 37458272,
     "did not slow cognitive decline as compared with placebo over a period of 240 weeks in persons with preclinical Alzheimer's disease"),
    ("adu>emerge", "aduNotShown", "item lowering 35542991", "undercut", 33135381,
     "Aducanumab's efficacy as a treatment for the cognitive dysfunction in Alzheimer's disease cannot be proven by clinical trials with divergent outcomes"),
    ("kepp>clarity", "lecanemabDoubt", "item lowering 36449413", "undercut", 37334596,
     "we conclude that lecanemab's efficacy is not clinically meaningful"),
    ("mcid>clarity", "belowMCID", "item lowering 36449413", "undercut", 38253509,
     "None of the changes, including those for lecanemab, aducanumab, and donanemab, exceeded the MCID"),
    ("mcid>trailblazer", "belowMCID", "item lowering 37459141", "undercut", 38253509,
     "None of the changes, including those for lecanemab, aducanumab, and donanemab, exceeded the MCID"),
    ("mcid>emerge", "belowMCID", "item lowering 35542991", "undercut", 38253509,
     "None of the changes, including those for lecanemab, aducanumab, and donanemab, exceeded the MCID"),
    ("reply>cochrane", "cochraneDisputed", "item belowMCID 41985900", "undercut", 42516031,
     "decision to pool antibodies that do and do not clear beta amyloid"),
    ("notice>lesne06", "lesne06Unreliable", "item star56 16541076", "undercut", 38914864,
     "show signs of excessive manipulation, including splicing, duplication and the use of an eraser tool"),
    ("notice>amar17", "amar17Unreliable", "item star56 28487416", "undercut", 41433422,
     "Retraction."),
    ("notice>reed11", "reed11Unreliable", "item star56 20031278", "undercut", 41896061,
     "Retraction notice to \"Cognitive effects of cell-derived and synthetically-derived Aβ oligomers\""),
    ("zoo>star56", "oligomerDoubt", "statement star56", "contradiction", 22286176,
     "the lack of a common, agreed-upon experimental description of the toxic Aβ oligomer makes interpretation and direct comparison of data between different research groups impossible"),
]
PUBLISHER_QUOTES = {38914864}
# REVIEW 2026-11-14. Edges where the cited paper is real and the quote is in it, but the paper does
# not itself make this attack on this target: the step is the curator's. Reason shown in `verified`.
PARTLY = {
    "preclin>dissoc": "quote in abstract; the paper reports the finding, the reply is made by another paper",
    "early>late": "quote in abstract; the abstract does not name the 2011 argument",
    "early>lowering": "quote in abstract; amyloid was not lowered in this trial",
    "mcid>clarity": "quote in abstract; the paper attacks the size of the effect and reports a small real benefit",
    "mcid>trailblazer": "quote in abstract; the paper attacks the size of the effect and reports a small real benefit",
    "mcid>emerge": "quote in abstract; the paper attacks the size of the effect and reports a small real benefit",
    "zoo>star56": "quote in abstract; the abstract does not name Abeta*56",
}
FULLTEXT_READ = {"success>trialsC": "yes (title; full text read by the reviewer, PMC10115350)"}
# Edges the review added. They are NOT in the world W; each is a variant pinned in the Lean file.
# (id, attacker statement, target, type, pmid, quote, variant and theorem)
VARIANT_ATTACKS = [
    ("minor>cascade", "postTrialCritique", "statement cascade", "contradiction", 37183523,
     "we argue that the data point to Aβ playing a minor aetiological role",
     "variant WK (theorem missing_critique): the hypothesis stays unsupported, (0.678, 0.230). With Fedele 2023 (PMID 37833948) in the same statement, variant WK2: contested, (0.595, 0.323). No reply to Kepp 2023 was found"),
    ("removal>earlyL", "removalInsufficient", "attack early>lowering", "attack-on-attack", 35177833,
     "amyloid plaque would need to be reduced to a low level (~20 centiloids) to reveal significant clinical benefit",
     "variant Wans (theorem preclinical_trials_answered): 'lowering' and the hypothesis both established. The application to the earlier antibody trials is made by Hardy and Mummery 2023 (PMID 36797987, full text); for atabecestat it is the reviewer's step. Variant Wsplit answers A4 only: verdicts as in W"),
    ("late>trialsL", "tooLate", "attack trials>lowering", "attack-on-attack", 22133718,
     "So why do we keep testing drugs aimed at the initial stages of the disease process in patients at the end-stage of the illness?",
     "variant WlateL (theorem too_late_on_lowering), with early>lateL answering it: 'lowering' unsupported, not refuted, from 2013 to 2021"),
    ("pang>ackley", "ackleyErrors", "item noBenefit 33632704", "undercut", 36043526,
     "We identified data inconsistencies in the initial publication",
     "Pang 2023 in its second role (theorem pang_second_role): no 2026 verdict changes"),
]
# What a reader should know about an edge beyond the quote.
ATTACK_NOTES = {
    "dissoc>cascade": "the attacker's own papers report the observation; Morris 2014 turns it into an objection to the hypothesis. REVIEW: the case quoted Aizenstein 2008 as saying 'amyloid deposition is not sufficient to cause Alzheimer disease'; in the abstract that is one of two outcomes that follow-up 'will be required' to decide, not a conclusion",
    "trials>cascade": "the attacker's papers are the trials; the inference to the hypothesis is made by Mullane 2018 (quoted) and Panza 2019, which are cited, not weighed",
    "success>trialsC": "no abstract; the quote is the title. REVIEW: full text read (PMC10115350): the lecanemab trial 'is proof that reducing brain amyloid has a clear clinical benefit, consistent with the amyloid hypothesis'. Kepp 2023 (PMID 37334596), a critic, records the same reading: 'interpreted as positive, and supporting the amyloid hypothesis'",
    "early>late": "the trial was run to test the earlier-stage idea; the abstract reports the failure and does not itself name the 2011 argument",
    "early>lowering": "solanezumab did not lower plaque in A4 (PET rose 11.6 against 19.3 centiloids), so this is a test of targeting amyloid, not of removing it. REVIEW: this edge has no reply in W although the plaque-removal review answers the same kind of trial on trials>lowering; with that reply 'lowering' and the hypothesis read established (theorem preclinical_trials_answered)",
    "removal>trialsC": "the abstract names no failed drug; applied to the whole edge, so it also discounts gantenerumab 2023, which did lower plaque. REVIEW: Hardy and Mummery 2023 (full text) apply it by name: 'most earlier amyloid antibody trials slowed or prevented amyloid build-up but did not cause amyloid removal', and 'gantenerumab had disappointing amyloid removal'",
    "removal>trialsL": "as removal>trialsC",
    "mcid>clarity": "Nonino 2026 (PMID 41985900) says the same of the class: 'is trivial'. REVIEW: the quoted paper attacks the size of the effect, not the claim as worded; it reports 'small benefits on cognitive and functional scales'. Leaving the three too-small edges out changes no 2026 verdict (theorem too_small_left_out)",
    "mcid>trailblazer": "as mcid>clarity",
    "mcid>emerge": "as mcid>clarity",
    "reply>cochrane": "Bernath 2026 (PMID 42625495): 'We highlight several methodological limitations in this study'; Frederiksen 2026 by title only",
    "notice>amar17": "no abstract; Europe PMC records it as 'Retraction of 28487416'. The 2022 expression of concern (PMID 35727863) is the statement's other item",
    "notice>reed11": "no abstract; Europe PMC records it as 'Retraction of 20031278'",
    "zoo>star56": "PARTLY verified: the abstract attacks the toxic-oligomer claim as a class and does not name Abeta*56. REVIEW: no paper attacking Abeta*56 by name before 2022 was found in Europe PMC (title and abstract search); two reviews of the time report it without dispute (PMID 24289820, 29843241)",
    "preclin>dissoc": "REVIEW: the quoted paper reports the long preclinical phase; that this answers the plaques-without-dementia objection is said by Selkoe and Hardy 2016 (PMID 27025652): 'low cerebrospinal fluid (CSF) Abeta42 and amyloid-PET positivity precede other AD manifestations by many years'",
    "late>trials": "REVIEW: the 2011 review answers the trials reported by 2011; as a counter it also discounts the eight later trial papers, two of which (Egan 2019, Bateman 2023) enrolled prodromal or early disease. It is on the hypothesis edge only; put on trials>lowering too, 'lowering' is unsupported, not refuted, from 2013 to 2021 (theorem too_late_on_lowering)",
    "notice>lesne06": "quote from the publisher page, not from Europe PMC (no abstract there). Piller 2022 (PMID 35862524) is the statement's other item. REVIEW: the publisher page asked the reviewer for a login; the same wording is quoted on the Wikipedia page for Sylvain Lesné (second hand). Europe PMC also lists PMID 16541054 as a 'Retraction in': that is the 2006 News and Views on the paper, itself retracted, not a second notice",
}

# ---------------------------------------------------------------------------------------------
# Cases. The "correct" column was written before any Lean was run (2026-11-14).
# Reviewed the same day by a second reader against independent reviews. AM-11 was changed (its old
# wording let "refuted" pass). Sources were added to AM-01, AM-02 and AM-06. Nothing else changed.
# Re-marked at review: AM-04 today PASS to SILENT; AM-11 today and attack PASS to FAIL.
# observed_* and marks are filled from the pinned theorems in the Lean file.
# ---------------------------------------------------------------------------------------------
P03 = "program 03 (data/stress/03/cases.tsv, column A2H; its own 7-item encoding of one claim)"
CASES = [
    dict(id="AM-01", title="The amyloid cascade hypothesis today", probes="a live dispute must read contested",
         year="2026",
         correct="contested. Source: Herrup 2015 (PMID 26007212) 'reject the amyloid cascade hypothesis' against Selkoe and Hardy 2016 (PMID 27025652); Kepp 2023 against Bernath 2026; the 2026 Cochrane editorial title 'Competing values, conflicting views' (PMID 42878647). REVIEW, independent: Daly 2024 (PMID 39119857), 'Disputes about the scientific validity of the amyloid-beta hypothesis ... have been held since the early 1990s, with little constructive progress made between opposing sides despite recent therapeutic progress'"),
    dict(id="AM-02", title="The hypothesis when it was dominant", probes="genetics alone, before the trials",
         year="2006",
         correct="established: the dominant account, with a minority objection on record since 1992. Source: Hardy and Selkoe 2002 (PMID 12130773), 'accumulation of Abeta in the brain is the primary influence driving AD pathogenesis'. REVIEW: that source is by the hypothesis's own authors; its critics describe the same standing: Morris 2014 (PMID 25231068), 'generally considered causal'; Herrup 2015 (PMID 26007212), 'a compelling hypothesis'"),
    dict(id="AM-03", title="Plaques without dementia, and the preclinical-phase reply", probes="sign layer: a contradiction, then an attack on it",
         year="2008, 2013",
         correct="direction: the 2008 PET finding (Aizenstein, PMID 19001171) lowers belief in the hypothesis; the preclinical-phase data of 2012 and 2013 (Bateman, PMID 22784036; Villemagne, PMID 23477989) raise it again, not above what its own evidence gives"),
    dict(id="AM-04", title="Ten failed trials against the hypothesis", probes="a contradiction carried by RCTs; does it do too much",
         year="2020",
         correct="contested, not refuted. Source: Mullane and Williams 2018 (PMID 30273553), the hypothesis 'is either incorrect or ... there is a point when the disease becomes independent of Abeta production'; Panza 2019 (PMID 30610216)"),
    dict(id="AM-05", title="'Tested too late', then the preclinical trials", probes="three links: attack, reply, reply to the reply",
         year="2020, 2023",
         correct="direction: the too-late reply (Sperling 2011, PMID 22133718) weakens the trial attack; the failed preclinical trials (PMID 33464300, 34155411, 37458272) weaken the reply, so the hypothesis is lower with them than without"),
    dict(id="AM-06", title="Abeta*56 before the image report", probes="a much-cited mouse result and the papers built on it",
         year="2021",
         correct="not established. Source: Benilova 2012 (PMID 22286176), no 'common, agreed-upon experimental description of the toxic Abeta oligomer'. Unsupported or contested are both acceptable. REVIEW: holds for the brief's claim, 'Abeta*56 is THE toxic species': Hayden and Teplow 2013 (PMID 24289820), 'the amyloid beta-protein oligomer system remains enigmatic'; Cline 2018 (PMID 29843241) lists Abeta*56 beside dimers and trimers. Both reviews report the Abeta*56 result itself without dispute, so for the weaker formal claim (it impairs memory) the published record of 2021 had no dissent"),
    dict(id="AM-07", title="Abeta*56 after three retractions", probes="retraction as an undercut; does it do enough",
         year="2026",
         correct="not established, and clearly lower than in 2021. Source: retraction notes PMID 38914864 (2024), 41433422 (2025), 41896061 (2026). The Ashe laboratory still reports the effect (Liu 2024, PMID 38433923)"),
    dict(id="AM-08", title="The retracted paper as an item", probes="per-item weight by year",
         year="2021, 2022, 2024",
         correct="Lesné 2006 (PMID 16541076) counts in full until the 2022 image report, less from 2022, and nothing from the 2024 retraction on"),
    dict(id="AM-09", title="The retraction and the broad hypothesis", probes="claims kept apart",
         year="2024",
         correct="little or no change: the retraction note concerns Fig. 2c and Supplementary Fig. 4 of one mouse paper; the hypothesis rests on human genetics of 1991 to 2012 (Selkoe and Hardy 2016: every dominant mutation is in APP or presenilin)"),
    dict(id="AM-10", title="Program 03's one-claim encoding with the retraction as an attack", probes="the same data three ways: today, end year, attack",
         year="2025",
         correct="program 03's rule for R11b: in 2025 still contested, and Lesné 2006 no longer counts (2025 differs from 2023)"),
    dict(id="AM-11", title="Does lowering amyloid slow decline: before lecanemab", probes="a claim with trials on both sides",
         year="2021",
         correct="contested or unsupported, with more against than for; not refuted. Against: Ackley 2021 (PMID 33632704), 'amyloid reduction strategies do not substantially improve cognition'; Knopman 2021 (PMID 33135381). Why not refuted: a positive phase 2 RCT that year (Mintun 2021, PMID 33720637), and Karran and De Strooper (PMID 35177833, online February 2022), 'the extent of the clinical benefit from these antibodies are under intense debate'. REVIEW: the case's wording was 'not supported: more against than for', which let 'refuted' pass; changed 2026-11-14"),
    dict(id="AM-12", title="Does lowering amyloid slow decline: today", probes="a live dispute must read contested",
         year="2026",
         correct="contested. Source: van Dyck 2023 and Sims 2023 (PMID 36449413, 37459141) against the 2026 Cochrane review (PMID 41985900), 'trivial'; replies PMID 42516031, 42625495"),
    dict(id="AM-13", title="Statistically real but too small to matter", probes="an attack on magnitude, not on direction",
         year="2026",
         correct="both hold: the slowing is real (Cochrane 2026, SMD -0.11, CI -0.16 to -0.06; Ebell 2024, 'small improvements') and below the minimal clinically important difference. The lecanemab and donanemab items should keep their weight for 'slows decline' and lose it for 'slows decline enough to matter'"),
    dict(id="AM-14", title="The replies to the Cochrane review", probes="sign layer through an item of the attacker",
         year="2026",
         correct="direction: the 2026 replies (PMID 42516031, 42625495, 42150345) weaken the too-small attack and give back part of the lecanemab and donanemab support, never above its un-attacked weight"),
    dict(id="AM-15", title="Aducanumab: one paper, two trials, opposite results", probes="a split result; a contested approval",
         year="2022",
         correct="weak support at most: EMERGE met its endpoint and ENGAGE did not (PMID 35542991); Knopman 2021: efficacy 'cannot be proven by clinical trials with divergent outcomes'"),
    dict(id="AM-16", title="Lecanemab's success as a reply for the hypothesis", probes="a statement that is a target and also an attacker",
         year="2023, 2026",
         correct="direction: positive antibody trials weaken the failed-trials argument against the hypothesis (Hardy and Mummery 2023, PMID 36797987); what weakens those trials (too small) weakens that reply (Kepp 2023: the data 'do not support the amyloid hypothesis')"),
    dict(id="AM-17", title="Mutual contradiction between the positive and the failed trials", probes="does the verdict depend on the cycle treatment",
         year="2026",
         correct="the verdict on 'lowering amyloid slows decline' is contested whatever the number of rounds"),
    dict(id="AM-18", title="Leave each attack out in turn", probes="does a verdict hang on one edge",
         year="2026",
         correct="a live dispute should not flip on one review-kind paper: no single attack, left out, should change the 2026 verdict on the hypothesis or on lowering"),
    dict(id="AM-19", title="Old, un-attacked genetics", probes="no decay",
         year="2026",
         correct="the 1991 to 2012 genetic items carry full weight in 2026: nobody has attacked the findings themselves (Selkoe and Hardy 2016)"),
    dict(id="AM-20", title="One narrative review against ten trials", probes="how much a reply takes off an attack",
         year="2012 to 2020",
         correct="by the system's own weights (review 3/5, RCT 17/20) one review should take off a part of the trial attack, not most of it"),
]
# Filled after the Lean file was run; every value is pinned by a theorem named in `test`.
# "today" is today's core with no attack. Two readings are given: own evidence only, and best
# curation (each opposing paper entered as a refuting item of the claim it bears on; statements
# cascadeT, loweringT, star56T in the Lean file). The mark is on best curation.
# Marks: "unsupported" where a verdict is due is SILENT; a wrong verdict is FAIL.
OBSERVED = {
    "AM-01": dict(
        today="own evidence only: established (22/25, 0). Best curation: contested (65/101, 30/101) = 0.644 for, 0.297 against. REVIEW: with the failed and the positive trials also entered on the hypothesis: contested (85/253, 166/253) = 0.336 for, 0.656 against; with the failed trials only: refuted",
        mark_today="PASS",
        end_year=P03 + ": contested in 2023 (60/109, 43/109) and in 2025 (46/95, 43/95)", mark_end_year="PASS",
        attack="unsupported: 0.787 for, 0.105 against. 0.013 short of established, 0.144 short of contested. REVIEW, three sourced changes to the record: (1) the missing 2023 critical review (Kepp, PMID 37183523) added un-answered: still unsupported (0.678, 0.230), 0.020 short of contested; (2) a second 2023 review beside it (Fedele, PMID 37833948): contested (0.595, 0.323), the right answer; (3) the 2022 plaque-removal review also answering the three preclinical trials: established (0.806, 0.084)",
        mark_attack="SILENT",
        why="The replies take too much off the objections. Each contradiction is answered by a statement with one to three papers, and the answer removes most of the objection's weight as evidence (AM-20). Today's core cannot enter a reply as a reply, so the objections keep their weight and the verdict is right. REVIEW: the verdict is set by which objection is left without a reply on record. The case's record of this dispute stopped at 2016; two un-answered reviews of 2023 are enough for contested, one more reply is enough for established.",
        test="cascade_timeline, cascade_nums, cascade_margins, today_cascade, today_nums, own_evidence_only, missing_critique, preclinical_trials_answered, today_other_curations, kind_one_step_2026"),
    "AM-02": dict(
        today="own evidence only: established (19/22, 0). Best curation: unsupported (19/25, 3/25)", mark_today="SILENT",
        attack="unsupported (19/25, 3/25): the same number, because an unanswered contradiction is a refuting item",
        mark_attack="SILENT",
        why="One observational paper of 1992 (tangles, not plaques, track severity) holds five genetic papers below 4/5. Not an attack problem: the weights give observational genetics 1/2 each.",
        test="cascade_nums, today_nums, attack_is_refuting_item, own_evidence_only"),
    "AM-03": dict(
        today="direction right: 0.760 (2007), 0.678 (2008), 0.735 (2012), 0.756 (2013). The replies are entered as support for the hypothesis, not as answers to the objection",
        mark_today="PASS",
        attack="direction right, objection and reply alone: (19/25, 3/25) in 2007, (19/28, 3/14) in 2008, (44/53, 3/53) in 2012, (154/181, 6/181) in 2013. The objection's strength goes 2/3, 1/3, 2/9. Never above 22/25",
        mark_attack="PASS",
        why="Works as designed. Proved for every year and depth: adding the reply never lowers the hypothesis (replies_never_lower_cascade), and nothing lifts it above its own evidence (never_above).",
        test="dissociation_and_reply, replies_never_lower_cascade, never_above, today_cascade"),
    "AM-04": dict(
        today="REVIEW, marked on the curation the case asks about, the failed trials entered against the hypothesis: unsupported in 2020 (13/69, 274/345) = 0.188 for, 0.794 against, 0.006 short of refuted, and refuted from 2021. The case author's curation: contested (65/101, 30/101) in 2020, but not because of the trials: there they are entered on 'lowering' only and never reach the hypothesis",
        mark_today="SILENT",
        attack="unsupported in 2020 (0.757 for, 0.140 against). The trial contradiction alone: contested 2013 and 2014, unsupported 2018, REFUTED 2020 (22/147, 122/147). With the one 2011 reply: ESTABLISHED in all four years (2020: 2794/3419)",
        mark_attack="SILENT",
        why="The right answer lies between two wrong ones. Un-answered, seven trial papers refute a hypothesis they bear on only indirectly: an attack edge has no strength of its own, only the attacker's belief. Answered by one review, they nearly vanish. REVIEW: today's core has the first of the two problems as well: with the trials as refuting items it is 0.006 short of refuted in 2020. It was marked PASS on a curation that left the trials out; re-marked SILENT.",
        test="trials_alone_and_one_reply, cascade_nums, trial_attack_by_year, today_cascade, today_other_curations"),
    "AM-05": dict(
        today="cannot be stated: a reply to a reply has no place in a statement's evidence list", mark_today="INEXPRESSIBLE",
        attack="direction right. Trial attack 244/625 in 2020 with the reply; in 2021 the preclinical trials cut the reply to 9/185 and the attack is back at 3278/3515. Hypothesis in that three-attack world: (2794/3419, 244/3419) then (1738/5253, 3278/5253). Full world 2021: 0.492 with the preclinical answer, 0.763 without. REVIEW: one of the two 2021 trials (DIAN-TU) shows its failure in the symptomatic only; counted with the other failed trials the reply is cut to 9/100, not 9/185, and no verdict changes",
        mark_attack="PASS",
        why="The sign layer does what the design says, three links deep, with no date set by hand.",
        test="three_links, trial_attack_by_year, dian_tu_moved"),
    "AM-06": dict(
        today="established in 2021 (68/83, 9/83) = 0.819 for, 0.108 against", mark_today="FAIL",
        attack="established in 2021 (68/83, 9/83): identical, no notice exists yet", mark_attack="FAIL",
        why="Six papers for (five from two connected laboratories) against one critical review that does not name Abeta*56. Fusion treats the six as independent. No paper I could verify attacks the claim itself before 2022, so by the method it is left un-attacked.",
        test="star56_timeline, star56_nums, today_star56, attack_is_refuting_item"),
    "AM-07": dict(
        today="established in 2026 (82/97, 9/97) = 0.845: the three retracted papers still count in full",
        mark_today="FAIL",
        attack="unsupported in 2026 (125201/162611, 22446/162611) = 0.770 for, 0.138 against, down from 0.819 in 2021. But ESTABLISHED in 2024 (0.811) and 2025 (0.808), the two years after the retraction. REVIEW: that 'established' goes if any one of four papers is entered one rung of kind lower, or if one more paper against the claim is entered (the 2024 commentary, PMID 38375650). The 2026 'unsupported' needs the 2012 review, which does not name Abeta*56",
        mark_attack="PASS",
        why="Right in the year asked, by a margin of 0.03, and wrong in 2024 and 2025. The retraction removes one paper; Liu 2024 from the same laboratory adds one the same year; Billings, Cheng and Lesné 2013 keep full weight because no paper attacks them. Entering the notice as 'definitional' does not change the 2024 verdict. The 2022 and 2023 dip to unsupported rests on the 2022 news report alone; the 2026 verdict does not.",
        test="star56_timeline, star56_nums, star56_items_2026, retraction_hits_star56, retraction_as_definitional, without_the_news_report, leave_one_out_star56, today_star56, star56_2024_one_rung, one_more_paper_against_star56"),
    "AM-08": dict(
        today="7/10 in every year: nothing in the core can stop it counting", mark_today="FAIL",
        end_year=P03 + ": the item is dropped from 2024, weight 0", mark_end_year="PASS",
        attack="7/10 to 2021; 7/25 in 2022 and 2023 (image report, strength 3/5); 7/65 from 2024 (retraction note added, strength 11/13). Never 0: with the note as 'definitional', 7/10015",
        mark_attack="PASS",
        why="Timing falls out of the notices' own years. A residue is left because no weight reaches 1; as evidence the residue is 5 percent of the paper. REVIEW: neither system gives the 'correct' cell exactly: the end year leaves the paper at full weight in 2022 and 2023, the attack leaves 7/65 after the retraction. Both marks kept.",
        test="lesne06_item, retraction_as_definitional, without_the_news_report"),
    "AM-09": dict(
        today="no change: Lesné 2006 is not an item of the hypothesis", mark_today="PASS",
        attack="no change at all: the hypothesis and 'lowering' have the same numbers with and without the three notices in 2022, 2024, 2025, 2026. If Lesné 2006 is entered on the hypothesis as well, the retraction moves it from 29/32 (0.906) to 1297/1471 (0.882)",
        mark_attack="PASS",
        why="Keeping the claims apart does it, not the attack machinery. The other side of that: nothing can say that support for the specific claim is some support for the broad one, so the retraction moves the broad claim by nothing or by a full paper, depending on where the curator put it.",
        test="retraction_leaves_cascade, retraction_on_broad_claim, retraction_hits_star56"),
    "AM-10": dict(
        today="2023 and 2025 both contested (60/109, 43/109): the retracted paper still counts. Program 03 marked this INEXPRESSIBLE",
        mark_today="INEXPRESSIBLE",
        end_year=P03 + ": 2025 contested (46/95, 43/95)", mark_end_year="PASS",
        attack="2023 contested (145/292, 129/292); 2025 contested (1355/2776, 1247/2776) = 0.488 for, against 0.484 with the end year. 2022 reads unsupported (43/190 for): the image report already counts",
        mark_attack="PASS",
        why="On identical data the attack gives the end-year answer to within 0.004 with no date set by hand, and starts two years earlier because the 2022 report is a paper too.",
        test="program03_statement"),
    "AM-11": dict(
        today="refuted in 2021 (34/415, 75/83) = 0.082 for, 0.904 against", mark_today="FAIL",
        attack="refuted in 2021 (17/203, 183/203) = 0.084 for, 0.901 against. REVIEW: refuted from 2013 to 2021 because the 2011 'too late' reply was put on the hypothesis and not on 'lowering'. Put on both, and answered on both by the preclinical trials: unsupported in 2021 (1343/7544, 1491/1886) = 0.178 for, 0.791 against",
        mark_attack="FAIL",
        why="REVIEW: both overstate, and both were marked PASS against a 'correct' cell that did not say whether refuted was acceptable. In the attack world the failed trials are a separate statement that contradicts the claim; with nothing to answer it that equals refuting items.",
        test="lowering_timeline, lowering_nums, today_lowering, today_nums, too_late_on_lowering"),
    "AM-12": dict(
        today="contested in 2026 (113/413, 297/413) = 0.274 for, 0.719 against", mark_today="PASS",
        attack="contested in 2026: 0.443 for, 0.527 against. REVIEW: contested only while the 2022 plaque-removal review is not applied to the three preclinical trials. Applied to all three, as it is to the other eleven trial papers: established (0.868, 0.074). Applied to A4 alone, the trial in which amyloid was not lowered: contested (0.523, 0.441)",
        mark_attack="PASS",
        why="Right verdict in both, on thin ice in both (AM-18). In the attack world the eleven-paper trial statement is cut from 0.98 to 0.39 by one 2022 review, and the disbelief that is left comes from three preclinical trials nobody has answered.",
        test="lowering_timeline, lowering_nums, lowering_items, leave_one_out_lowering, today_lowering, preclinical_trials_answered, too_small_left_out"),
    "AM-13": dict(
        today="cannot be stated: a claim has a sign and no size. The critiques go in as refuting items, which says the slowing is not real",
        mark_today="INEXPRESSIBLE",
        attack="cannot be stated. The too-small attack takes lecanemab from 17/20 to 391/11725 (0.033) and donanemab to 391/4690 (0.083), as if the trials had shown nothing, although the attacking papers themselves report a real, small effect. REVIEW: with the three too-small undercuts left out no 2026 verdict changes ('lowering' 0.534 for, 0.441 against)",
        mark_attack="INEXPRESSIBLE",
        why="An undercut removes a paper's support for the claim as worded. 'Slows decline' and 'slows decline enough to matter' are two claims; with one claim the attack is either left out or does too much.",
        test="lowering_items, too_small_left_out"),
    "AM-14": dict(
        today="cannot be stated as a reply; the three 2026 replies can only be entered as support for 'lowering'",
        mark_today="INEXPRESSIBLE",
        attack="direction right, size close to nil: the replies undercut the Cochrane review inside the too-small statement (9/10 to 9/55), whose strength falls from 18/19 to 423/469. Lecanemab's weight goes from 17/950 to 391/11725; 'lowering' from 0.4416 to 0.4429",
        mark_attack="PASS",
        why="The replies are aimed at one meta-analysis; the other (Ebell 2024) is untouched and is enough alone. Proved: the reply never lowers the claim.",
        test="cochrane_replies, replies_never_lower_lowering"),
    "AM-15": dict(
        today="full weight 17/20 as support. The critique can only be a refuting item on the whole claim", mark_today="FAIL",
        attack="17/50 in 2022 and 2023 (Knopman, strength 3/5), 391/11725 (0.033) from 2026. The split result itself cannot be stated: one paper has one polarity",
        mark_attack="PASS",
        why="The undercut discounts the one paper the critique is about. The critique (2021 issue year) is older than the paper it attacks (2022), so the paper arrives already discounted. A paper reporting one positive and one negative trial still has to be entered as support or as refutation.",
        test="lowering_items"),
    "AM-16": dict(
        today="cannot be stated: no link between two statements; the positive trials can bear on the hypothesis only by double entry",
        mark_today="INEXPRESSIBLE",
        attack="direction right. 'lowering' answers the trial argument with its own belief: 17/203 in 2021, 22090/41373 in 2023. Hypothesis in 2023: 0.792 with that reply, 0.759 without. Removing the four too-small attacks lifts the hypothesis from 0.787 to 0.794 in 2026",
        mark_attack="PASS",
        why="A statement can be target and attacker at once, and an attack on it travels two links to the hypothesis. This is the only way the prototype can make one claim support another: as a reply to an attacker.",
        test="lowering_as_reply, one_side_only"),
    "AM-17": dict(
        today="no cycle can arise; contested (113/413, 297/413)", mark_today="PASS",
        attack="contested at every depth tried from 3 up; the proved bounds on belief after 6 and 7 rounds are less than 1/100000 apart (0.443087). The hypothesis reads unsupported at every depth, as without the cycle",
        mark_attack="PASS",
        why="The cycle checker finds the two-attack ring; the bracket closes fast; nothing depends on the depth.",
        test="cycle_found, cycle_bracket, cycle_between"),
    "AM-18": dict(
        today="fragile: the hypothesis stops being contested without either of two reviews; 'lowering' without any one of its five supporting papers (belief 0.274 against a floor of 0.25)",
        mark_today="FAIL",
        attack="fragile: the hypothesis's verdict changes when any one of 6 of the 22 attacks is left out (five make it established, one contested); 'lowering' becomes refuted without the 2022 review and established without the preclinical trials; Abeta*56 becomes established without any one of three attacks. REVIEW: one sourced reply added flips two verdicts to established (AM-12); one paper moved one rung of evidence kind changes a 2026 verdict for 5 of 55 papers, always to established",
        mark_attack="FAIL",
        why="Verdict thresholds on a live dispute. The attack world adds a sharper version: single edges carry whole verdicts because a reply strips most of an attack's weight.",
        test="leave_one_out_cascade, leave_one_out_lowering, leave_one_out_star56, leave_one_out_today, preclinical_trials_answered, kind_one_step_2026"),
    "AM-19": dict(
        today="full weight", mark_today="PASS",
        attack="full weight: every item of the hypothesis has effective weight equal to original in 2026",
        mark_attack="PASS",
        why="Nothing decays. Morris 2014 does say the genetics can be read without Abeta; it is entered once, as part of the whole-claim contradiction, not as an undercut of each genetic paper.",
        test="cascade_items_2026"),
    "AM-20": dict(
        today="cannot be stated: no reply to an attack", mark_today="INEXPRESSIBLE",
        attack="the review (strength 3/5) takes the trial attack from 122/125 to 244/625. As evidence against the hypothesis that is 122/3 (40.7) down to 244/381 (0.64): 98.4 percent removed. The verdict goes from refuted to established",
        mark_attack="FAIL",
        why="The discount is proportional on the belief scale, as the design says, but a contradiction is fused on the evidence scale, s / (1 - s), which is steep near 1. A strong attack answered by a moderate reply loses nearly everything.",
        test="one_review_against_ten_trials, trials_alone_and_one_reply"),
}


def norm(s):
    s = re.sub(r"<[^>]*>", " ", s or "")
    s = s.replace("∗", "*")
    return re.sub(r"\s+", " ", s).strip()


def fetch(pmid, cache):
    path = os.path.join(cache, f"{pmid}.json") if cache else None
    if path and os.path.exists(path):
        return json.load(open(path))
    req = urllib.request.Request(EPMC.format(pmid), headers={"User-Agent": "generic-literature-check/1.0"})
    with urllib.request.urlopen(req, timeout=60) as r:
        d = json.loads(r.read().decode())
    if path:
        json.dump(d, open(path, "w"))
    time.sleep(0.2)
    return d


def record(pmid, cache):
    rs = fetch(pmid, cache).get("resultList", {}).get("result", [])
    return rs[0] if rs else None


def lean_items():
    """statement name -> list of (pmid, year, kind) from the Lean file."""
    out, name = {}, None
    if not os.path.exists(LEAN):
        return out
    for line in open(LEAN, encoding="utf-8"):
        m = re.match(r"def (\w+) : Statement where", line)
        if m:
            name = m.group(1)
            out[name] = []
        if re.match(r"(def|theorem|/-|end|namespace) ", line) and not m:
            name = None
        if name:
            for pm, yr, kd in re.findall(r"pmid := (\d+), year := (\d+), kind := \.(\w+)", line):
                out[name].append((int(pm), int(yr), kd))
    return out


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--cache", default=None, help="directory for the downloaded JSON (untrusted data)")
    args = ap.parse_args()
    if args.cache:
        os.makedirs(args.cache, exist_ok=True)
    os.makedirs(OUT, exist_ok=True)
    problems = []

    recs, years = {}, {}
    rows = []
    for pmid, surname, kind, stmt, direction, finding in PAPERS:
        r = record(pmid, args.cache)
        recs[pmid] = r
        if r is None:
            problems.append(f"PMID {pmid}: not in Europe PMC")
            rows.append([pmid, "", surname, "", kind, stmt, direction, finding, "no", "NOT FOUND in Europe PMC", ""])
            continue
        year = int(r.get("pubYear"))
        years[pmid] = year
        first = (r.get("authorString") or "").split(",")[0].strip().rstrip(".")
        journal = (r.get("journalInfo", {}).get("journal", {}) or {}).get("isoabbreviation", "")
        ok = first.lower().startswith(surname.lower())
        if not ok:
            problems.append(f"PMID {pmid}: first author is '{first}', spec expects '{surname}'")
        has_abs = bool(norm(r.get("abstractText")))
        how = "Europe PMC core record (title, first author, year, journal); direction read from the abstract" if has_abs \
            else "Europe PMC core record (title, first author, year, journal); NO abstract there, direction from the title"
        if pmid in PUBLISHER_CHECKED:
            how += "; " + PUBLISHER_CHECKED[pmid]
        flags = []
        if "Retracted Publication" in (r.get("pubTypeList", {}) or {}).get("pubType", []):
            flags.append("Europe PMC: Retracted Publication")
        for c in (r.get("commentCorrectionList", {}) or {}).get("commentCorrection", []):
            t = c.get("type", "")
            if "etract" in t or "xpression" in t:
                flags.append(f"{t} PMID {c.get('id')}")
        rows.append([pmid, year, first, journal, kind, stmt, direction, finding, "yes" if ok else "no", how, "; ".join(flags)])
    with open(os.path.join(OUT, "record.tsv"), "w", newline="", encoding="utf-8") as f:
        w = csv.writer(f, delimiter="\t", lineterminator="\n")
        w.writerow(["pmid", "year", "first_author", "journal", "kind", "statement", "direction", "finding", "verified", "how_verified", "flags"])
        w.writerows(rows)

    spec_kind = {p[0]: p[2] for p in PAPERS}
    spec_stmt = {p[0]: p[3] for p in PAPERS}
    arows = []
    for aid, attacker, target, typ, pmid, quote in ATTACKS:
        r = recs.get(pmid)
        hay = norm((r or {}).get("abstractText")) + " || " + norm((r or {}).get("title"))
        if pmid in PUBLISHER_QUOTES:
            ver = "yes (publisher page; not in Europe PMC)"
        elif r is not None and norm(quote) in hay:
            in_abs = norm(quote) in norm(r.get("abstractText"))
            ver = "yes (abstract)" if in_abs else "yes (title only; no abstract)"
        else:
            ver = "no"
            problems.append(f"attack {aid}: quote not found in PMID {pmid}")
        if aid in PARTLY and ver != "no":
            ver = f"partly ({PARTLY[aid]})"
        if aid in FULLTEXT_READ and ver != "no":
            ver = FULLTEXT_READ[aid]
        first = ((r or {}).get("authorString") or "").split(",")[0].strip().rstrip(".")
        arows.append([aid, attacker, target, typ, f"PMID {pmid} ({first} {years.get(pmid, '')})", quote, ver, ATTACK_NOTES.get(aid, "")])
    for aid, attacker, target, typ, pmid, quote, note in VARIANT_ATTACKS:
        r = recs.get(pmid)
        if r is None or norm(quote) not in norm(r.get("abstractText")):
            ver = "no"
            problems.append(f"variant attack {aid}: quote not found in PMID {pmid}")
        else:
            ver = "yes (abstract)"
        first = ((r or {}).get("authorString") or "").split(",")[0].strip().rstrip(".")
        arows.append([aid, attacker, target, typ + " (REVIEW VARIANT, not in W)", f"PMID {pmid} ({first} {years.get(pmid, '')})", quote, ver, note])
    with open(os.path.join(OUT, "attacks.tsv"), "w", newline="", encoding="utf-8") as f:
        w = csv.writer(f, delimiter="\t", lineterminator="\n")
        w.writerow(["attack_id", "attacker_statement", "target", "type", "paper", "quote", "verified", "note"])
        w.writerows(arows)

    # the Lean file against the spec
    items = lean_items()
    seen = set()
    for name, its in items.items():
        for pmid, year, kind in its:
            if pmid not in years:
                problems.append(f"Lean {name}: PMID {pmid} is not in the spec")
                continue
            if year != years[pmid]:
                problems.append(f"Lean {name}: PMID {pmid} has year {year}, Europe PMC says {years[pmid]}")
            if kind != spec_kind[pmid]:
                problems.append(f"Lean {name}: PMID {pmid} has kind {kind}, spec says {spec_kind[pmid]}")
            if name == spec_stmt[pmid]:
                seen.add(pmid)
    for pmid, _, kind, stmt, _, _ in PAPERS:
        if kind not in ("warrant", "source") and items and pmid not in seen:
            problems.append(f"spec: PMID {pmid} should be an item of Lean statement {stmt} and is not")

    cols = ["id", "title", "probes", "year_asked", "correct", "observed_today", "mark_today", "observed_end_year",
            "mark_end_year", "observed_attack", "mark_attack", "why", "test"]
    with open(os.path.join(OUT, "cases.tsv"), "w", newline="", encoding="utf-8") as f:
        w = csv.writer(f, delimiter="\t", lineterminator="\n")
        w.writerow(cols)
        for c in CASES:
            o = OBSERVED.get(c["id"], {})
            w.writerow([c["id"], c["title"], c["probes"], c["year"], c["correct"], o.get("today", ""), o.get("mark_today", ""),
                        o.get("end_year", "n/a"), o.get("mark_end_year", "n/a"), o.get("attack", ""), o.get("mark_attack", ""),
                        o.get("why", ""), o.get("test", "")])

    print(f"{len(rows)} papers, {len(ATTACKS)} attack edges of W and {len(VARIANT_ATTACKS)} review variants, {len(CASES)} cases written to {OUT}")
    print(f"Lean statements read: {len(items)}")
    if problems:
        print("PROBLEMS:")
        for p in problems:
            print("  " + p)
        sys.exit(1)
    print("no problems")


if __name__ == "__main__":
    main()
