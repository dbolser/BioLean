"""Program 11 case study chemiosmosis09: write and check the data files.

    uv run scripts/stress/attack_chemiosmosis09.py            # check every PMID on Europe PMC, write the TSVs
    uv run scripts/stress/attack_chemiosmosis09.py --offline  # write the TSVs without the network check

Writes data/stress/11/chemiosmosis09/{record,attacks,cases}.tsv.

record.tsv is every paper the Lean file BioLean/Stress/Attack/Chemiosmosis09.lean uses: the items of
program 09 on the three statements (read from data/stress/09/record.tsv), the papers of the
attacking statements, the papers found and not encoded, and the sources of the "correct" column.
Each PMID is looked up on Europe PMC and its year and first author compared with what is typed
here. The direction of a finding is not checked by this script: `how_verified` says where it was read.

The numbers in cases.tsv are typed from the Lean file, where each is pinned by a theorem named in
the `test` column. Nothing about the repository or its owner is sent: the only request is the
Europe PMC search for one PMID.

Reviewed 2026-11-14 by an independent re-check. Every PMID was looked up again; reference lists were
read on Europe PMC; the abstracts of Massey 1971 and Baeuerlein 1972 were found on CORE
(api.core.ac.uk, search by DOI), so the Baeuerlein attack moved from the ALL world to STRICT and the
STRICT numbers changed (no verdict did). REVIEW marks what the re-check added or changed.
"""

import csv
import json
import sys
import time
import urllib.request
from pathlib import Path

ROOT = Path(__file__).resolve().parents[2]
OUT = ROOT / "data" / "stress" / "11" / "chemiosmosis09"
P09 = ROOT / "data" / "stress" / "09" / "record.tsv"
EPMC = "https://www.ebi.ac.uk/europepmc/webservices/rest/search?query=EXT_ID:{}%20AND%20SRC:MED&format=json&resultType=core"
CHECKED = "2026-11-14"

STATEMENT = {"C": "chemiosmotic", "S": "chemical intermediate", "W": "localised"}
# Papers of program 09 that this case study enters on an attacker instead (each paper once).
MOVED = {"5871845", "5332854", "2996506"}


def epmc(pmid: str) -> dict | None:
    req = urllib.request.Request(EPMC.format(pmid), headers={"User-Agent": "literature-check/1.0"})
    with urllib.request.urlopen(req, timeout=60) as r:
        res = json.load(r).get("resultList", {}).get("result", [])
    time.sleep(0.15)
    return res[0] if res else None


def kind09(row: dict) -> str:
    """The evidence kind program 09's baseline encoding (Enc.single) gives an item."""
    if row["kind"] == "review":
        return "hypothesis (advocate's review, weight 0)" if row["advocacy"] == "y" else "review (3/5)"
    return {"experiment": "inVitro (1/2)", "hypothesis": "hypothesis (0)"}[row["kind"]]


# New papers: (pmid, year, first author, journal, kind, statement, direction, finding, verified, how)
TITLE = "direction read in the title; Europe PMC has no abstract"
ABSTRACT = "direction read in the Europe PMC abstract"
MACHINE = ("direction from a Semantic Scholar machine summary of an abstract the publisher withholds; "
           "abstract not read; the title does not give the direction")
CORE = "abstract read on CORE (api.core.ac.uk, search by DOI) on 2026-11-14; Europe PMC has no abstract"
NEW = [
    # attackers
    ("5871845", 1964, "Mitchell RA", "Biochem Biophys Res Commun 16:545", "inVitro (1/2)",
     "attacker PH: phosphohistidine belongs to succinate thiokinase", "supports",
     "Title: 'The association of readily-soluble bound phosphohistidine from mitochondria with succinate thiokinase'. "
     "In program 09 a refuting item of the chemical intermediate (s09); here entered once, on the attacker.",
     "yes", TITLE + "; REVIEW: its Europe PMC reference list holds Boyer 1962 (PMID 14014715) and 'Peter 1963, J Biol "
     "Chem', the two reports attacked; two independent reviews say the protein was later shown to be succinyl-CoA "
     "synthetase (PMIDs 34624072, 28129587)"),
    ("5332854", 1964, "Kreil G", "Biochem Biophys Res Commun 16:551", "inVitro (1/2)",
     "attacker PH: phosphohistidine belongs to succinate thiokinase", "supports",
     "Title: 'Detection of bound phosphohistidine in E. coli succinate thiokinase'. In program 09 a refuting item "
     "of the chemical intermediate (s10); here entered once, on the attacker.",
     "yes", TITLE + "; REVIEW: E. coli enzyme; its reference list holds neither report attacked; it supports the "
     "attacker's statement, not the aim; left out, no verdict moves (theorem ph_one_paper)"),
    ("5543955", 1971, "Massey V", "Biochem Biophys Res Commun 42:730", "inVitro (1/2)",
     "attacker GS: GSSG catalysis is a sulfane impurity", "supports",
     "Abstract: 'The stimulatory effect of GSSG on the reduction of cytochrome c by GSH has been shown to be due "
     "to So-containing impurities; GSSG itself has no stimulatory effect.' Painter and Hunter 1970 (abstract) needs "
     "'oxidized glutathione as a catalyst'. Nothing in it about phosphorylation.",
     "yes", "REVIEW: " + CORE + " (CORE holds the University of Michigan Deep Blue record, hdl 2027.42/33706); first "
     "read from the title; Europe PMC lists it as citing Froede and Hunter 1970 (PMID 4985439) and the Painter and "
     "Hunter 1970 series (PMIDs 4319825, 5474790, 4097521, 5474791), not the Science report itself; confirmed "
     "later by Pruetz 1992 (PMID 1349623, abstract)"),
    ("323052", 1977, "Partis MD", "FEBS Lett 75:47", "inVitro (1/2)",
     "attacker LA: lipoic acid is not involved", "refutes",
     "Title: 'Studies of energy-linked reactions: a lipoic acid requirement for oxidative phosphorylation in "
     "Escherichia coli'. Evidence against the attacker: it supports Griffiths 1976.",
     "yes", TITLE),
    ("350226", 1978, "Singh AP", "Biochem Biophys Res Commun 81:161", "inVitro (1/2)",
     "attacker LA: lipoic acid is not involved", "supports",
     "Title: 'Lack of involvement of lipoic acid in membrane-associated energy transduction in Escherichia coli'. "
     "E. coli, where Griffiths 1976 is bovine heart: it bears on the 'role for lipoic acid', not on that preparation.",
     "yes", TITLE + "; Europe PMC lists it as citing Griffiths 1976 (PMID 138419) and Partis 1977 (PMID 323052) "
     "(REVIEW: both seen in its reference list)"),
    ("341888", 1977, "Haddock BA", "Biochem Biophys Res Commun 79:1150", "inVitro (1/2)",
     "attacker LA3 (world ALL only): lipoic acid is not involved", "supports",
     "Machine summary: lipoic acid 'is not required for either respiration or ATP-driven proton translocation' "
     "in an auxotrophic mutant of E. coli.",
     "no", MACHINE + "; REVIEW: no abstract on Europe PMC, OpenAlex, Crossref or CORE; its reference list holds Partis "
     "1977 and not Griffiths 1976"),
    ("34529", 1979, "Singh AP", "FEBS Lett 98:21", "inVitro (1/2)",
     "attacker LA3 (world ALL only): lipoic acid is not involved", "supports",
     "Machine summary: a lipoic acid auxotroph of E. coli carries out energy-dependent functions, oxidative "
     "phosphorylation among them, 'in the absence of lipoic acid'.",
     "no", MACHINE.replace("the title does not give the direction", "the title implies it")
     + "; REVIEW: no abstract on Europe PMC, OpenAlex, Crossref or CORE; it cites Griffiths 1976"),
    ("5029859", 1972, "Bäuerlein E", "Biochem Biophys Res Commun 47:1088", "inVitro (1/2)",
     "attacker AK: Hunter's ATP is adenylate kinase", "supports",
     "Abstract: 'The formation of ATP in aqueous solution during oxidation of GSH by cytochrome c in presence of "
     "GSSG, ADP, Pi and Mg++ is due to a adenylate kinase like reaction rather than to an oxidatively linked "
     "phosphorylation. This has been concluded from experiments using 14C-ADP in Painter and Hunter's system'. "
     "Title: 'A reinvestigation of Hunter's model system for oxidative phosphorylation'.",
     "yes", "REVIEW: " + CORE + "; the first author had it from a machine summary and marked it unverified. It is "
     "about the ATP-forming step (companion paper II, PMID 5474790, in its reference list); the Science report in "
     "the record describes ADP formed from AMP, so the aim at that report is a reading of 'Hunter's model system'"),
    ("4333687", 1972, "Adolfsen R", "Arch Biochem Biophys 148:185", "inVitro (1/2)",
     "attacker EX (world ALL only): Pinchot's reaction is an ADP-Pi exchange", "supports",
     "Machine summary: the Alcaligenes faecalis reaction 'previously believed to be a stoichiometric ATP-forming "
     "process catalyzed by a high-energy intermediate of oxidative phosphorylation has been shown to be a "
     "catalytic ADP-Pi exchange reaction'.",
     "no", MACHINE + "; REVIEW: no abstract on Europe PMC, OpenAlex, Crossref or CORE; its reference list names "
     "'Pinchot 1960' and Pinchot and Salmon 1966 (PMID 4291036), not the 1962 paper"),
    ("2996506", 1985, "Van der Bend RL", "Biochem J 230:543", "inVitro (1/2)",
     "attacker VB: localized signatures without localized coupling", "supports",
     "Abstract: in vesicles with bacteriorhodopsin and ATP synthase 'the only experiment that gives results which "
     "differ from those previously published for intact systems concerns the effect of uncouplers on the rate of "
     "ATP synthesis at different levels of inhibition of the ATP synthase'. In program 09 a refuting item of "
     "localised coupling (w13); here entered once, on the attacker.",
     "yes", ABSTRACT + "; REVIEW: its reference list holds both Hitchens and Kell papers of the record (PMIDs "
     "6293600, 6870853) and a third (PMID 7150247)"),
    ("2249978", 1990, "Petronilli V", "J Bioenerg Biomembr 22:663", "inVitro (1/2)",
     "attacker MG (world ALL only, borderline): giant mitochondria are labile", "supports",
     "Abstract: cuprizone giant mitochondria 'from fully affected livers were remarkably labile and difficult to "
     "isolate in a coupled state'; this 'bears on the validity of literature reports'.",
     "no", ABSTRACT + "; but the abstract names no report: that it bears on Maloff 1978 (which it cites, per "
     "Europe PMC) is my reading. REVIEW: 'bears on the validity of literature reports' is said of the finding that "
     "the properties do not depend on size, which can be read for those reports as well as against; direction "
     "not settled"),
    ("0", 1978, "Ernster L", "Nobel Prize in Chemistry 1978, presentation speech (nobelprize.org)", "textbook (4/5)",
     "attacker NB (world BLANKET only): no evidence for any intermediate", "supports",
     "'Despite intensive efforts in many laboratories, however, no experimental evidence could be obtained for "
     "these hypotheses'. Not a paper. It names no report; aimed at all seven as a reading.",
     "yes", "sentence read on https://www.nobelprize.org/prizes/chemistry/1978/ceremony-speech/ on " + CHECKED
     + "; that it bears on each report is my reading (as in program 09)"),
    # found, not encoded
    ("728121", 1978, "Sharma M", "Biochem Biophys Res Commun 84:144", "not encoded", "none", "n/a",
     "Title: 'Evidence against phosphorylation of ADP by oleoyl phosphate catalyzed by submitochondrial "
     "particles'. It attacks the oleoyl phosphate step reported in 1977 (PMIDs 199463, 144917), which is not in "
     "the record, not the 1976 report.",
     "yes", TITLE + "; left out because its target is not an item of the record"),
    ("33067", 1979, "de Chadarevjan S", "FEBS Lett 97:293", "not encoded", "none", "unknown",
     "Title: 'Oxidative phosphorylation and proton translocation in a lipoate-deficient mutant of Escherichia "
     "coli'. Direction not found: the machine summary repeats the proposal it tests.",
     "no", "PMID only; direction not found"),
    ("4284666", 1965, "Pandit-Hovenkamp HG", "Biochim Biophys Acta 99:552", "not encoded", "none", "unknown",
     "Title: 'The Pi-incorporating factor of Alcaligenes faecalis'. Cited by Adolfsen and Moudrianakis 1972. "
     "A candidate attack on Pinchot's intermediate; direction not found.",
     "no", "PMID only; direction not found"),
    ("14210966", 1964, "Bieber LL", "Nature 202:1316", "not encoded", "none", "unknown",
     "Title: 'Rate and extent of labelling of bound phosphohistidine as related to its role in mitochondria'. "
     "A third 1964 paper from Boyer's laboratory; direction not found.",
     "no", "PMID only; direction not found"),
    ("1349623", 1992, "Prütz WA", "Int J Radiat Biol 61:593", "not encoded", "none", "n/a",
     "REVIEW. Abstract: higher sulphides and persulphides 'are known to stimulate Fe(III)-cytochrome-c reduction "
     "by glutathione in a chain reaction (Massey et al. 1971)'. A later, independent confirmation of the attacker "
     "GS. Left out: it is after the years asked about and changes nothing before 1992.",
     "yes", ABSTRACT),
    ("4261111", 1972, "Harold FM", "Bacteriol Rev 36:172", "not encoded", "none", "unknown",
     "REVIEW. A 1972 review of energy coupling that discusses the chemical hypothesis and Griffiths (Europe PMC "
     "full-text search hits). A candidate independent source for the fate of the reports. A scan: could not be read.",
     "no", "PMID only; text not read"),
    # sources of the correct column
    ("34624072", 2021, "Kalagiri R", "Biochem J 478:3575", "source for 'correct'", "none", "n/a",
     "REVIEW. Full text: 'pHis was discovered in 1962 in mitochondrial protein fractions of bovine liver by Boyer "
     "et al. Subsequent studies showed that the protein harboring pHis was succinyl Co-A synthetase (SCS), a key "
     "enzyme in the TCA cycle'.", "yes", "sentence read in the PMC full text (PMC9762275, NCBI E-utilities)"),
    ("28129587", 2017, "Fuhs SR", "Curr Opin Cell Biol 45:8", "source for 'correct'", "none", "n/a",
     "REVIEW. Full text: histidine phosphorylation 'was first reported in 1962 when Boyer detected pHis in an "
     "enzyme intermediate of oxidative phosphorylation ... The enzyme was subsequently revealed to be succinyl-CoA "
     "synthetase'.", "yes", "sentence read in the PMC full text (PMC5482761, NCBI E-utilities)"),
    ("11536297", 2001, "Harold FM", "Bioessays 23:848", "source for 'correct'", "none", "n/a",
     "Abstract: the hypothesis 'sparked an intense controversy that lasted for 15 years. Today, Mitchell's "
     "conception ... is generally accepted'.", "yes", ABSTRACT),
    ("11859886", 2001, "Prebble JN", "J Hist Biol 34:433", "source for 'correct'", "none", "n/a",
     "Abstract: the 1961 formulation 'lacked any experimental support for its three central postulates'.",
     "yes", ABSTRACT),
    ("12068893", 2002, "Allchin D", "J Hist Biol 35:149", "source for 'correct'", "none", "n/a",
     "Abstract: Boyer's 'earlier work ... included major errors, both experimental and theoretical'. The abstract "
     "does not name the phosphohistidine.", "yes", ABSTRACT),
    ("31622585", 2019, "Manoj KM", "Arch Biochem Biophys 676:108128", "source for 'correct'", "none", "n/a",
     "Abstract: 'Since mid-1970s, the proton-centric proposal of chemiosmosis became the acclaimed explanation "
     "for aerobic respiration'. Also item m01 of program 09 (not used here).", "yes", ABSTRACT),
]

# Attack edges: (id, attacker statement, target, type, paper, quote, verified, world)
ATTACKS = [
    ("ph>boyer62", "PH: phosphohistidine belongs to succinate thiokinase",
     "chemical intermediate, item PMID 14014715 (Boyer 1962, 'Identification of phosphohistidine in digests from a "
     "probable intermediate of oxidative phosphorylation')", "undercut (misidentification)",
     "PMID 5871845 (Mitchell RA 1964); PMID 5332854 (Kreil 1964)",
     "Titles: 'The association of readily-soluble bound phosphohistidine from mitochondria with succinate "
     "thiokinase'; 'Detection of bound phosphohistidine in E. coli succinate thiokinase'. No abstract exists.",
     "yes (titles; REVIEW: the reference list of Mitchell RA 1964 holds this report; two independent reviews agree)",
     "STRICT, ALL, BLANKET"),
    ("ph>peter63", "PH: phosphohistidine belongs to succinate thiokinase",
     "chemical intermediate, item PMID 13942705 (Peter 1963, 'Bound phosphohistidine as an intermediate ...')",
     "undercut (misidentification)", "PMID 5871845 (Mitchell RA 1964); PMID 5332854 (Kreil 1964)",
     "As ph>boyer62: the bound phosphohistidine from mitochondria is associated with succinate thiokinase.",
     "yes (titles; REVIEW: the reference list of Mitchell RA 1964 holds 'Peter 1963, J Biol Chem')",
     "STRICT, ALL, BLANKET"),
    ("gs>painter70", "GS: GSSG catalysis is a sulfane impurity",
     "chemical intermediate, item PMID 5507209 (Painter 1970)", "undercut (artefact)",
     "PMID 5543955 (Massey 1971)",
     "Abstract: 'The stimulatory effect of GSSG on the reduction of cytochrome c by GSH has been shown to be due "
     "to So-containing impurities; GSSG itself has no stimulatory effect.' Target abstract: a reaction 'which "
     "requires oxidized glutathione as a catalyst'. It undercuts the catalyst, not the phosphorylation.",
     "yes (REVIEW: abstract, read on CORE; it cites the companion papers, not the Science report)",
     "STRICT, ALL, BLANKET"),
    ("la>griffiths76", "LA: lipoic acid is not involved (one paper for, one against)",
     "chemical intermediate, item PMID 138419 (Griffiths 1976, '... a role for lipoic acid and unsaturated fatty "
     "acids')", "undercut (non-replication)",
     "PMID 350226 (Singh 1978) for; PMID 323052 (Partis 1977) against. In ALL also PMID 341888 (Haddock 1977) "
     "and PMID 34529 (Singh 1979), direction unverified",
     "Title: 'Lack of involvement of lipoic acid in membrane-associated energy transduction in Escherichia coli'. "
     "Different organism from the target (bovine heart).",
     "yes (title) for Singh 1978 and Partis 1977; no (machine summary) for the two added in ALL",
     "STRICT (LA); ALL, BLANKET (LA3)"),
    ("vb>hitchens82", "VB: localized signatures without localized coupling",
     "localised, item PMID 6293600 (Hitchens 1982, dual-inhibitor titrations)", "undercut (inadequate method)",
     "PMID 2996506 (Van der Bend 1985)",
     "Abstract: 'We have carried out similar experiments with a system in which we may assume that specific "
     "interactions between the proton pumps are absent ... The only experiment that gives results which differ "
     "... concerns the effect of uncouplers ... at different levels of inhibition of the ATP synthase' (the "
     "Hitchens 1983 design, which is therefore not attacked).",
     "yes (abstract) for the direction. REVIEW: the choice of target is curation. The 1982 abstract also reports "
     "an uncoupler titrated against an ATP synthase inhibitor (the test not reproduced), and the 1983 abstract "
     "also reports a test with electron flow restricted (a kind that was)", "STRICT, ALL, BLANKET"),
    ("vb>hitchens83", "VB: localized signatures without localized coupling",
     "localised, item PMID 6870853 (Hitchens 1983)", "undercut (inadequate method), a variant",
     "PMID 2996506 (Van der Bend 1985)",
     "REVIEW. The same abstract, aimed at the second paper too. Localised coupling in 1985 is then unsupported "
     "(4/19, 9/19), not contested (8/23, 9/23).",
     "yes (abstract) for the direction; the aim is a reading", "pins only (wVB2, theorem vdb_both_papers)"),
    ("ak>painter70", "AK: Hunter's ATP is adenylate kinase",
     "chemical intermediate, item PMID 5507209 (Painter 1970)", "undercut (artefact)",
     "PMID 5029859 (Bäuerlein 1972)",
     "Abstract: the ATP 'is due to a adenylate kinase like reaction rather than to an oxidatively linked "
     "phosphorylation. This has been concluded from experiments using 14C-ADP in Painter and Hunter's system'.",
     "yes (REVIEW: abstract, read on CORE; was 'no (machine summary only)'). The aim is partly a reading: the "
     "paper is about the ATP-forming step, the Science report describes ADP formed from AMP",
     "STRICT, ALL, BLANKET (moved into STRICT at review)"),
    ("ex>pinchot60", "EX: Pinchot's reaction is an ADP-Pi exchange",
     "chemical intermediate, item PMID 16590695 (Pinchot 1960)", "undercut (misidentification)",
     "PMID 4333687 (Adolfsen 1972)",
     "Machine summary, not the abstract: the reaction 'previously believed to be a stoichiometric ATP-forming "
     "process catalyzed by a high-energy intermediate ... has been shown to be a catalytic ADP-Pi exchange'.",
     "no (machine summary only)", "ALL, BLANKET"),
    ("ex>pinchot62", "EX: Pinchot's reaction is an ADP-Pi exchange",
     "chemical intermediate, item PMID 13943645 (Pinchot 1962)", "undercut (misidentification)",
     "PMID 4333687 (Adolfsen 1972)", "As ex>pinchot60.",
     "no (machine summary only; REVIEW: its reference list names Pinchot 1960, not this paper: the aim is an "
     "inference)", "ALL, BLANKET"),
    ("mg>maloff78", "MG: giant mitochondria are labile",
     "chemiosmotic, refuting item PMID 670292 (Maloff 1978)", "undercut (inadequate method), borderline",
     "PMID 2249978 (Petronilli 1990)",
     "Abstract: giant mitochondria 'from fully affected livers were remarkably labile and difficult to isolate in "
     "a coupled state', which 'bears on the validity of literature reports'. It names no report.",
     "no (abstract read; the target is my reading)", "ALL, BLANKET"),
] + [
    (f"nobel>{pmid}", "NB: no evidence for any intermediate (Nobel 1978)",
     f"chemical intermediate, item PMID {pmid} ({name})", "undercut (blanket non-confirmation)",
     "PMID 0: Ernster L, presentation speech, Nobel Prize in Chemistry 1978",
     "'Despite intensive efforts in many laboratories, however, no experimental evidence could be obtained for "
     "these hypotheses'. It names no report.",
     "no (sentence verified on nobelprize.org; not a paper; that it bears on this report is a reading)", "BLANKET")
    for pmid, name in [(16590695, "Pinchot 1960"), (13943645, "Pinchot 1962"), (13901866, "Griffiths 1962"),
                       (14014715, "Boyer 1962"), (13942705, "Peter 1963"), (5507209, "Painter 1970"),
                       (138419, "Griffiths 1976")]
] + [
    ("C>S", "chemiosmotic", "chemical intermediate, the whole statement", "contradiction",
     "none: program 09's rivalry written as one attack, so that an all-years theorem applies",
     "The two are rival mechanisms for one effect (program 09's Rivalry).",
     "n/a (restates the rivalry; gives the same numbers: theorem one_attack_is_the_rivalry and a #guard)", "pins only"),
    ("S>C", "chemical intermediate", "chemiosmotic, the whole statement", "contradiction",
     "none: program 09's rivalry written as one attack", "As C>S.",
     "n/a (restates the rivalry; theorem one_attack_is_the_rivalry and a #guard)", "pins only"),
    ("nobel>S", "NB: no evidence for any intermediate (Nobel 1978)", "chemical intermediate, the whole statement",
     "contradiction, a variant", "PMID 0: Ernster L, presentation speech, Nobel Prize in Chemistry 1978",
     "REVIEW. The Nobel sentence read as evidence against the hypothesis, not as seven undercuts. 'No evidence "
     "could be obtained' is not evidence against, so the reading is too strong; it still does not refute Slater "
     "(1978: 0.371/0.561 contested).",
     "no (a reading)", "pins only (wNobelContra)"),
    ("chemiosmotic>chemical intermediate, chemical intermediate>chemiosmotic", "the two rivals",
     "each other, the whole statement", "contradiction, mutual (a cycle)", "none: Attack.rivals of the rivalry",
     "The rivalry read as two contradictions at once.", "n/a (a reading of the rivalry)", "CYCLE (wCycle)"),
]

LEAN = "BioLean/Stress/Attack/Chemiosmosis09.lean"
ERNSTER = "Ernster 1978, Nobel presentation speech (nobelprize.org, read 2026-11-14)"
# Cases: id, title, probes, year, correct, observed_today, mark_today, observed_end_year, mark_end_year,
#        observed_attack, mark_attack, why, test
CASES = [
    ("C9-01", "No attacks: the prototype is program 09", "Regression of the evaluator and the rivalry on top of it",
     "1961 to 1978, 2020",
     "Equal to program 09's single-entry year table (docs/programs/09-chemiosmosis-real-record.md, 5.2).",
     "Program 09: 1965 C 0.486/0.351 contested, S 0.520/0.400 contested; 1978 C 0.719/0.239 unsupported, "
     "S 0.535/0.401 contested.", "PASS", "n/a", "n/a",
     "Equal in every year 1961 to 1978 and in 2020, as exact fractions.", "PASS",
     "With no attacks World.rivalOpinionsAt is the core Rivalry.", "today_is_program09, timeline_today"),
    ("C9-02", "Chemiosmosis contested in 1965", "Program 09 CH-01 with attacks", "1965",
     "Contested. Harold 2001 (PMID 11536297, abstract): the hypothesis 'sparked an intense controversy that "
     "lasted for 15 years'. Prebble 2001 (PMID 11859886, abstract): in 1961 it 'lacked any experimental support'.",
     "C 0.486/0.351 contested; S 0.520/0.400 contested.", "PASS",
     "C 0.545/0.272 contested; S 0.428/0.476 contested (program 09, checked dates).", "PASS",
     "C 0.337/0.550 contested; S 0.550/0.337 contested. The same in STRICT, ALL and BLANKET.", "PASS",
     "Right verdict, but belief in chemiosmosis falls from 0.486 to 0.337: the two 1964 papers no longer count "
     "against Slater, so Slater pushes harder.", "key_numbers, timeline_strict"),
    ("C9-03", "Chemiosmosis established by 1978", "Program 09 CH-02 and CH-04, asked at 1978", "1978",
     "Established. " + ERNSTER + ": the basic postulates are 'today generally regarded as experimentally proven'. "
     "Harold 2001: 'generally accepted'. Manoj 2019 (PMID 31622585, abstract): 'Since mid-1970s'.",
     "C 0.719/0.239 unsupported (program 09 marks this FAIL; it is no conclusion, so SILENT here). Never "
     "established in any year.", "SILENT",
     "C 0.795/0.159 unsupported; established only from 2020 (program 09).", "SILENT",
     "STRICT C 0.647/0.315 contested. ALL 0.685/0.275 contested. BLANKET 0.749/0.208 unsupported. Never "
     "established in any year: proved for STRICT, checked by the interpreter for ALL and BLANKET.", "FAIL",
     "The attacks make it worse than today: Slater loses his only disbelief and keeps most of his support, and "
     "the rivalry turns that into disbelief in chemiosmosis.", "key_numbers, key_numbers_1978, C_never_established (STRICT; ALL and BLANKET by #guard)"),
    ("C9-04", "Slater refuted by 1978", "Program 09 CH-03: the headline", "1978",
     "Rejected. " + ERNSTER + ": 'no experimental evidence could be obtained for these hypotheses', and the rival's "
     "postulates are 'generally regarded as experimentally proven'. REVIEW: the sentence says no support, not "
     "disproof; 'refuted' (disbelief 0.8) is due only through the exclusion by an accepted rival. Belief well "
     "under 1/2 is the least that is due; 'contested' with belief over 1/2 is wrong either way.",
     "S 0.535/0.401 contested; never refuted in any year (program 09, proved).", "FAIL",
     "S 0.169/0.718 unsupported; never refuted in single entry (program 09).", "SILENT",
     "STRICT S 0.507/0.400 contested. ALL 0.429/0.464 contested. BLANKET 0.257/0.604 contested. Never refuted in "
     "any year: proved for STRICT and BLANKET, checked by the interpreter for ALL. REVIEW: also not refuted with "
     "program 09's dual entry and the strict attacks (1978: 0.309/0.634 contested), nor with the Nobel sentence "
     "read as a contradiction (0.371/0.561 contested).", "FAIL",
     "Undercuts remove support and add no disbelief. Disbelief comes only from chemiosmosis, capped by its own "
     "belief (35/43). Two supports are never attacked: Griffiths and Chaplain 1962 (no paper found) and the "
     "1962 review.", "S_never_refuted (STRICT and BLANKET; ALL by #guard), one_attack_is_the_rivalry, key_numbers, key_numbers_1978, dual_entry_1978, #guard on wNobelContra"),
    ("C9-05", "The reassigned phosphohistidine reports stop supporting Slater", "Program 09 CH-10, a misidentification",
     "1964",
     "From 1964 Boyer 1962 and Peter 1963 no longer support an intermediate of oxidative phosphorylation: titles "
     "of PMIDs 5871845 and 5332854 (succinate thiokinase). Allchin 2002 (PMID 12068893, abstract): Boyer's "
     "earlier work 'included major errors'. REVIEW, two independent reviews: Kalagiri and Hunter 2021 (PMID "
     "34624072, full text): 'Subsequent studies showed that the protein harboring pHis was succinyl Co-A "
     "synthetase'; Fuhs and Hunter 2017 (PMID 28129587, full text): 'subsequently revealed to be succinyl-CoA "
     "synthetase'.",
     "Both count 1/2 in every year.", "FAIL",
     "Both removed from 1964 (program 09, a typed date).", "PASS",
     "Both count 1/2 in 1963 and 1/6 from 1964: the attacker has two 1/2 papers, strength 2/3. Before 1964 "
     "Slater's opinion is exactly the un-attacked one (proved for every year).", "PASS",
     "Weakened in proportion and from the right year, with no date typed in. Not removed: a third of each report "
     "is left, though the reviews say flatly that the protein was the other enzyme. REVIEW: with the E. coli paper "
     "left off the attacker half of each report is left, and no verdict moves.",
     "attack_timing, S_items_strict_1978, S_before_1964, strengths_by_year, ph_one_paper"),
    ("C9-06", "The 1964 papers refute one candidate, not the hypothesis", "Program 09 CH-11 (inexpressible there)",
     "1974",
     "They reassign one reported intermediate; they are not evidence against a chemical intermediate as such "
     "(their titles; program 09 CH-11).",
     "Cannot be said: they are refuting items of the whole hypothesis (S own 5/7, disbelief 4/21).", "INEXPRESSIBLE",
     "Sayable as a second typed retirement (program 09 phosphoBoth): 1974 C 0.604/0.348 contested, S 0.507/0.400 "
     "contested.", "PASS",
     "Said directly: the papers sit on the attacker. Slater's own evidence carries no disbelief in any year "
     "(proved). 1974 C 0.617/0.334 contested, S 0.486/0.417 contested, close to the typed retirement.", "PASS",
     "This is what an undercut is for. Its price is case C9-07.",
     "S_no_disbelief, key_numbers, #guard on phosphoBoth"),
    ("C9-07", "Slater on his own evidence in 1974", "An attack that does too little, or too much", "1974",
     "Not established: no intermediate had been isolated. " + ERNSTER + ": 'no experimental evidence could be "
     "obtained'.",
     "S own 5/7 (0.714), disbelief 4/21: unsupported.", "PASS",
     "S own 11/17 (0.647), disbelief 4/17: unsupported (program 09, phosphohistidine pair retired).", "PASS",
     "STRICT S own 353/423 (0.834), no disbelief: ESTABLISHED, and in every year 1962 to 1978. ALL 779/989 "
     "(0.787): unsupported.", "FAIL",
     "As refuting items the 1964 papers gave two pseudo-counts against Slater; as an attack they give none, and "
     "the attacks take 2.5 of his 7.5 pseudo-counts of support. Read alone, the attacked statement looks better "
     "than before.", "S_own_1974, S_own_established, end_year_numbers"),
    ("C9-08", "Painter and Hunter 1970 undermined in 1971", "Program 09 CH-12, an artefact", "1972",
     "Undermined from 1971: the catalysis is an impurity (Massey 1971, PMID 5543955, abstract: 'GSSG itself has "
     "no stimulatory effect'). From 1972 the ATP is traced to an adenylate-kinase-like reaction (Bäuerlein 1972, "
     "PMID 5029859, abstract). REVIEW: both abstracts read on CORE; the second was UNVERIFIED before.",
     "Counts 1/2 in every year.", "FAIL",
     "Counts 1/2 until 1978, the blanket date (program 09).", "FAIL",
     "STRICT and ALL: 1/2 in 1970, 1/4 from 1971, 1/8 from 1972 (two attackers multiply).", "PASS",
     "The weakening starts in the year of each attacking paper. Both attackers cite the companion papers, not "
     "the Science report in the record: that they bear on it is curation.",
     "attack_timing, S_items_strict_1978, S_items_all_1978"),
    ("C9-09", "Griffiths 1976 and lipoic acid: a disputed attacker", "Program 09 CH-12, non-replication", "1978",
     "In dispute in 1977 to 1978: Partis 1977 (PMID 323052, title) reports a lipoic acid requirement, Singh and "
     "Bragg 1978 (PMID 350226, title) 'lack of involvement'. The report should lose some weight, not all.",
     "Counts 1/2 in every year.", "FAIL",
     "Removed in 1978 by the blanket date (program 09). REVIEW: was marked PASS; by this row's own 'correct' "
     "(some weight, not all) removal is wrong.", "FAIL",
     "STRICT: attacker strength 0 in 1977 and 1/3 in 1978 (one paper each way); the report goes from 1/2 to 1/3. "
     "ALL: 1/4 in 1978, 1/5 from 1979.", "PASS",
     "A weak attack weakens a little. The attacking paper is on E. coli and the target on bovine heart: the aim "
     "is curation.", "strengths_by_year, S_items_strict_1978"),
    ("C9-10", "Pinchot 1960 and 1962", "Program 09 CH-12: an attack found but not verified", "1978",
     "Never confirmed (" + ERNSTER + ", blanket). A 1972 paper is reported to show the reaction is a catalytic "
     "ADP-Pi exchange (Adolfsen 1972, PMID 4333687; direction UNVERIFIED, from a machine summary).",
     "Each counts 1/2 in every year.", "FAIL",
     "Each removed in 1978 by the blanket date (program 09).", "PASS",
     "STRICT: un-attacked, 1/2 each. ALL: 1/4 each from 1972.", "FAIL",
     "The only attacking paper found has no readable abstract, so on verified sources the reports stand.",
     "S_items_strict_1978, S_items_all_1978"),
    ("C9-11", "Griffiths and Chaplain 1962: nobody attacks it", "Program 09 CH-12: history says it fell, no paper says so",
     "1978",
     "Never accepted (" + ERNSTER + ", blanket). No attacking paper found: none of the 9 citing papers on Europe "
     "PMC is a refutation by its title, and program 09 found none.",
     "Counts 1/2 in every year.", "FAIL",
     "Removed in 1978 by the blanket date (program 09).", "PASS",
     "Un-attacked in STRICT and ALL: 1/2 in every year, by design. BLANKET: 1/10.", "FAIL",
     "The design keeps an idea nobody attacks. Here that is a report nobody bothered to refute in print.",
     "S_items_strict_1978, S_items_all_1978, S_items_blanket_1978"),
    ("C9-12", "The rivalry undoes chemiosmosis's own verdict", "Program 09 CH-09", "1977",
     "Established: its own evidence says so (35/41), and so does the record (" + ERNSTER + ").",
     "Own 35/41 (0.853) established; under the rivalry 0.750/0.207 unsupported.", "SILENT",
     "Under the rivalry 0.772/0.183 unsupported (program 09, checked dates).", "SILENT",
     "Own 35/41 established; under the rivalry STRICT 0.659/0.303 contested, ALL 0.708/0.251 contested.", "FAIL",
     "As C9-03. In ALL the disbelief is 0.0013 over the 1/4 threshold.", "key_numbers_1977, knife_edge_1977"),
    ("C9-13", "One late dissent: Maloff 1978", "Program 09 CH-34", "1978 and 1990",
     "Chemiosmosis stayed accepted after 1978 (" + ERNSTER + "; Harold 2001).",
     "Own belief 35/41 to 35/43, still established alone; under the rivalry 0.750 to 0.719, unsupported in both "
     "years.", "SILENT",
     "1978 C 0.795/0.159 unsupported; Maloff is never retired (program 09).", "SILENT",
     "STRICT 1978: C 0.647/0.315 contested, and no paper attacks Maloff. ALL: a borderline 1990 paper halves "
     "Maloff, and chemiosmosis's own belief rises above its own evidence, 35/43 to 21/25 (reported by "
     "World.notes; never above 35/37, proved). Under the rivalry in 1990: 0.705/0.253 contested.", "FAIL",
     "The 1990 abstract does not name Maloff: the aim is my reading. With or without it chemiosmosis is "
     "contested, not accepted. REVIEW: the abstract can be read for Maloff as well as against; its direction is "
     "not settled.",
     "key_numbers, C_above_own_1990, C_never_above_support, #guard on 1990"),
    ("C9-14", "Van der Bend 1985 as an undercutter", "Program 09 CH-41 (inexpressible there)", "1985",
     "It weakens the tests it reproduced and not the one it did not; it does not show localised coupling false "
     "(Van der Bend 1985, PMID 2996506, abstract: 'the only experiment that gives results which differ ... "
     "concerns the effect of uncouplers ... at different levels of inhibition of the ATP synthase').",
     "Only as a refutation of localised coupling: 4/11 with disbelief 5/11; every item at full weight.",
     "INEXPRESSIBLE", "n/a", "n/a",
     "Hitchens and Kell 1982 (dual-inhibitor titration) 1/2 to 1/4; Hitchens and Kell 1983 (uncoupler with an "
     "ATP synthase inhibitor) stays 1/2. Localised coupling 8/23 with disbelief 9/23; no disbelief is added.",
     "PASS",
     "Expressible as one undercut of one item. Belief is a little lower than today (0.347 against 0.363) and "
     "disbelief lower too (0.391 against 0.454). REVIEW: the split between the two papers is cleaner than their "
     "abstracts; each holds a test the liposomes reproduced and one they did not. Aimed at both papers, localised "
     "coupling in 1985 is unsupported (4/19, 9/19), not contested: the verdict turns on the aim.",
     "vdb_items, vdb_W_1985, vdb_never_above, vdb_both_papers"),
    ("C9-15", "The rivalry read as two contradictions", "Cycle treatment", "1974, 1977, 1978",
     "The verdict should not depend on how the exclusion is written. History: chemiosmosis established by 1977 "
     "to 1978.",
     "Cannot be asked: the core rivalry is one step.", "INEXPRESSIBLE", "n/a", "n/a",
     "One step: C contested in 1974, 1977 and 1978. As a cycle (both ends of the bracket): unsupported in 1974 "
     "and 1978, ESTABLISHED in 1977. 1978 belief between 0.7678 and 0.7681 for every depth from 8. Slater "
     "contested either way.", "FAIL",
     "Iterated, the rivals wear each other down and the stronger one gains. A verdict that turns on the reading "
     "is not a result.", "cycle_found, cycle_bracket_1978, cycle_between, cycle_changes_verdict"),
    ("C9-16", "One paper as refuting item and as attacker", "Double counting", "1978",
     "Each paper once (program 03's rule; the Rivalry docstring). Entering it twice should be reported.",
     "The analogous double entry across rivals is not flagged (program 09 CH-18, SILENT).", "SILENT", "n/a", "n/a",
     "World.problems = [] and World.notes = []. 1978: C 0.749/0.207 unsupported, S 0.429/0.493 contested, with "
     "the 1964 papers counted twice against Slater.", "SILENT",
     "Nothing compares an attacker's PMIDs with the items of its target's statement. REVIEW: a ten-line check in "
     "the case file (dupPmids) does; it is empty for the four worlds and names the two papers here.",
     "double_count_unreported, no_paper_twice"),
    ("C9-17", "Leave one attack out", "Fragility", "1961 to 1978",
     "No verdict should hang on one borderline paper.",
     "1974: leaving out any one of 15 items makes C contested (program 09, 5.3).", "FAIL", "n/a", "n/a",
     "No single attack changes either rival's verdict in any year 1961 to 1978, in STRICT, ALL or BLANKET.", "PASS",
     "Robust to each attack, because none of them moves a verdict in the first place. ALL 1977 is 0.0013 from a "
     "threshold. REVIEW, one step of evidence kind on any one item: STRICT, 2 of 70 changes move a verdict, both "
     "in 1966 and both on a memory item (Slater contested, not unsupported); ALL, 32 changes tip chemiosmosis "
     "from contested to unsupported in 1977. None refutes Slater or establishes chemiosmosis.",
     "no_attack_decides (1978), #guard (every year, three worlds), knife_edge_1977, #guard on sweep"),
    ("C9-18", "What it takes to pass the exit at 1978", "Program 09 CH-28", "1965 and 1978",
     "1965 contested; 1978 chemiosmosis established and Slater refuted (as C9-02 to C9-04).",
     "Fails: no encoding passes without retiring reports (program 09).", "FAIL",
     "Record as it is: 1978 C unsupported, S unsupported. Passes only with the six memory items dropped, at "
     "zero margin (program 09).", "SILENT",
     "Record as it is: fails in STRICT, ALL and BLANKET. With the six memory items dropped: STRICT never "
     "refutes Slater; ALL refutes him in 1975 and 1977 only; BLANKET passes (1965 C 0.312/0.531 contested; 1978 C "
     "0.863 established, S 0.846 refuted).", "FAIL",
     "The pass needs three things that are not verified sources: unverified attack directions, the Nobel "
     "sentence read as an attack, and dropping the items whose direction is from memory. REVIEW: a second route, "
     "no better sourced: BLANKET with program 09's dual entry (seven papers counted twice) refutes Slater from "
     "1990; in 1978 his disbelief is 0.798.",
     "without_memory_items, exit_1978_blanket_no_memory, #guard yearsWith, dual_entry_1978"),
    ("C9-19", "A review keeps counting when its reports fall", "Derived evidence", "1978",
     "A 1962 survey rests on the reports of its day; with those undercut it should not carry the hypothesis "
     "alone. (Its direction is from memory in program 09: UNVERIFIED.)",
     "Cannot be said: items are independent.", "INEXPRESSIBLE", "n/a", "n/a",
     "Cannot be said: no paper attacks the review, and an undercut of a report does not reach it. BLANKET 1978: "
     "the seven reports are at 1/40 to 1/10, Slater's own belief is still 0.650; without the review 0.266, and "
     "chemiosmosis is established (0.8004) with Slater unsupported (0.063/0.762).", "INEXPRESSIBLE",
     "There is no 'this item rests on those items'. One review at 3/5 outweighs seven undercut reports.",
     "review_carries_S, S_items_blanket_1978"),
]


def check(pmid: str, year: int, author: str) -> str:
    if pmid == "0":
        return "not a PMID"
    rec = epmc(pmid)
    if rec is None:
        return "NOT FOUND on Europe PMC"
    problems = []
    if str(rec.get("pubYear")) != str(year):
        problems.append(f"year {rec.get('pubYear')} on Europe PMC")
    surname = author.split()[0].lower().replace("ä", "a")
    got = (rec.get("authorString") or "").lower().replace("ä", "a")
    if not got.startswith(surname):
        problems.append(f"first author '{(rec.get('authorString') or '')[:30]}' on Europe PMC")
    return "; ".join(problems) if problems else "ok"


def main() -> None:
    offline = "--offline" in sys.argv
    OUT.mkdir(parents=True, exist_ok=True)
    rows = []
    with P09.open() as f:
        for r in csv.DictReader(f, delimiter="\t"):
            if r["rival"] not in STATEMENT or r["pmid"] in MOVED:
                continue
            memory = r["basis"] == "memory"
            rows.append((r["pmid"], int(r["year"]), r["first_author"], r["journal"], kind09(r), STATEMENT[r["rival"]],
                         r["direction"], r["showed"], "no" if memory else "yes",
                         f"program 09 item {r['key']}; direction from {r['basis']} (program 09)"
                         + ("; UNVERIFIED there and here" if memory else "")))
    rows += NEW
    bad = 0
    with (OUT / "record.tsv").open("w", newline="") as f:
        w = csv.writer(f, delimiter="\t", lineterminator="\n")
        w.writerow(["pmid", "year", "first_author", "journal", "kind", "statement", "direction", "finding",
                    "verified", "how_verified", "pmid_check"])
        for row in rows:
            pmid, year, author = row[0], row[1], row[2]
            status = "not run (--offline)" if offline else check(pmid, year, author)
            if status not in ("ok", "not a PMID", "not run (--offline)"):
                bad += 1
                print(f"CHECK {pmid} {author} {year}: {status}", file=sys.stderr)
            stamp = status if status != "ok" else f"PMID, year and first author match Europe PMC ({CHECKED})"
            w.writerow(list(row) + [stamp])
    with (OUT / "attacks.tsv").open("w", newline="") as f:
        w = csv.writer(f, delimiter="\t", lineterminator="\n")
        w.writerow(["attack_id", "attacker_statement", "target", "type", "paper", "quote", "verified", "world"])
        w.writerows(ATTACKS)
    with (OUT / "cases.tsv").open("w", newline="") as f:
        w = csv.writer(f, delimiter="\t", lineterminator="\n")
        w.writerow(["id", "title", "probes", "year_asked", "correct", "observed_today", "mark_today",
                    "observed_end_year", "mark_end_year", "observed_attack", "mark_attack", "why", "test"])
        for c in CASES:
            w.writerow(list(c[:12]) + [f"{LEAN}: {c[12]}"])
    for col, name in ((6, "today"), (8, "end year"), (10, "attack")):
        tally: dict[str, int] = {}
        for c in CASES:
            tally[c[col]] = tally.get(c[col], 0) + 1
        print(name, dict(sorted(tally.items())))
    print(f"{len(rows)} papers, {len(ATTACKS)} attack rows, {len(CASES)} cases; {bad} PMID check(s) failed")
    if bad:
        sys.exit(1)


if __name__ == "__main__":
    main()
