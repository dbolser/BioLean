# /// script
# requires-python = ">=3.10"
# dependencies = []
# ///
"""Program 11, case study "sirtuins": resveratrol, sirtuin activation and lifespan, as attacks.

The spec below is the single source for data/stress/11/sirtuins/{record,attacks,cases}.tsv. The Lean
file BioLean/Stress/Attack/Sirtuins.lean is written by hand; this script checks it against the spec.

What it does
  1. Fetches every PMID from the Europe PMC REST API (core record) and takes YEAR, FIRST AUTHOR and
     JOURNAL from there, never from the spec. The first author's surname must match the spec.
  2. Checks every quote marked "abstract" as a substring of the fetched abstract or title, and every
     quote marked "full text" as a substring of the full text (tags and reference marks stripped,
     whitespace collapsed). Full text comes from Europe PMC where the paper is open access, and from
     the NCBI PMC author manuscript (E-utilities efetch) where it is not. A quote that is not found
     stops the run.
  3. Checks that every paper in the Lean file (`def name : Paper := <pmid, year, ...>`) carries the
     Europe PMC year, that every PMID entered in Lean is in the record table and the reverse, and
     that every theorem named in the case table exists in the Lean file.
  4. Writes the three tables and prints the tallies.

Run:  uv run scripts/stress/attack_sirtuins.py [--cache DIR]
The requests carry a generic User-Agent and nothing else. Downloads are untrusted data: with --cache
they go to DIR and are only ever parsed as JSON or searched as text.

REVIEWED 2026-11-14 by a second agent, which re-read every record and changed the case. What changed:
  * four papers added to the world: Rizki 2011 (answers Burnett on the low-copy worm line), Mouchiroud
    2013 (a third paper behind the worm reply), Bauer 2009 (a fly paper Burnett does not test) and
    Hoffmann 2013 (a third answering fly paper);
  * Pacholec 2010's resveratrol finding entered among the resveratrol attackers (it was left out);
  * one attack added: Zhao 2019 on the low-copy line of Viswanathan 2005 (the same finding as its
    attack on the 2001 paper);
  * an independent review (Dang 2014) and a second (Pallauf 2016) added as sources for "correct";
    S08's "correct" reworded; S14 (today) and S15 (attack) re-marked FAIL;
  * the sensitivity pins (one attack out, one evidence kind one step) and five variant worlds.

The "verified" column of record.tsv:
  yes          record found this run, and the direction was read from the abstract (2026-11-14)
  yes (full)   as above, and the direction needed the open full text
  second hand  record found this run; the finding entered is not in the abstract and the paper
               could not be read. Where the direction comes from is in "how_verified"
"""
import argparse
import csv
import html
import json
import pathlib
import re
import sys
import time
import urllib.parse
import urllib.request

ROOT = pathlib.Path(__file__).resolve().parents[2]
OUT = ROOT / "data" / "stress" / "11" / "sirtuins"
LEAN = ROOT / "BioLean" / "Stress" / "Attack" / "Sirtuins.lean"
EPMC = "https://www.ebi.ac.uk/europepmc/webservices/rest"
NCBI = "https://eutils.ncbi.nlm.nih.gov/entrez/eutils/efetch.fcgi"
UA = {"User-Agent": "python-urllib"}

# --------------------------------------------------------------------------------------------------
# Papers: pmid -> (first author surname expected, open full text id or None)
# --------------------------------------------------------------------------------------------------
PAPERS = {
    12939617: ("Howitz", None), 15254550: ("Wood", None), 16256736: ("Viswanathan", None),
    15684413: ("Kaeberlein", None), 15749705: ("Borra", None), 17875315: ("Bass", None),
    18046409: ("Milne", None), 19843076: ("Beher", None), 20061378: ("Pacholec", None),
    20702418: ("Dai", "PMC2963390"), 23471411: ("Hubbard", "ncbi:PMC3799917"), 23524286: ("Lakshminarasimhan", None),
    17086191: ("Baur", None), 18599363: ("Pearson", "ncbi:PMC2538685"), 20974732: ("Miller", None),
    22451473: ("Strong", None), 11242085: ("Tissenbaum", None), 15520384: ("Rogina", None),
    21938067: ("Burnett", "PMC3188402"), 21938026: ("Viswanathan", None), 24077178: ("Schmeisser", "ncbi:PMC4076143"),
    31704915: ("Zhao", "PMC6841690"), 23246004: ("Banerjee", None), 24036492: ("Whitaker", "PMC3808700"),
    # added at review
    21909281: ("Rizki", "PMC3164695"), 23870130: ("Mouchiroud", "ncbi:PMC3753670"),
    19851477: ("Bauer", "PMC2765060"), 23765091: ("Hoffmann", "PMC3651523"),
    # sources for the "correct" column, and papers considered and not entered
    37035412: ("Brenner", "PMC10081735"), 24115767: ("Guarente", "PMC3850092"), 22718956: ("Hector", None),
    27552971: ("Bonkowski", None), 26109052: ("Cao", None), 22304913: ("Park", None),
    27074822: ("Slade", None), 12524341: ("Newman", None),
    20975665: ("Herranz", None), 24011076: ("Satoh", None), 10521401: ("Kaeberlein", None),
    25027380: ("Dang", "ncbi:PMC4101544"), 27781945: ("Pallauf", None), 22653216: ("Baur", "ncbi:PMC4684642"),
    16777605: ("Berdichevsky", None), 22083438: ("Wang", None),
    # variant only (worm_fuller, fly_fuller)
    17460219: ("Gruber", None), 20925017: ("Zarse", None), 21364612: ("Morselli", None), 23600385: ("Chen", None),
    27190265: ("Lee", None), 30575269: ("Yoon", None), 29324667: ("Staats", None), 29935183: ("Abolaji", None),
}

# PMIDs that the Lean file holds only for a "what if" pin: hector12 for yeast_with_meta, the rest for
# worm_fuller and fly_fuller.
LEAN_ONLY_VARIANT = {22718956, 17460219, 20925017, 21364612, 23600385, 27190265, 30575269, 29324667, 29935183}

# --------------------------------------------------------------------------------------------------
# record.tsv: one row per (paper, statement). kind, statement id, direction, finding, verified, how
# --------------------------------------------------------------------------------------------------
A = "abstract read on Europe PMC"
RECORD = [
    (12939617, "inVitro", "actH", "supports", "Resveratrol lowers the Km of human SIRT1 for the acetylated substrate and for NAD+ (fluorescent peptide assay)", "yes", A),
    (12939617, "mechanistic", "lifeY", "supports", "In yeast, resveratrol extends lifespan by 70 percent", "yes", A + ". Second finding of the same paper, about a different claim"),
    (18046409, "inVitro", "actSRT", "supports", "Compounds 1,000 times more potent than resveratrol bind the SIRT1 enzyme-peptide complex and lower the Km for acetylated substrates", "yes", A + ". The abstract does not name SRT1720; Dai 2010 full text does: 'SRT1460, SRT1720, and SRT2183, originally described by Milne et al.'"),
    (15684413, "inVitro", "fluorRes", "supports", "Resveratrol speeds deacetylation of peptides carrying Fluor de Lys and has no effect on peptides lacking the fluorophore", "yes", A),
    (15684413, "mechanistic", "lifeY", "refutes", "In three yeast strain backgrounds resveratrol has no detectable effect on Sir2 activity in vivo or on life span", "yes", A + ". Second finding of the same paper, about a different claim"),
    (15749705, "inVitro", "fluorRes", "supports", "Activation of SIRT1 by resveratrol was completely dependent on a covalently attached fluorophore", "yes", A),
    (19843076, "inVitro", "fluorRes", "supports", "Resveratrol does not activate SIRT1 on a p53-derived peptide or on acetylated PGC-1alpha; the Fluor de Lys peptide is an artificial substrate", "yes", A),
    (20061378, "inVitro", "fluorSRT", "supports", "SRT1720, SRT2183 and SRT1460 do not activate SIRT1 on native peptide or full-length protein substrates; they bind the fluorophore-bearing peptide", "yes", A),
    (20061378, "inVitro", "fluorRes", "supports", "Resveratrol too does not activate SIRT1 on native peptide or full-length protein substrates (p53, acetyl-CoA synthetase 1)", "yes", A + ". ADDED AT REVIEW: the same paper's finding about a second compound, left out by the first version. Pinned without it as without_pacholec"),
    (20702418, "inVitro", "nativeSRT", "supports", "Some sirtuin-activating compounds speed SIRT1 on unlabelled peptides made only of natural amino acids; at odds with Pacholec 2010", "yes (full)", A + "; open full text read at review. Resveratrol was not tested on unlabelled peptides, so it answers the SRT1720 attack only. Table 2: SRT1720 itself speeds one natural peptide 1.3-fold and another not at all; the dose-dependent cases are SRT1460 and a newer compound"),
    (23471411, "inVitro", "allo", "supports", "Hydrophobic motifs in natural SIRT1 substrates allow activation; Glu230 is needed by every activator scaffold; cells with activation-defective SIRT1 do not respond", "yes (full)", A + "; PMC author manuscript read at review. The abstract does not name resveratrol; the text does: activation by resveratrol 'was attenuated' in the E230K mutant 'whether an AMC-tagged substrate ... or a natural amino acid substrate was used'"),
    (23524286, "inVitro", "seqSel", "supports", "On 6,802 natural acetylation sites resveratrol stimulated a small set, inhibited another set and hardly affected most", "yes", A + ". Mixed: it shows activation on natural sequences, and that most are unaffected"),
    (15254550, "mechanistic", "lifeW", "supports", "Resveratrol extends the lifespan of C. elegans", "yes", A),
    (15254550, "mechanistic", "lifeF", "supports", "Resveratrol extends the lifespan of D. melanogaster", "yes", A + ". Second organism of the same paper"),
    (16256736, "mechanistic", "lifeW", "supports", "Resveratrol extends C. elegans life span in a manner fully dependent on sir-2.1", "yes", A),
    (16256736, "mechanistic", "sirW", "supports", "A low-copy sir-2.1 transgenic line (NL3909, pkIs1642) is long-lived", "second hand", "not in the abstract, and the paper could not be read. Burnett 2011 full text: the low-copy strain 'is also long-lived[2]'; Zhao 2019 full text cites it the same way (reference 20). Both reference lists were checked at review: reference 2 and reference 20 are this paper"),
    (17875315, "mechanistic", "lifeF", "refutes", "No significant effect of resveratrol on Drosophila lifespan in seven independent trials", "yes", A),
    (17875315, "mechanistic", "lifeW", "refutes", "In C. elegans the results were variable: slight increases in some trials and not others, in wild type and in sir-2.1 mutants", "yes", A + ". MIXED direction, entered as against following Brenner 2022 ('could not be independently replicated'); pinned without it as worm_without_bass"),
    (17086191, "mechanistic", "lifeMhf", "supports", "Resveratrol significantly increases survival of middle-aged mice on a high-calorie diet", "yes", A),
    (18599363, "mechanistic", "lifeM", "refutes", "Mice fed a standard diet did not live longer when given resveratrol from 12 months of age", "yes (full)", A + "; PMC author manuscript read at review. The same paper completes the survival curves of Baur 2006's high-calorie mice (remaining lifespan up about 25 percent). That is the same cohort, so it is not a second item for the high-calorie claim"),
    (20974732, "mechanistic", "lifeM", "refutes", "Resveratrol at 300 and 1200 ppm had no significant effect on survival of genetically heterogeneous mice (three sites)", "yes", A + ". Year 2011 is Europe PMC's; first online 2010-10-25"),
    (22451473, "mechanistic", "lifeM", "refutes", "Lifelong resveratrol from 4 months had no statistically significant effect on life span of male or female mice (three sites)", "yes", A + ". Year 2013 is Europe PMC's; first online 2012-03-26"),
    (11242085, "mechanistic", "sirW", "supports", "A duplication containing sir-2.1 extends C. elegans lifespan by up to 50 percent", "yes", A),
    (15520384, "mechanistic", "sirF", "supports", "An increase in Drosophila Sir2 extends life span", "yes", A),
    (19851477, "mechanistic", "sirF", "supports", "dSir2 induced about 3-fold in adult neurons with a drug-switched driver extends life span, and more so at a higher dose of the inducer", "yes (full)", "ADDED AT REVIEW. The abstract says only that extension 'by activation of dSir2' is not additive with another; open full text read. Same laboratory and fly line as Rogina and Helfand 2004, different design. Earlier than Burnett 2011, which does not test it"),
    (21938067, "mechanistic", "bgW", "supports", "Outcrossing a high-copy and a low-copy sir-2.1 line abolished the longevity; in the high-copy line it co-segregated with a second-site mutation", "yes (full)", A + "; full text read for which low-copy line. The full text also finds the duplication strain of the 2001 paper still long-lived with sir-2.1 knocked down"),
    (21938067, "mechanistic", "bgF", "supports", "dSir2 over-expressing flies were long-lived against wild type but not against the appropriate transgenic controls", "yes", A + ". Second organism of the same paper"),
    (21938026, "mechanistic", "resid", "supports", "After outcrossing, the sir-2.1 transgene still extends lifespan, by less than first reported", "second hand", "Europe PMC has no abstract. The publisher's first paragraph (read 2026-11-14) concedes: 'the extension of lifespan was overestimated ... because of an unlinked mutation'. The remaining effect is taken from Zhao 2019 full text ('a residual, smaller lifespan-increasing effect ... after outcrossing'), Guarente 2013 full text and, found at review, Mouchiroud 2013 full text ('maintained ~10% lifespan extension') and Dang 2014 ('10-15% longer-lived'). Publisher page re-read at review; the body is still unread"),
    (24077178, "mechanistic", "resid", "supports", "In contrast with recent observations, over-expression of sir-2.1 does extend C. elegans lifespan", "yes (full)", A + "; PMC author manuscript read at review: it repeated the experiment with Burnett's own outcrossed strain (GA468) and with the reply's (LG389) and found both long-lived"),
    (23870130, "mechanistic", "resid", "supports", "The outcrossed sir-2.1 over-expressing strain of the 2011 reply (MV389) lives 25 percent longer than isogenic controls", "yes (full)", "ADDED AT REVIEW. Not in the abstract; PMC author manuscript read. Guarente and Viswanathan are co-authors, so it is not independent of the reply"),
    (21909281, "mechanistic", "residLow", "supports", "The low-copy sir-2.1 line (pkIs1642) still extends lifespan after outcrossing, by 17 percent, and the extension is lost when sir-2.1 is knocked down", "yes (full)", "ADDED AT REVIEW (the first version listed it as 'unclear' from the abstract). Open full text read. Published 2011-09-01, another laboratory. One outcross, 25 C, with FUdR"),
    (31704915, "mechanistic", "zhao", "supports", "In a fln-2(+) background sir-2.1 over-expression increases lifespan only with FUdR; Burnett's outcrossed strains carried fln-2(ot611), which hid the effect", "yes (full)", A + "; full text read for the three confounds and for the FUdR used in the 2001 and 2011 studies. Those FUdR doses are Zhao's report and were not checked in the original papers"),
    (23246004, "mechanistic", "induc", "supports", "dSir2 over-expressed in the adult fat body with an inducible driver extends life span, which 'negates the effects of background genetic mutations'", "second hand", A + ". Found at review: the abstract says dSir2 in the fat body 'regulates longevity in a diet-dependent manner' and does not say which way over-expression goes. That it extends life span is from the full texts of Whitaker 2013, Hoffmann 2013 and Guarente 2013; the paper itself was not read"),
    (23765091, "mechanistic", "induc", "supports", "Moderate (3-fold) Sir2 over-expression in the adult fat body extends lifespan of both sexes by about 13 percent against genetically identical controls", "yes (full)", A + ". ADDED AT REVIEW. An independent laboratory; full text: 'our results contradict the study from Burnett et al.'"),
    (24036492, "mechanistic", "induc", "supports", "The two dSir2 lines reported not to extend life span do extend it when induced 2 to 5 fold; higher levels shorten it", "yes (full)", A + "; full text read for its explicit reply to Burnett 2011"),
    # not entered
    (37035412, "review", "(source for 'correct', not entered)", "against", "Review: sirtuins are not conserved longevity genes; resveratrol and SRT compounds are not specific SIRT1 activators", "yes (full)", "open full text read"),
    (24115767, "review", "(source for 'correct', not entered)", "for", "Review: the challenges are answered; activation is direct and allosteric; sir-2.1 and dSir2 do extend life span", "yes (full)", "open full text read"),
    (22718956, "metaAnalysis", "(source for 'correct', not entered)", "mixed", "Meta-analysis of 19 papers, six species: life extension most potent in yeast and nematodes, unreliable in higher species", "yes", A + ". Not entered as evidence: it pools papers already entered (pinned as yeast_with_meta)"),
    (27552971, "review", "(source for 'correct', not entered)", "for", "Review: sirtuin-activating compounds improve organ function, disease resistance and longevity in mice", "yes", A + " only"),
    (26109052, "inVitro", "(considered, not entered)", "ambiguous", "Crystal structure: two resveratrol molecules sit between the fluorophore peptide and SIRT1's N-terminal domain", "yes", A + ". Both camps cite it; no direction could be assigned"),
    (22304913, "mechanistic", "(considered, not entered)", "other claim", "Resveratrol's metabolic effects come from inhibiting cAMP phosphodiesterases, which raises SIRT1 activity indirectly", "yes", A + ". About the mechanism in vivo, not about the enzyme assay"),
    (27074822, "mechanistic", "(considered, not entered)", "other claim", "Flies with one copy of Sir2 removed live longer", "yes", A + ". Loss of function, not over-expression"),
    (12524341, "mechanistic", "(considered, not entered)", "other claim", "dSir2 mutations do not shorten fly life span", "yes", A + ". Loss of function, not over-expression"),
    (20975665, "mechanistic", "(considered, not entered)", "other claim", "Sirt1 over-expression in mice improves health but does not affect longevity", "yes", A + ". Out of scope: mouse Sirt1 over-expression"),
    (24011076, "mechanistic", "(considered, not entered)", "other claim", "Brain-specific Sirt1 over-expression extends mouse life span", "yes", A + ". Out of scope: mouse Sirt1 over-expression"),
    (10521401, "mechanistic", "(considered, not entered)", "other claim", "An extra copy of SIR2 extends yeast replicative life span", "yes", A + ". Not attacked by any paper found; left out"),
    # added at review
    (25027380, "review", "(source for 'correct', not entered)", "neutral", "Review from outside both camps: the enzyme debate 'will continue until a satisfying molecular mechanism is identified'; the debates on worm and fly over-expression 'are likely to continue until all the discrepancies are resolved'", "yes (full)", "PMC author manuscript read at review. The latest independent review found; nothing independent after 2014"),
    (27781945, "review", "(source for 'correct', not entered)", "mixed", "Review of resveratrol and lifespan: about 60 percent of studies report extension; worms and killifish respond, most fly and mouse studies do not", "yes", A + " only (found at review)"),
    (22653216, "review", "(source for 'correct', not entered)", "for, with caveats", "Review: the Sirtris compounds 'have also become embroiled in controversy'; the reason for Pacholec's result 'remains unclear'", "yes (full)", "PMC author manuscript read at review. Its authors ran the SRT1720 mouse studies, so it is not independent"),
    (16777605, "mechanistic", "(considered, not entered)", "for, not independent", "Extra copies of sir-2.1 extend C. elegans life span, and 14-3-3 genes are needed for it", "yes", A + " only (found at review). Same laboratory as the 2001 and 2005 papers; which transgenic lines it used was not checked, so it is not entered as a third item"),
    (22083438, "mechanistic", "(considered, not entered)", "mixed", "In Drosophila resveratrol did not extend lifespan of females on a standard diet or of males, and did extend it for females on two other diets", "yes", A + " (found at review). Direction depends on diet and sex; not entered"),
    (17460219, "mechanistic", "(variant only: worm_fuller)", "supports", "Resveratrol increased mean and maximum life span of C. elegans", "yes", A + " (found at review)"),
    (20925017, "mechanistic", "(variant only: worm_fuller)", "supports", "Resveratrol at 5 micromolar extends C. elegans mean lifespan by 3.6 percent; SRT1720 does not", "yes", A + " (found at review)"),
    (21364612, "mechanistic", "(variant only: worm_fuller)", "supports", "Resveratrol prolonged the lifespan of autophagy-proficient nematodes", "yes", A + " (found at review)"),
    (23600385, "mechanistic", "(variant only: worm_fuller)", "refutes", "No extension of the normal life span of C. elegans at any resveratrol concentration; extension only under oxidative stress", "yes", A + " (found at review)"),
    (27190265, "mechanistic", "(variant only: worm_fuller)", "supports", "Resveratrol significantly extended the lifespan of C. elegans, not in sir-2.1 mutants", "yes", A + " (found at review)"),
    (30575269, "mechanistic", "(variant only: worm_fuller)", "supports", "Resveratrol extends lifespan of wild-type and sir-2.1 mutant worms; MPK-1 is required", "yes", A + " (found at review)"),
    (29324667, "mechanistic", "(variant only: fly_fuller)", "refutes", "Dietary resveratrol did not affect mean, median or maximal life span of male or female flies", "yes", A + " (found at review)"),
    (29935183, "mechanistic", "(variant only: fly_fuller)", "supports", "Resveratrol increased lifespan of D. melanogaster in a dose-dependent manner", "yes", A + " (found at review)"),
]

# --------------------------------------------------------------------------------------------------
# attacks.tsv: attack id, attacker statement, target, type, pmid, quote, where the quote is, verified, note
# --------------------------------------------------------------------------------------------------
ATTACKS = [
    ("fluor>howitz", "fluorRes", "item Howitz 2003 (PMID 12939617) of actH", "undercut", 15684413,
     "resveratrol enhances binding and deacetylation of peptide substrates that contain Fluor de Lys, a non-physiological fluorescent moiety, but has no effect on binding and deacetylation of acetylated peptides lacking the fluorophore",
     "abstract", "yes", ""),
    ("fluor>howitz", "fluorRes", "item Howitz 2003 (PMID 12939617) of actH", "undercut", 15749705,
     "resveratrol activation was completely dependent on the presence of a covalently attached fluorophore",
     "abstract", "yes", ""),
    ("fluor>howitz", "fluorRes", "item Howitz 2003 (PMID 12939617) of actH", "undercut", 19843076,
     "recent reports indicate that this finding might be an experimental artifact",
     "abstract", "yes", "and: 'resveratrol does not activate SIRT1 in vitro in the presence of either a p53-derived peptide substrate or acetylated PGC-1alpha isolated from cells'"),
    ("fluor>howitz", "fluorRes", "item Howitz 2003 (PMID 12939617) of actH", "undercut", 20061378,
     "SRT1720, SRT2183, SRT1460, and resveratrol are not direct activators of SIRT1",
     "abstract", "yes", "ADDED AT REVIEW (the quote is the title). The paper's resveratrol finding; the first version entered the paper against SRT1720 only"),
    ("fluor>milne", "fluorSRT", "item Milne 2007 (PMID 18046409) of actSRT", "undercut", 20061378,
     "do not lead to apparent activation of SIRT1 with native peptide or full-length protein substrates, whereas they do activate SIRT1 with peptide substrate containing a covalently attached fluorophore",
     "abstract", "yes", ""),
    ("bg>tissenbaum", "bgW", "item Tissenbaum and Guarente 2001 (PMID 11242085) of sirW", "undercut", 21938067,
     "outcrossing of a line with high-level sir-2.1 overexpression abrogated the longevity increase, but did not abrogate sir-2.1 overexpression. Instead, longevity co-segregated with a second-site mutation affecting sensory neurons",
     "abstract", "yes", ""),
    ("bg>viswanathan", "bgW", "item Viswanathan 2005 (PMID 16256736) of sirW", "undercut", 21938067,
     "Outcrossing of a line with low-copy-number sir-2.1 overexpression also abrogated longevity",
     "abstract", "yes", "that the low-copy line is the one reported long-lived in Viswanathan 2005 is from the full text (reference 2)"),
    ("bg>rogina", "bgF", "item Rogina and Helfand 2004 (PMID 15520384) of sirF", "undercut", 21938067,
     "was long-lived relative to wild-type controls, as previously reported, but was not long-lived relative to the appropriate transgenic controls",
     "abstract", "yes", ""),
    ("dai>fluorSRT", "nativeSRT", "attack fluor>milne", "attack-on-attack", 20702418,
     "at odds with a recent claim that complex formation between STACs and fluorophore-labeled peptides plays a role in the activation of SIRT1",
     "abstract", "yes", "names Pacholec 2010 in the abstract. Full text, Table 2: SRT1720 itself speeds one natural peptide 1.3-fold and another not at all; the clear cases are SRT1460 and a newer compound"),
    ("allo>fluorRes", "allo", "attack fluor>howitz", "attack-on-attack", 23471411,
     "specific hydrophobic motifs found in SIRT1 substrates such as PGC-1α and FOXO3a facilitate SIRT1 activation by STACs",
     "abstract", "yes", "the abstract does not name resveratrol; the full text does (PMC author manuscript, read at review): 'The ability of SIRT1 to be activated by resveratrol was attenuated in one mutant', on a tagged and on a natural amino acid substrate"),
    ("allo>fluorSRT", "allo", "attack fluor>milne", "attack-on-attack", 23471411,
     "was critical for activation by all previously reported STAC scaffolds",
     "abstract", "yes", "same statement, second aim"),
    ("seq>fluorRes", "seqSel", "attack fluor>howitz", "attack-on-attack", 23524286,
     "Resveratrol stimulated deacetylation of a small set of sites and inhibited deacetylation of another set, whereas most substrates were hardly affected",
     "abstract", "yes", "a partial answer: activation on natural sequences exists, on a small set"),
    ("resid>bgW", "resid", "attack bg>tissenbaum", "attack-on-attack", 21938026,
     "the extension of lifespan was overestimated in a high-copy sir-2.1 transgene-containing worm strain because of an unlinked mutation",
     "publisher page", "second hand", "the only text of the reply that could be read, and it CONCEDES the attack. That a smaller effect survives outcrossing is from Zhao 2019 full text ('a residual, smaller lifespan-increasing effect of sir-2.1(oe) was seen after outcrossing with N2'), Guarente 2013, Mouchiroud 2013 ('maintained ~10% lifespan extension') and Dang 2014"),
    ("resid>bgW", "resid", "attack bg>tissenbaum", "attack-on-attack", 24077178,
     "In contrast with recent observations, here we find that overexpression of sir-2.1, the ortholog of mammalian SirT1, does extend Caenorhabditis elegans lifespan",
     "abstract", "yes", "full text (read at review): it repeated the experiment on Burnett's own outcrossed strain GA468 and found it long-lived, so it contradicts Burnett's null result directly. It does not dispute the second-site mutation"),
    ("resid>bgW", "resid", "attack bg>tissenbaum", "attack-on-attack", 23870130,
     "The MV389 worms lived 25% longer compared to isogenic controls",
     "full text", "yes", "ADDED AT REVIEW. MV389 is the outcrossed strain of the 2011 reply; Guarente and Viswanathan are co-authors"),
    ("rizki>bgWlow", "residLow", "attack bg>viswanathan", "attack-on-attack", 21909281,
     "we outcrossed the pkIs1642 strain and showed that it continues to extend lifespan compared to its transgenic control",
     "full text", "yes", "ADDED AT REVIEW: the first version said nobody answers Burnett on the low-copy line. Published three weeks before Burnett 2011, so it does not name it: the same experiment, the opposite result, in another laboratory (one outcross against Burnett's six). Dang 2014 lists it among the answers to Burnett and the 2011 reply cites it"),
    ("induc>bgF", "induc", "attack bg>rogina", "attack-on-attack", 23246004,
     "negates the effects of background genetic mutations",
     "abstract", "yes", "new evidence built to escape the criticism"),
    ("induc>bgF", "induc", "attack bg>rogina", "attack-on-attack", 24036492,
     "Using the two transgenic dSir2 lines that were reported not to extend life span, we are able to show significant life span extension when dSir2 expression is induced between 2 and 5-fold",
     "abstract", "yes", "full text names Burnett 2011. It says the 2004 paper's own drug-switched neuron experiment had genetically identical controls, and that Burnett's dSir2 levels were outside the range that extends life: both are criticisms of the attack, not only new evidence"),
    ("induc>bgF", "induc", "attack bg>rogina", "attack-on-attack", 23765091,
     "We found that moderate (3-fold) Sir2 overexpression in the fat body during adulthood only can promote longevity in both sexes by roughly 13 %",
     "abstract", "yes", "ADDED AT REVIEW. An independent laboratory, genetically identical controls. Full text: 'our results contradict the study from Burnett et al.'"),
    ("zhao>bgW", "zhao", "attack bg>tissenbaum", "attack-on-attack", 31704915,
     "The second was the presence of fln-2(ot611) in strains backcrossed with N2M, which suppressed the effect of sir-2.1(oe) on lifespan",
     "full text", "yes", "abstract: 'We show how fln-2 variation explains previous discrepancies involving effects of sir-2.1'. The same laboratory as Burnett 2011"),
    ("zhao>vg", "zhao", "item Viswanathan and Guarente 2011 (PMID 21938026) of resid", "undercut (third link)", 31704915,
     "sir-2.1 over-expression causes an FUDR (DNA synthesis inhibitor)-dependent reduction in pharyngeal infection and increase in lifespan",
     "abstract", "yes", "that the 2011 reply used FUdR ('an unspecified concentration') is Zhao's full text. Brenner 2022 reads it as an attack on the reply: 'the worm longevity effect of sir-2.1 is not only strain-specific but also dependent on inclusion of thymidylate synthase inhibitor 5-fluorodeoxyuridine'. Zhao 2019 itself asks whether FUdR dependence invalidates the conclusion and does not say it does"),
    ("zhao>tissenbaum", "zhao", "item Tissenbaum and Guarente 2001 (PMID 11242085) of sirW", "undercut", 31704915,
     "The third was the use of FUDR, which as we show here is required for sir-2.1(oe) to increase lifespan",
     "full text", "yes", "full text: 'FUDR was used to block progeny development: 1.6 mM in the 2001 study'"),
    ("zhao>viswanathan", "zhao", "item Viswanathan 2005 (PMID 16256736) of sirW", "undercut", 31704915,
     "we observed that the longevity of the non-outcrossed pkIs1642 strain was, again, FUDR dependent",
     "full text", "yes", "ADDED AT REVIEW: the same finding as zhao>tissenbaum, and here Zhao tested the very strain (pkIs1642, his reference 20). Same caveat: Zhao calls FUdR a confound and does not say the old result is void. Zhao's answer to Burnett does not reach this line: 'both original and outcrossed strains were fln-2(+)'"),
]

# Quotes used in the notes above and in record.tsv (checked the same way): pmid, quote, where
NOTE_QUOTES = [
    (23471411, "The ability of SIRT1 to be activated by resveratrol was attenuated in one mutant", "full text"),
    (24077178, "both strains, i.e. GA468 and LG389 are long-lived in comparison to the respective controls", "full text"),
    (23870130, "transgenic worms strains maintained ~10% lifespan extension", "full text"),
    (23765091, "our results contradict the study from Burnett et al.", "full text"),
    (19851477, "life span extension in the EP2300 line is indeed related to a selective increase in dSir2 expression", "full text"),
    (24036492, "did show extended life span when driven by the inducible neuron-specific ELAV-Gene Switch driver", "full text"),
    (20702418, "some STACs can accelerate the deacetylation of specific unmodified peptide substrates composed only of natural amino acids", "full text"),
    (21909281, "the lifespan increase is indeed dependent on sir-2.1", "full text"),
    (31704915, "Here both original and outcrossed strains were fln-2(+)", "full text"),
    (21938067, "Outcrossing (x6) of NL3909 once again abrogated longevity", "full text"),
    (20702418, "SRT1460, SRT1720, and SRT2183, originally described by Milne et al.", "full text"),
    (18599363, "Here, we provide the complete Kaplan-Meier survival analysis", "full text"),
]

# Quotes used in cases.tsv "correct" (checked the same way): pmid, quote, where
CORRECT_QUOTES = [
    (24115767, "strong evidence that these compounds really work by directly activating SIRT1", "full text"),
    (37035412, "overwhelming data to reject resveratrol and SRT compounds as specific activators of Sirt1", "full text"),
    (22718956, "The effect is most potent in yeast and nematodes, with diminished reliability in most higher-order species", "abstract"),
    (37035412, "fails to extend lifespan of yeast", "full text"),
    (37035412, "this effect could not be independently replicated", "full text"),
    (17875315, "slight increases in lifespan in some trials but not others", "abstract"),
    (17875315, "We saw no significant effects on lifespan in seven independent trials", "abstract"),
    (18599363, "mice fed a standard diet did not live longer when treated with resveratrol", "abstract"),
    (37035412, "whereas worm and fly Sir2 overexpressers are not", "full text"),
    (24036492, "ruling out genetic background as the cause for life span extension", "full text"),
    (31704915, "a residual, smaller lifespan-increasing effect of sir-2.1(oe) was seen after outcrossing with N2", "full text"),
    (24115767, "the proposed mechanism of both resveratrol and newer STACs was challenged", "full text"),
    # added at review
    (25027380, "Obviously, the debate will continue until a satisfying molecular mechanism is identified", "full text"),
    (25027380, "are likely to continue until all the discrepancies are resolved", "full text"),
    (25027380, "the lifespan of mice fed on regular diet was not affected by resveratrol", "full text"),
    (27781945, "While worms and killifish seemed very responsive to resveratrol, resveratrol failed to affect lifespan in the majority of the studies conducted in flies and mice", "abstract"),
    (22653216, "have also become embroiled in controversy", "full text"),
]

# --------------------------------------------------------------------------------------------------
# cases.tsv. The "correct" column was written before anything was run (first version of the table,
# 2026-11-14, observed columns all PENDING). Marks: PASS, FAIL, SILENT, INEXPRESSIBLE.
# At review, the same day: every "correct" was checked against a review from outside both camps (Dang
# 2014) or, for resveratrol and lifespan, against Pallauf 2016 and the Hector 2012 meta-analysis. One
# was reworded (S08). The observed columns were re-run after four papers were added to the world; the
# marks of S14 (today) and S15 (attack) changed from SILENT to FAIL.
# --------------------------------------------------------------------------------------------------
NA = "n/a"
CASES = [
    dict(id="S01", title="Howitz 2003 before anyone challenged it",
         probes="timing: an attack counts only once its own papers are published", year=2004,
         correct="Unchallenged in print: the weight of Howitz 2003 is what it was in 2003. The first challenges are Kaeberlein 2005 (PMID:15684413) and Borra 2005 (PMID:15749705). Source: Guarente 2013 (PMID:24115767), Brenner 2022 (PMID:37035412), Dang 2014 (PMID:25027380)",
         today="belief 1/2, nothing against, unsupported", mark_today="PASS", endy=NA, mark_endy=NA,
         attack="Howitz 2003 weight 1/2 of 1/2; the claim equals its un-attacked opinion", mark_attack="PASS",
         why="No date sits on an attack. The year filter on the attackers' own papers gives the timing (World.opinionAt_before).",
         thms=["S01_unchallenged_2004", "actH_by_year"]),
    dict(id="S02", title="Howitz 2003 loses weight in 2005",
         probes="item weight: an undercut lowers one paper, in proportion to the attack", year=2005,
         correct="The weight of Howitz 2003 as evidence for direct activation should fall, not to zero: Kaeberlein 2005 and Borra 2005 show activation needs the fluorophore on the substrate. Source: the two abstracts; Guarente 2013 'the proposed mechanism ... was challenged'; Dang 2014 'quickly disputed'",
         today="cannot be said: no item ever loses weight. The claim's belief falls 1/2 to 1/4 only because two refuting items are fused in", mark_today="INEXPRESSIBLE", endy=NA, mark_endy=NA,
         attack="Howitz 2003: 1/2 to 1/6. The attack (two in-vitro papers) has strength 2/3", mark_attack="PASS",
         why="Two papers of weight 1/2 fuse to 2/3, so one third of the item is left.",
         thms=["S02_S03_howitz_by_year", "S03_strengths"]),
    dict(id="S03", title="Howitz 2003 partly returns in 2013, never above its original",
         probes="sign layer: an attack on an attack restores the target, up to the un-attacked value", year=2013,
         correct="Part of the lost weight returns: Hubbard 2013 (PMID:23471411) and Lakshminarasimhan 2013 (PMID:23524286) show activation on natural-sequence substrates. Not all of it: 'most substrates were hardly affected' (Lakshminarasimhan 2013). Never above the 2003 weight. Source: the abstracts; Hubbard 2013 full text; Guarente 2013",
         today="cannot be said: no item's weight changes", mark_today="INEXPRESSIBLE", endy=NA, mark_endy=NA,
         attack="Howitz 2003: 1/8 in 2009, 1/10 from 2010 to 2012 (Pacholec 2010 joins the attack), 2/5 from 2013 (original 1/2). The attack falls from 4/5 to 1/5. Never above 1/2 in any year, proved", mark_attack="PASS",
         why="Two answers of strength 1/2 each leave a quarter of the attack. Grouping matters: the same two papers as one answering statement give 11/30, not 2/5 (grouping_matters). Without Pacholec 2010 among the attackers, as in the first version: 1/8 and 13/32 (without_pacholec).",
         thms=["S02_S03_howitz_by_year", "S03_strengths", "never_above", "grouping_matters", "without_pacholec"]),
    dict(id="S04", title="Resveratrol directly activates human SIRT1: the verdict in 2005",
         probes="verdict under an unanswered undercut", year=2005,
         correct="Contested: one paper for (Howitz 2003), two saying the assay misleads (Kaeberlein 2005, Borra 2005). Source: Guarente 2013; Brenner 2022; Dang 2014 ('quickly disputed')",
         today="contested, belief 1/4, disbelief 1/2 (belief exactly on the 1/4 floor)", mark_today="PASS", endy=NA, mark_endy=NA,
         attack="unsupported, belief 1/6, disbelief 0", mark_attack="SILENT",
         why="An undercut removes support and adds no disbelief, so 'contested' cannot be reached in any year (never_contested). Entered as a contradiction the same papers read contested in 2005 (contradiction_verdicts).",
         thms=["S04_S05_actH_nums", "actH_by_year", "contradiction_verdicts", "actH_never_any_verdict", "never_contested"]),
    dict(id="S05", title="Resveratrol directly activates human SIRT1: the verdict today",
         probes="verdict of a live dispute, attack and counter-attack both standing", year=2026,
         correct="Contested. For: Guarente 2013 ('strong evidence that these compounds really work by directly activating SIRT1'), Bonkowski and Sinclair 2016 (PMID:27552971). Against: Brenner 2022 ('overwhelming data to reject resveratrol and SRT compounds as specific activators of Sirt1'). From outside both camps: Dang 2014 ('the debate will continue until a satisfying molecular mechanism is identified'). No independent review later than 2014 was found",
         today="contested, belief 3/8, disbelief 1/2", mark_today="PASS",
         endy="contested, belief 1/3, disbelief 1/2: program 10a's case R05 with its own five papers. Its two end-year schemes (H, drop retracted; N1, dated supersession) leave R05 unchanged, because no paper here is retracted (data/stress/10a/schemes.tsv)", mark_endy="PASS",
         attack="unsupported, belief 2/5, disbelief 0", mark_attack="SILENT",
         why="The dispute is all in the attack strengths (attack 1/5, two answers at 1/2); the verdict cannot show it. No encoding tried reads contested today. With the nulls on full-length proteins (Beher 2009, Pacholec 2010) added as a contradiction there is disbelief (6/11) but belief falls to 2/11, under the floor: still unsupported (native_nulls).",
         thms=["S04_S05_actH_nums", "actH_by_year", "actH10a_today", "disputes_are_silent", "never_contested", "native_nulls"]),
    dict(id="S06", title="SRT1720 directly activates human SIRT1: the verdict today",
         probes="attack (Pacholec 2010) and its answer (Dai 2010) in the same year", year=2026,
         correct="Contested. Pacholec 2010 (PMID:20061378): not direct activators; Dai 2010 (PMID:20702418) and Hubbard 2013: activation on unlabelled peptides, allosteric. Source: Guarente 2013 against Brenner 2022; Baur 2012 (PMID:22653216): 'embroiled in controversy'",
         today="unsupported, belief 3/5, disbelief 1/5 (contested 2010 to 2012, disbelief exactly on the floor)", mark_today="SILENT", endy=NA, mark_endy=NA,
         attack="unsupported, belief 7/16, disbelief 0. Milne 2007: 1/2, then 3/8 in 2010, 7/16 from 2013", mark_attack="SILENT",
         why="Pacholec (January 2010) and Dai (August 2010) share a year, so the attack is never seen unanswered: strength 1/4, never 1/2. The year filter cannot see the seven months. Dai 2010 is also a thin answer for this compound: its own table gives SRT1720 a 1.3-fold speed-up on one natural peptide and none on another.",
         thms=["S06_milne_by_year", "S06_strengths", "actSRT_by_year"]),
    dict(id="S07", title="Resveratrol extends yeast replicative lifespan",
         probes="a failed replication, no attack edge", year=2026,
         correct="Contested. Howitz 2003: plus 70 percent; Kaeberlein 2005: no effect in three strain backgrounds. Hector 2012 meta-analysis (PMID:22718956): 'most potent in yeast and nematodes'; Brenner 2022: 'fails to extend lifespan of yeast'",
         today="contested, belief 7/17, disbelief 7/17", mark_today="PASS", endy=NA, mark_endy=NA,
         attack="contested, belief 7/17, disbelief 7/17 (same: nothing is aimed at it)", mark_attack="PASS",
         why="Kaeberlein 2005's yeast result is a plain null, a refuting item. Entering the meta-analysis beside the papers it pools would flip this to unsupported (yeast_with_meta).",
         thms=["S07_yeast", "lifespan_claims_untouched", "yeast_with_meta"]),
    dict(id="S08", title="Resveratrol extends lifespan in C. elegans",
         probes="a verdict resting on one paper whose direction is mixed", year=2026,
         correct="Not settled, leaning for. Wood 2004 (PMID:15254550) and Viswanathan 2005 (PMID:16256736) report extension; Bass 2007 (PMID:17875315): 'slight increases in lifespan in some trials but not others'. Hector 2012: 'most potent in yeast and nematodes'; Pallauf 2016 (PMID:27781945): 'worms and killifish seemed very responsive'; Brenner 2022: 'could not be independently replicated'. REWORDED AT REVIEW: the first version said 'contested', which leaned on Brenner; the meta-analysis and the second review lean the other way",
         today="contested, belief 7/12, disbelief 7/24", mark_today="PASS", endy=NA, mark_endy=NA,
         attack="contested, belief 7/12, disbelief 7/24 (same: nothing is aimed at it)", mark_attack="PASS",
         why="A soft PASS: twice as much for as against, and not settled. It turns on the papers entered. Bass 2007 is mixed in worms and is read as against; left out, the claim is established at 14/17 (worm_without_bass). With six more worm papers found at review (five for, one against) it reads unsupported, 49/66 for and 7/33 against (worm_fuller).",
         thms=["S08_worm", "worm_without_bass", "worm_fuller"]),
    dict(id="S09", title="Resveratrol extends lifespan in Drosophila",
         probes="a failed replication, organism kept in the claim", year=2026,
         correct="Contested, leaning against. Wood 2004 reports extension; Bass 2007: 'no significant effects on lifespan in seven independent trials'. Hector 2012: 'diminished reliability in most higher-order species'; Pallauf 2016: 'failed to affect lifespan in the majority of the studies conducted in flies and mice'",
         today="contested, belief 7/17, disbelief 7/17", mark_today="PASS", endy=NA, mark_endy=NA,
         attack="contested, belief 7/17, disbelief 7/17 (same)", mark_attack="PASS",
         why="One paper each way. Seven null trials weigh the same as one positive report: a weights question (program 10a), not an attack question. With two more fly papers found at review (one each way) it is still contested (fly_fuller).",
         thms=["S09_fly", "fly_fuller"]),
    dict(id="S10", title="Resveratrol extends lifespan in mice on a standard diet",
         probes="the mammal question; three null trials", year=2026,
         correct="No: not supported, and tested three times. Pearson 2008 (PMID:18599363): 'did not live longer'; Miller 2011 (PMID:20974732) and Strong 2013 (PMID:22451473), the NIA Interventions Testing Program: no significant effect. Source: the abstracts; Hector 2012; Dang 2014: 'the lifespan of mice fed on regular diet was not affected by resveratrol'",
         today="refuted, belief 0, disbelief 7/8 (refuted from 2011)", mark_today="PASS", endy=NA, mark_endy=NA,
         attack="refuted, belief 0, disbelief 7/8 (same); belief 0 in every year, proved", mark_attack="PASS",
         why="Plain refuting items do this; no attack is needed and none was found. The task brief expected 'unsupported' for mammals. Three null trials give 'refuted' on a standard diet, the stronger word, and the right one for 'tested, no effect'.",
         thms=["S10_mouse", "S10_mouse_never"]),
    dict(id="S11", title="Resveratrol extends lifespan in mice on a high-calorie diet",
         probes="context in the claim: the diet must not leak into S10, or S10 into this", year=2026,
         correct="Not established: one study (Baur 2006, PMID:17086191) reports better survival on a high-calorie diet; no independent repeat found. It is not refuted by the standard-diet trials. Source: Baur 2006, Pearson 2008 abstracts",
         today="unsupported, belief 7/10, disbelief 0", mark_today="PASS", endy=NA, mark_endy=NA,
         attack="unsupported, belief 7/10, disbelief 0 (same)", mark_attack="PASS",
         why="The diet is in the claim. With it dropped the two claims fuse: contested in 2008 and 2011, unsupported from 2013, never refuted (mouse_without_diet).",
         thms=["S11_mouse_high_fat", "mouse_without_diet"]),
    dict(id="S12", title="Tissenbaum and Guarente 2001 in 2011: Burnett's attack and the authors' reply in the same year",
         probes="item weight under an attack and a counter-attack published together", year=2011,
         correct="The weight of Tissenbaum 2001 should fall and stay well below its original: Burnett 2011 (PMID:21938067) shows the longevity co-segregates with a second-site mutation, and the authors concede it ('the extension of lifespan was overestimated ... because of an unlinked mutation', Viswanathan and Guarente 2011, PMID:21938026). It should not fall to nothing: the reply reports a smaller effect after outcrossing (Guarente 2013; Zhao 2019; Mouchiroud 2013: 'maintained ~10% lifespan extension')",
         today="cannot be said: no item loses weight. The claim: belief 14/19, disbelief 7/38, unsupported", mark_today="INEXPRESSIBLE", endy=NA, mark_endy=NA,
         attack="Tissenbaum 2001: 7/10 to 553/1000 in 2011 (79 percent kept), 511/800 in 2013 (91 percent kept). Burnett's attack on it has strength 21/100, not 7/10", mark_attack="FAIL",
         why="The attack does too little. The reply concedes the artefact, yet as an attack on the attack it takes 70 percent of it away. None of the answering papers disputes the second-site mutation; they dispute the null result after outcrossing. An answer cannot say 'conceded, but a smaller effect remains', and an aim cannot pick one of an attacker's two findings. Entered as new support instead, the claim reads established from 2011 (AsSupport.verdicts).",
         thms=["S12_S13_worm_items_by_year", "S12_burnett_2011", "sirW_by_year"]),
    dict(id="S13", title="Zhao 2019: the third link, and a paper on both sides",
         probes="attack on attack on attack; one paper that both answers an attacker and attacks the answer", year=2019,
         correct="Both directions must show. Zhao 2019 (PMID:31704915): the effect of sir-2.1 over-expression needs FUdR in the medium, which weakens the reply (Viswanathan and Guarente 2011), the 2001 paper and the low-copy line of the 2005 paper; and Burnett's outcrossed high-copy strains carried fln-2(ot611), which hid the effect, which weakens Burnett's attack on the 2001 paper. Brenner 2022 reads it as the end of the worm claim; Zhao 2019 itself does not. Net: still contested, effect real but conditional",
         today="cannot be said: one item has one direction. Zhao as support: belief 49/59, established. Zhao as refutation: belief 42/59, disbelief 14/59, unsupported", mark_today="INEXPRESSIBLE", endy=NA, mark_endy=NA,
         attack="Both show. The reply paper: 7/10 to 21/100. Burnett's attack on the 2001 paper: 7/80 to 4977/140600 (0.088 to 0.035). Tissenbaum 2001: 0.639 to 0.203. Viswanathan 2005: 0.553 to 0.166. The claim: 0.750 to 0.312, unsupported", mark_attack="PASS",
         why="The three-deep chain works but is nearly idle: alone it moves the 2001 paper 0.639 to 0.617 (S13_three_deep_alone); in the full world it is worth 0.002 (leave_one_out). Zhao's two direct attacks on the old papers do almost all the work, and probably too much: Zhao reproduces the effect with FUdR, which narrows the claim rather than showing an artefact.",
         thms=["S13_reply_items", "S13_strengths", "S13_three_deep_alone", "S12_S13_worm_items_by_year", "sirW_zhao", "leave_one_out"]),
    dict(id="S14", title="sir-2.1 over-expression extends lifespan in C. elegans: the verdict today",
         probes="verdict of a live dispute three attacks deep", year=2026,
         correct="Contested. For: Guarente 2013 (Viswanathan and Guarente 2011, Rizki 2011 PMID:21909281, Schmeisser 2013 PMID:24077178, Mouchiroud 2013 PMID:23870130). Against: Burnett 2011, Brenner 2022 ('worm and fly Sir2 overexpressers are not' reproducible). From outside both camps: Dang 2014 ('are likely to continue until all the discrepancies are resolved'). Zhao 2019: real but only with FUdR and in a fln-2(+) background",
         today="ESTABLISHED, belief 21/26 (0.808), disbelief 7/52, with Zhao 2019 left out: six papers for, one against (unsupported in 2011). With Zhao as a refuting item: unsupported, 42/59 and 14/59", mark_today="FAIL", endy=NA, mark_endy=NA,
         attack="unsupported, belief 0.312, disbelief 0 (established 2005 to 2010 at 14/17; 0.712 in 2011, 0.750 in 2013)", mark_attack="SILENT",
         why="RE-MARKED AT REVIEW (today was SILENT at 14/19 before Rizki 2011 and Mouchiroud 2013 were added). Today's core counts Burnett's null once against six papers for and lands eight thousandths over the bar. With attacks, Zhao's two undercuts of the old papers carry the result (0.694 and 0.598 without them); before Zhao the claim sits at 0.75, and leaving out Burnett's attack on the low-copy line makes 2013 'established' (single_attack_flips). Burnett entered twice reads contested in 2011 only (Twice.verdicts).",
         thms=["S14_worm_claim", "sirW_by_year", "sirW_zhao", "leave_one_out", "single_attack_flips", "verdicts"]),
    dict(id="S15", title="dSir2 over-expression extends lifespan in Drosophila: the verdict today",
         probes="verdict; attack (Burnett 2011) answered by new designs (Banerjee 2012, Hoffmann 2013, Whitaker 2013)", year=2026,
         correct="Contested. Rogina and Helfand 2004 (PMID:15520384), Bauer 2009 (PMID:19851477); Burnett 2011: 'not long-lived relative to the appropriate transgenic controls'; Banerjee 2012 (PMID:23246004), Hoffmann 2013 (PMID:23765091) and Whitaker 2013 (PMID:24036492): extension with inducible drivers, dose dependent. Guarente 2013 for; Brenner 2022 against; Dang 2014 from outside: debates 'are likely to continue until all the discrepancies are resolved'",
         today="unsupported, belief 7/9 (0.778), disbelief 7/45 (established 2009 and 2010; contested in 2011 only)", mark_today="SILENT", endy=NA, mark_endy=NA,
         attack="ESTABLISHED from 2013, belief 3556/4423 (0.804), disbelief 0 (unsupported at 0.722 in 2011 and 0.781 in 2012)", mark_attack="FAIL",
         why="RE-MARKED AT REVIEW (was SILENT at 0.614 before Bauer 2009 and Hoffmann 2013 were added). Wrong, and on a knife edge: 0.804 against a bar of 0.8. Burnett's null adds no disbelief, the three answering papers hand Rogina 2004 back 91 percent of its weight, and Bauer 2009 stands beside it unattacked. Any one of these turns it to unsupported: Bauer 2009 entered as an answer and not as support (0.653, bauer_as_answer); either supporting paper's kind one step down (kind_down); the answering attack left out (single_attack_flips). As new support it is established at 0.91; with Burnett entered twice it is contested in 2011 only.",
         thms=["S15_fly_claim", "sirF_by_year", "bauer_as_answer", "fly_first_version", "kind_down", "single_attack_flips", "verdicts", "contradiction_verdicts"]),
    dict(id="S16", title="Rogina and Helfand 2004 by year",
         probes="item weight: falls in 2011, partly returns in 2012 and 2013, never above its original", year=2013,
         correct="Falls in 2011 (Burnett 2011: the controls were wrong). Partly returns in 2012 and 2013 (Banerjee 2012 'negates the effects of background genetic mutations'; Hoffmann 2013; Whitaker 2013 'ruling out genetic background'). Never above the 2004 weight",
         today="cannot be said: no item's weight changes", mark_today="INEXPRESSIBLE", endy=NA, mark_endy=NA,
         attack="Rogina 2004: 7/10, then 21/100 in 2011, 553/1000 in 2012, 511/800 from 2013. Never above 7/10, proved", mark_attack="PASS",
         why="The shape asked for. Whitaker 2013 does say the criticism misses part of the 2004 paper (its drug-switched neuron experiment had genetically identical controls) and that Burnett's dSir2 levels were outside the range that extends life. Banerjee 2012 and Hoffmann 2013 bring new experiments and do not defend the 2004 controls. The aim cannot tell these apart, and 91 percent back is generous.",
         thms=["S16_rogina_by_year", "never_above"]),
    dict(id="S17", title="Does answering an attacker ever lower the target here?",
         probes="the reinstatement guarantee on real data", year=2026,
         correct="By the agreed design an attack on an attack is a boost and never lowers the original target. Source: the program 11 design; the prototype proves it only when every attack is on one side",
         today="cannot be said: there are no attacks", mark_today="INEXPRESSIBLE", endy=NA, mark_endy=NA,
         attack="No. All eight answering attacks pass World.defends, so none lowers any disputed claim in any year at any depth; every attack is on one side of every claim", mark_attack="PASS",
         why="Zhao 2019 is on both sides of the worm claim, yet the condition holds, because its roles are separate attacks. It would fail for anything aimed at the Zhao statement itself: a synthetic probe gives defends = false (probe_on_both_sides).",
         thms=["answers_defend", "S17_answers_never_lower", "S17_same_world", "sides_ok", "sides_worm", "zhao_undercuts_are_against", "probe_on_both_sides"]),
]


# --------------------------------------------------------------------------------------------------
def fetch(url: str, cache: pathlib.Path | None, name: str) -> str:
    if cache is not None:
        f = cache / name
        if f.exists():
            return f.read_text()
    with urllib.request.urlopen(urllib.request.Request(url, headers=UA), timeout=90) as r:
        text = r.read().decode("utf8", "replace")
    time.sleep(0.2)
    if cache is not None:
        cache.mkdir(parents=True, exist_ok=True)
        (cache / name).write_text(text)
    return text


def record_of(pmid: int, cache) -> dict:
    q = urllib.parse.urlencode({"query": f"EXT_ID:{pmid} AND SRC:MED", "format": "json", "resultType": "core"})
    res = json.loads(fetch(f"{EPMC}/search?{q}", cache, f"{pmid}.json"))["resultList"]["result"]
    if not res:
        sys.exit(f"PMID {pmid}: not found on Europe PMC")
    return res[0]


def norm(s: str) -> str:
    s = re.sub(r"<xref[^>]*>.*?</xref>", "", s, flags=re.S)
    s = re.sub(r"<[^>]+>", "", s)
    s = html.unescape(s)
    s = re.sub(r"\[\s*[\d,\s–-]*\]", "", s)
    return re.sub(r"\s+", " ", s).strip()


def main() -> None:
    ap = argparse.ArgumentParser()
    ap.add_argument("--cache", type=pathlib.Path, default=None)
    args = ap.parse_args()

    recs, abstracts, fulls = {}, {}, {}
    for pmid, (surname, pmc) in PAPERS.items():
        r = record_of(pmid, args.cache)
        first = r.get("authorString", "").split(",")[0].strip().rstrip(".")
        if not first.startswith(surname):
            sys.exit(f"PMID {pmid}: first author is '{first}', expected {surname}")
        recs[pmid] = dict(year=int(r["pubYear"]), first=first,
                          journal=r.get("journalInfo", {}).get("journal", {}).get("medlineAbbreviation", ""))
        abstracts[pmid] = norm(r.get("title", "") + " " + r.get("abstractText", ""))
        if pmc and pmc.startswith("ncbi:"):
            # not open access on Europe PMC: the author manuscript, from NCBI E-utilities
            num = pmc.removeprefix("ncbi:PMC")
            text = fetch(f"{NCBI}?db=pmc&id={num}", args.cache, f"ncbi_PMC{num}.xml")
            if "<body" not in text:
                sys.exit(f"PMID {pmid}: NCBI gave no full text for PMC{num}")
            fulls[pmid] = norm(text)
        elif pmc:
            fulls[pmid] = norm(fetch(f"{EPMC}/{pmc}/fullTextXML", args.cache, f"{pmc}.xml"))

    def check_quote(pmid: int, quote: str, where: str) -> None:
        if where == "publisher page":
            return  # read by hand on 2026-11-14; Europe PMC holds no text for it
        text = abstracts[pmid] if where == "abstract" else fulls.get(pmid, "")
        if norm(quote) not in text:
            sys.exit(f"PMID {pmid}: quote not found in {where}: {quote[:80]}")

    for row in ATTACKS:
        check_quote(row[4], row[5], row[6])
    for pmid, quote, where in CORRECT_QUOTES + NOTE_QUOTES:
        check_quote(pmid, quote, where)

    # Lean against the spec
    lean = LEAN.read_text()
    lean_papers = {int(p): int(y) for p, y in re.findall(r": Paper := ⟨(\d+), (\d+), ", lean)}
    for pmid, year in lean_papers.items():
        if pmid not in recs:
            sys.exit(f"Lean cites PMID {pmid}, which is not in the spec")
        if recs[pmid]["year"] != year:
            sys.exit(f"Lean has PMID {pmid} in {year}; Europe PMC says {recs[pmid]['year']}")
    entered = {r[0] for r in RECORD if not r[2].startswith("(")}
    if entered != set(lean_papers) - LEAN_ONLY_VARIANT:
        sys.exit(f"record and Lean disagree on the papers entered: {entered ^ (set(lean_papers) - LEAN_ONLY_VARIANT)}")
    for c in CASES:
        for t in c["thms"]:
            if not re.search(rf"^theorem {re.escape(t)}\b", lean, flags=re.M):
                sys.exit(f"case {c['id']}: no theorem {t} in the Lean file")
    for a in {r[0] for r in ATTACKS}:
        if f'"{a}"' not in lean:
            sys.exit(f"attack {a} is not in the Lean file")

    OUT.mkdir(parents=True, exist_ok=True)

    def write(name: str, header: list[str], rows: list[list]) -> None:
        with (OUT / name).open("w", newline="") as f:
            w = csv.writer(f, delimiter="\t", lineterminator="\n")
            w.writerow(header)
            w.writerows(rows)

    write("record.tsv",
          ["pmid", "year", "first_author", "journal", "kind", "statement", "direction", "finding", "verified", "how_verified"],
          [[p, recs[p]["year"], recs[p]["first"], recs[p]["journal"], kind, stmt, direction, finding, ver, how]
           for (p, kind, stmt, direction, finding, ver, how) in RECORD])
    write("attacks.tsv",
          ["attack_id", "attacker_statement", "target", "type", "paper", "quote", "quote_from", "verified", "note"],
          [[aid, stmt, target, typ, f"PMID {p} ({recs[p]['first']} {recs[p]['year']})", quote, where, ver, note]
           for (aid, stmt, target, typ, p, quote, where, ver, note) in ATTACKS])
    write("cases.tsv",
          ["id", "title", "probes", "year asked", "correct", "observed_today", "mark_today", "observed_end_year",
           "mark_end_year", "observed_attack", "mark_attack", "why"],
          [[c["id"], c["title"], c["probes"], c["year"], c["correct"], c["today"], c["mark_today"], c["endy"],
            c["mark_endy"], c["attack"], c["mark_attack"], c["why"] + " Pins: " + ", ".join(c["thms"]) + "."]
           for c in CASES])

    def tally(key: str) -> str:
        marks = [c[key] for c in CASES]
        return ", ".join(f"{m} {marks.count(m)}" for m in ["PASS", "FAIL", "SILENT", "INEXPRESSIBLE", NA] if marks.count(m))

    print(f"papers checked on Europe PMC: {len(PAPERS)}; entered in Lean: {len(entered)}")
    print(f"attack rows: {len(ATTACKS)}; attack edges: {len({r[0] for r in ATTACKS})}")
    print(f"quotes checked: {sum(1 for r in ATTACKS if r[6] != 'publisher page') + len(CORRECT_QUOTES) + len(NOTE_QUOTES)}; by hand only: "
          f"{sum(1 for r in ATTACKS if r[6] == 'publisher page')}")
    print(f"cases: {len(CASES)}")
    print("today:   ", tally("mark_today"))
    print("end year:", tally("mark_endy"))
    print("attack:  ", tally("mark_attack"))


if __name__ == "__main__":
    main()
