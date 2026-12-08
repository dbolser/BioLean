"""Program 11, case study "weights10a": write the three tables.

Checks every paper of the case study on Europe PMC (and the two papers with no PMID on Crossref),
reads the observed values from a Lean run of BioLean/Stress/Attack/Weights10a.lean (its `CASE`
lines), and writes into data/stress/11/weights10a/:

  record.tsv   every paper used: kind, statement, direction, finding, verified, how
  attacks.tsv  every attack edge: attacker, target, type, the paper that makes it, a quote, verified
  cases.tsv    the cases: correct, observed today, observed under an end year, observed with attacks

The end-year column. For the retraction rows it is a dated end year emulated in the Lean file
(`endYearAt`: a paper stops counting from the year of its retraction notice). 10a itself only ran
the undated H1, which drops a retracted paper in every year; where that differs, the cell says so.
For the supersession rows it is 10a's dated N1, copied from data/stress/10a/schemes.tsv.

What "verified" means in record.tsv:
  yes     the Europe PMC record matches (year, first author, journal) and the quoted words are in
          the abstract; for a retraction notice, Europe PMC links it as "Retraction of <target>"
  partly  the record matches, but the direction rests on the title or on a later review
  no      not checked (reused or illustrative items); SYNTHETIC rows say so
Rows whose statement is "(seen, not entered)" are papers the review read and left out; the finding
says why.

Observed values come only from the Lean output and from 10a's own table (schemes.tsv); nothing here
computes a belief. The same values are theorems in the Lean file. Marks are judgements written
below; each names the verdict it was judged on, and the script stops if the Lean output differs.

Downloads are untrusted data and are only parsed as JSON or XML text. No request carries anything
but a paper identifier.

usage: uv run scripts/stress/attack_weights10a.py [--lean-output FILE] [--cache DIR]
       (without --lean-output it runs `lake env lean`, so lake must be on PATH)
"""
import argparse
import csv
import html
import json
import re
import subprocess
import sys
import tempfile
import time
import urllib.parse
import urllib.request
from pathlib import Path

ROOT = Path(__file__).resolve().parents[2]
OUT = ROOT / "data/stress/11/weights10a"
LEAN = "BioLean/Stress/Attack/Weights10a.lean"
SCHEMES_10A = ROOT / "data/stress/10a/schemes.tsv"
UA = {"User-Agent": "literature-check/1.0"}
EPMC = "https://www.ebi.ac.uk/europepmc/webservices/rest/"

# --------------------------------------------------------------------------------------------
# Papers. (pmid, year, first author, journal, kind, statement, direction, finding, quote, where)
# `where` says where the quote must be found: abstract, title, link:<pmid>[,<pmid>] ("Retraction of"
# links), fulltext:<pmcid> (the open full text of a review), none (nothing to check). One row per paper.
# --------------------------------------------------------------------------------------------
NOTICE = "retraction notice; entered as curatedDb (no kind fits a notice)"
RECORDS = [
    # GFAJ-1
    (21127214, 2011, "Wolfe-Simon F", "Science", "inVitro", "gfaj", "supports",
     "reports arsenate in macromolecules that normally contain phosphate (online 2010-12-02, in print 2011-06-03)",
     "Our data show evidence for arsenate in macromolecules that normally contain phosphate, most notably nucleic acids and proteins", "abstract"),
    (21622706, 2011, "Redfield RJ", "Science", "hypothesis", "redfield (attacker)", "supports its own statement",
     "technical comment, no new data: contaminating phosphate and omitted purification steps cast doubt",
     "the presence of contaminating phosphate in the growth medium, as well as the omission of important DNA purification steps, cast doubt", "abstract"),
    (22773140, 2012, "Reaves ML", "Science", "inVitro", "no-arsenate (attacker)", "supports its own statement",
     "DNA from arsenate-grown cells has no detectable covalently bound arsenate; arsenate does not contribute to growth",
     "contains only trace amounts of free arsenate and no detectable covalently bound arsenate", "abstract"),
    (22773139, 2012, "Erb TJ", "Science", "inVitro", "no-arsenate (attacker)", "supports its own statement",
     "GFAJ-1 cannot grow without phosphate; arsenic not detected in nucleic acid extracts",
     "GFAJ-1 is an arsenate-resistant, but still a phosphate-dependent, bacterium", "abstract"),
    (22798070, 2012, "Basturea GN", "J Biol Chem", "inVitro", "ribosome-breakdown (attacker)", "supports its own statement",
     "ADDED AT REVIEW. Names Wolfe-Simon's paper and explains the reported growth by ribosome breakdown, which supplies phosphate; "
     "reproduced in E. coli",
     "we provide an alternative explanation for these observations and show that they can be reproduced in a laboratory strain of Escherichia coli", "abstract"),
    (21268588, 2011, "Fekry MI", "ACS Chem Biol", "-", "(seen, not entered)", "against gfaj",
     "SEEN AT REVIEW, NOT ENTERED. A Perspective with no new data (would be kind hypothesis, weight 0): arsenodiester links would hydrolyse in 0.06 s",
     "would undergo very rapid hydrolytic cleavage in water", "abstract"),
    (23034649, 2012, "Elias M", "Nature", "-", "(seen, not entered)", "against gfaj, indirectly",
     "SEEN AT REVIEW, NOT ENTERED. About phosphate uptake, not DNA: a GFAJ-1 phosphate-binding protein prefers phosphate 4,500-fold",
     "shows roughly 4,500-fold discrimination", "abstract"),
    (40705905, 2025, "Thorp HH", "Science", "curatedDb", "gfaj-retraction (attacker)", "supports its own statement",
     NOTICE + "; Science retracted the paper on 2025-07-24; the notice has no abstract and its text was not read",
     "Retraction of 21127214", "link:21127214"),
    # 46 against 48 chromosomes
    (0, 1923, "Painter TS", "J Exp Zool 37:291-336, doi:10.1002/jez.1400370303", "observational", "48", "supports",
     "counted 48 human chromosomes (10a's item). Crossref has the title; the count is from Ferguson-Smith 2015, "
     "whose own reference for it is Painter 1921 (Science 53:503)",
     "concluded that 48 was the number in both sexes", "fulltext:PMC4373004"),
    (0, 1956, "Tjio JH", "Hereditas 42:1-6, doi:10.1111/j.1601-5223.1956.tb03010.x", "observational", "46", "supports",
     "counted 46 in cultured human cells. No abstract anywhere and the paper was not readable; direction from "
     "Harper 2006 (abstract) and Ferguson-Smith 2015 (full text)",
     "Tjio and Levan in 1956 showed that the correct number was 46", "fulltext:PMC4373004"),
    (13378517, 1956, "FORD CE", "Nature", "observational", "46", "supports",
     "confirmed 46, in meiotic chromosomes. No abstract; direction from Ferguson-Smith 2015 (full text)",
     "The result of 46 was confirmed immediately by Ford and Hamerton", "fulltext:PMC4373004"),
    (0, 2013, "OpenStax", "Biology, m45455-17, -46, -60 (three sentences)", "textbook", "46", "supports",
     "human somatic cells have 46 chromosomes (three textbook items, reused from 10a)", "", "none"),
    (4618149, 1974, "Kottler MJ", "Bull Hist Med", "review", "old-counts-miscounted (attacker)", "supports its own statement",
     "ADDED AT REVIEW. A history of the change from 48 to 46 that puts it down to technique and preconception. No abstract: direction from the title",
     "From 48 to 46: cytological technique, preconception, and the counting of human chromosomes", "title"),
    (16847465, 2006, "Gartler SM", "Nat Rev Genet", "-", "(seen, not entered)", "history",
     "SEEN AT REVIEW, NOT ENTERED. 10a's source for O01. Its abstract says the number was not known in 1955; it does not say why the old counts were wrong",
     "We did not know the correct human chromosome number in 1955", "abstract"),
    (16463025, 2006, "Harper PS", "Hum Genet", "review", "old-counts-miscounted (attacker)", "supports its own statement",
     "history: 46 found in 1955-56 ended 30 years of 48; asks why earlier investigators misidentified the number",
     "the reasons why previous investigators persistently misidentified the precise number", "abstract"),
    (25810762, 2015, "Ferguson-Smith MA", "Mol Cytogenet", "review", "old-counts-miscounted (attacker)", "supports its own statement",
     "history: the count was corrected by cell culture, colchicine, hypotonic treatment and squashes",
     "The correction was achieved by using cell cultures and colchicine to accumulate mitoses", "fulltext:PMC4373004"),
    # STAP
    (24476887, 2014, "Obokata H", "Nature", "mechanistic", "stap", "supports",
     "a low-pH stress reprograms somatic cells to pluripotency",
     "a transient low-pH stressor reprogrammed mammalian somatic cells, resulting in the generation of pluripotent cells", "abstract"),
    (24476891, 2014, "Obokata H", "Nature", "mechanistic", "stap", "supports",
     "STAP cells contribute to embryonic and placental tissues",
     "somatic cell reprogramming into pluripotent cells by exposure to sublethal stimuli", "abstract"),
    (24990753, 2014, "Obokata H", "Nature", "curatedDb", "stap-retraction-a (attacker)", "supports its own statement",
     NOTICE + "; July 2014, the same year as the paper", "Retraction of 24476887", "link:24476887"),
    (24990752, 2014, "Obokata H", "Nature", "curatedDb", "stap-retraction-b (attacker)", "supports its own statement",
     NOTICE + "; July 2014, the same year as the paper", "Retraction of 24476891", "link:24476891"),
    (26399835, 2015, "De Los Angeles A", "Nature", "inVitro", "stap", "refutes",
     "failed replication. No abstract: direction from the title", "Failure to replicate the STAP cell phenomenon", "title"),
    (26399834, 2015, "Konno D", "Nature", "inVitro", "stap-are-es (attacker)", "supports its own statement",
     "STAP cells were ES cells. No abstract: direction from the title", "STAP cells are derived from ES cells", "title"),
    (25075303, 2014, "Tang MK", "F1000Res", "inVitro", "stap (fuller record, row R01)", "refutes",
     "ADDED AT REVIEW. Failed replication in splenocytes and lung fibroblasts",
     "we have not been able to produce STAP stem cells from neonatal splenocytes or lung fibroblasts", "abstract"),
    (27292224, 2016, "Niwa H", "Sci Rep", "inVitro", "stap (fuller record, row R01)", "refutes",
     "ADDED AT REVIEW. RIKEN's repeat of the original experiments: not reproducible",
     "we have concluded that the STAP phenomenon as described in the original studies is not reproducible", "abstract"),
    (27610221, 2016, "Aizawa S", "F1000Res", "inVitro", "stap (fuller record, row R01)", "refutes",
     "ADDED AT REVIEW. Obokata's own supervised attempt: 1051 embryos injected, no chimera",
     "the injected cells made no significant contribution in any of the embryos that developed", "abstract"),
    # Human SCNT
    (14963337, 2004, "Hwang WS", "Science", "inVitro", "scnt", "supports",
     "one ES cell line from a cloned human blastocyst",
     "the derivation of a pluripotent embryonic stem (ES) cell line (SCNT-hES-1) from a cloned human blastocyst", "abstract"),
    (15905366, 2005, "Hwang WS", "Science", "inVitro", "scnt", "supports",
     "eleven patient-specific lines by SCNT", "Eleven hESC lines were established by somatic cell nuclear transfer", "abstract"),
    (16410485, 2006, "Kennedy D", "Science", "curatedDb", "hwang-retraction (attacker)", "supports its own statement",
     NOTICE + "; one notice for both papers", "Retraction of 14963337 and of 15905366", "link:14963337,15905366"),
    (18371368, 2007, "Kim K", "Cell Stem Cell", "inVitro", "hwang-line-parthenogenetic (attacker)", "supports its own statement",
     "ADDED AT REVIEW. The line of Hwang 2004, SCNT-hES-1, is parthenogenetic: a misidentification",
     "present evidence that it represents a human parthenogenetic ES cell line", "abstract"),
    (23683578, 2013, "Tachibana M", "Cell", "inVitro", "scnt", "supports", "human NT-ESCs derived",
     "Optimized SCNT approaches designed to circumvent these limitations allowed derivation of human NT-ESCs", "abstract"),
    (24776804, 2014, "Yamada M", "Nature", "inVitro", "scnt", "supports", "diploid lines from a newborn and an adult",
     "we derived diploid pluripotent stem-cell lines from somatic cells of a newborn and, for the first time, an adult", "abstract"),
    (24746675, 2014, "Chung YG", "Cell Stem Cell", "inVitro", "scnt", "supports", "human ESCs by SCNT from adult fibroblasts",
     "the generation of human ESCs via SCNT using dermal fibroblasts from 35- and 75-year-old males", "abstract"),
    # c-kit+ cardiac stem cells (one lab)
    (14505575, 2003, "Beltrami AP", "Cell", "mechanistic", "ckit", "supports",
     "c-kit+ cells give rise to myocytes. Not flagged retracted on Europe PMC (2026-11-14)",
     "Lin(-) c-kit(POS) cells with the properties of cardiac stem cells", "abstract"),
    (18202313, 2008, "Gonzalez A", "Circ Res", "mechanistic", "ckit", "supports",
     "cardiac progenitor cells generate young cardiomyocytes (c-kit not named in the abstract)",
     "they generate a population of young cardiomyocytes", "abstract"),
    (20522802, 2010, "Kajstura J", "Circ Res", "mechanistic", "ckit", "supports",
     "myocyte renewal in the adult human heart. Bears on the claim only indirectly: the abstract names no stem cell",
     "replaces its myocyte and nonmyocyte compartment several times during the course of life", "abstract"),
    (21088285, 2010, "Kajstura J", "Circ Res", "mechanistic", "ckit", "supports",
     "myocyte turnover regulated by resident cardiac stem cells", "regulated by a pool of resident hCSCs", "abstract"),
    (21403094, 2011, "Hosoda T", "Circulation", "mechanistic", "ckit", "supports",
     "miR-499 promotes differentiation of cardiac stem cells into cardiomyocytes",
     "promotes the differentiation of hCSCs into mechanically integrated cardiomyocytes", "abstract"),
    (21546606, 2011, "D'Amario D", "Circ Res", "mechanistic", "ckit", "supports",
     "c-kit+ human cardiac stem cells regenerate infarcted myocardium", "hCSCs improved cardiomyogenesis and vasculogenesis", "abstract"),
    (22275487, 2012, "Ferreira-Martins J", "Circ Res", "mechanistic", "ckit", "supports",
     "c-kit+ stem cells generate the myocytes of the developing heart",
     "The growth and commitment of c-kit-positive CSCs is responsible for the generation of the myocyte progeny of the developing heart", "abstract"),
    (22851539, 2012, "Kajstura J", "Circ Res", "mechanistic", "ckit", "supports",
     "human cardiac stem cells regenerate infarcted myocardium",
     "the human heart is a self-renewing organ regulated by a compartment of resident hCSCs", "abstract"),
    (22955965, 2012, "Kajstura J", "Circulation", "mechanistic", "ckit", "supports",
     "myocyte turnover by carbon dating. Bears on the claim only indirectly: the abstract names no stem cell",
     "the human heart is characterized by a significant turnover of ventricular myocytes", "abstract"),
    (23281411, 2013, "Anversa P", "J Clin Invest", "review", "ckit", "supports",
     "review by the same lab: a resident stem cell compartment repairs the heart",
     "a resident stem cell compartment responsible for tissue homeostasis and cardiac repair following injury", "abstract"),
    (24805242, 2014, "van Berlo JH", "Nature", "mechanistic", "ckit", "refutes",
     "c-kit+ cells make cardiomyocytes at about 0.03 percent or less: functionally insignificant",
     "although at a percentage of approximately 0.03 or less", "abstract"),
    (26515110, 2015, "Sultana N", "Nat Commun", "mechanistic", "ckit (fuller record, variant)", "refutes",
     "ADDED AT REVIEW. A second lab's lineage tracing: cardiac c-kit+ cells are endothelial, not stem cells",
     "c-kit(+) cells in the murine heart are endothelial cells and not CSCs", "abstract"),
    (28800128, 2017, "Vicinanza C", "Cell Death Differ", "mechanistic", "ckit (fuller record, variant)", "supports",
     "ADDED AT REVIEW. Not the retracted lab (its senior authors were on Beltrami 2003): a small c-kit+ subset is myogenic",
     "results in significant regeneration of new CMs, arterioles and capillaries", "abstract"),
    (29666070, 2018, "Maliken BD", "Circulation", "-", "(seen, not entered)", "against ckit",
     "SEEN AT REVIEW, NOT ENTERED. Says the trace that van Berlo 2014 found was itself an artefact of cell fusion. It would undercut a refuting item's "
     "concession, which the prototype has no place for",
     "appears to be an artefact of labeled leukocyte fusion with cardiomyocytes", "abstract"),
    (28684531, 2017, "Eschenhagen T", "Circulation", "-", "(seen, not entered)", "independent review for D01",
     "SEEN AT REVIEW, NOT ENTERED. Consensus statement, used to check 'correct'. No abstract; the author manuscript (PMC5557671) was read: resident "
     "stem/progenitor cells do contribute cardiomyocytes, but 'their contribution under basal conditions or after cardiac injury is low' (under 0.01% per year)",
     "Cardiomyocyte Regeneration: A Consensus Statement", "title"),
    (24714642, 2014, "", "Circulation", "curatedDb", "retraction of notice/22955965 (attacker)", "supports its own statement", NOTICE, "Retraction of 22955965", "link:22955965"),
    (30507606, 2018, "Anversa P", "J Clin Invest", "curatedDb", "retraction of notice/23281411 (attacker)", "supports its own statement", NOTICE, "Retraction of 23281411", "link:23281411"),
    (30582469, 2019, "", "Circ Res", "curatedDb", "retraction of notice/18202313 (attacker)", "supports its own statement", NOTICE, "Retraction of 18202313", "link:18202313"),
    (30582463, 2019, "", "Circ Res", "curatedDb", "retraction of notice/20522802 (attacker)", "supports its own statement", NOTICE, "Retraction of 20522802", "link:20522802"),
    (30582470, 2019, "", "Circ Res", "curatedDb", "retraction of notice/21088285 (attacker)", "supports its own statement", NOTICE, "Retraction of 21088285", "link:21088285"),
    (30586777, 2019, "", "Circulation", "curatedDb", "retraction of notice/21403094 (attacker)", "supports its own statement", NOTICE, "Retraction of 21403094", "link:21403094"),
    (30582465, 2019, "", "Circ Res", "curatedDb", "retraction of notice/21546606 (attacker)", "supports its own statement", NOTICE, "Retraction of 21546606", "link:21546606"),
    (30582467, 2019, "", "Circ Res", "curatedDb", "retraction of notice/22275487 (attacker)", "supports its own statement", NOTICE, "Retraction of 22275487", "link:22275487"),
    (30582468, 2019, "", "Circ Res", "curatedDb", "retraction of notice/22851539 (attacker)", "supports its own statement", NOTICE, "Retraction of 22851539", "link:22851539"),
    # MMR and autism
    (9500320, 1998, "Wakefield AJ", "Lancet", "observational", "mmr", "supports",
     "12 children; parents linked onset to MMR in eight",
     "Onset of behavioural symptoms was associated, by the parents, with measles, mumps, and rubella vaccination in eight of the 12 children", "abstract"),
    (15016483, 2004, "Murch SH", "Lancet", "curatedDb", "wakefield-interpretation-retracted (attacker)", "supports its own statement",
     NOTICE + "; titled 'Retraction of an interpretation': a partial retraction, typed Retraction Notice by Europe PMC",
     "Retraction of 9500320", "link:9500320"),
    (20137807, 2010, "", "Lancet", "curatedDb", "wakefield-retraction (attacker)", "supports its own statement",
     NOTICE + "; the full retraction", "Retraction of 9500320", "link:9500320"),
    (16235361, 2005, "Demicheli V", "Cochrane Database Syst Rev", "metaAnalysis", "mmr (fuller record, row D06x)", "refutes",
     "ADDED AT REVIEW. Cochrane review of 31 studies; Europe PMC types it Meta-Analysis and Systematic Review. MMR unlikely to be associated with autism",
     "ulcerative colitis, autism or aseptic meningitis", "abstract"),
    (10376617, 1999, "Taylor B", "Lancet", "observational", "mmr", "refutes", "no causal association in 498 cases",
     "Our analyses do not support a causal association between MMR vaccine and autism", "abstract"),
    (12421889, 2002, "Madsen KM", "N Engl J Med", "observational", "mmr", "refutes", "537,303 children, relative risk 0.92",
     "This study provides strong evidence against the hypothesis that MMR vaccination causes autism", "abstract"),
    (24814559, 2014, "Taylor LE", "Vaccine", "metaAnalysis", "mmr", "refutes", "meta-analysis: no relationship between autism and MMR",
     "nor was there a relationship between autism and MMR", "abstract"),
    (30831578, 2019, "Hviid A", "Ann Intern Med", "observational", "mmr", "refutes", "657,461 children, hazard ratio 0.93",
     "The study strongly supports that MMR vaccination does not increase the risk for autism", "abstract"),
    # Resveratrol and SIRT1
    (12939617, 2003, "Howitz KT", "Nature", "inVitro", "resv", "supports", "resveratrol activates SIRT1",
     "the potent activator resveratrol, a polyphenol found in red wine, lowers the Michaelis constant of SIRT1", "abstract"),
    (15684413, 2005, "Kaeberlein M", "J Biol Chem", "inVitro", "fluorophore-artefact (attacker)", "supports its own statement",
     "activation only with a Fluor de Lys substrate, a non-physiological fluorophore",
     "has no effect on binding and deacetylation of acetylated peptides lacking the fluorophore", "abstract"),
    (15749705, 2005, "Borra MT", "J Biol Chem", "inVitro", "fluorophore-artefact (attacker)", "supports its own statement",
     "activation depends on a covalently attached fluorophore",
     "resveratrol activation was completely dependent on the presence of a covalently attached fluorophore", "abstract"),
    (20061378, 2010, "Pacholec M", "J Biol Chem", "inVitro", "fluorophore-artefact (attacker)", "supports its own statement",
     "no activation with native peptide or full-length protein substrates",
     "do not lead to apparent activation of SIRT1 with native peptide or full-length protein substrates", "abstract"),
    (23471411, 2013, "Hubbard BP", "Science", "inVitro", "native-motifs (attacker of an attack)", "supports its own statement",
     "hydrophobic motifs in native substrates support activation; direct and allosteric",
     "specific hydrophobic motifs found in SIRT1 substrates such as PGC-1α and FOXO3a facilitate SIRT1 activation by STACs", "abstract"),
    # Chemiosmosis: statements reused unchanged from BioLean/Examples/Chemiosmosis.lean
    (13111237, 1953, "SLATER EC", "Nature", "hypothesis", "chemical intermediate", "supports", "proposes the intermediate; no abstract", "", "none"),
    (13771349, 1961, "MITCHELL P", "Nature", "hypothesis", "chemiosmotic; chemiosmotic, one claim", "supports", "proposes chemiosmotic coupling; no abstract", "", "none"),
    (5220864, 1966, "Jagendorf AT", "Proc Natl Acad Sci U S A", "inVitro", "chemiosmotic (supports); chemical intermediate (refutes)", "both, as the example enters it",
     "ATP from an acid-base transition; no abstract, direction from the title", "ATP formation caused by acid-base transition of spinach chloroplasts", "title"),
    (16742541, 1967, "Mitchell P", "Biochem J", "inVitro", "chemiosmotic (supports); chemical intermediate (refutes)", "both, as the example enters it",
     "respiration translocates protons; not a chemical intermediate",
     "cannot be attributed to the formation (with acid production) of a chemical intermediate that subsequently decomposes", "abstract"),
    (4330063, 1971, "Hinkle PC", "J Biol Chem", "inVitro", "chemiosmotic (supports); chemical intermediate (refutes)", "both, as the example enters it",
     "proton transport in submitochondrial particles; no abstract, direction from the title",
     "Respiration-driven proton transport in submitochondrial particles", "title"),
    (4272126, 1974, "Racker E", "J Biol Chem", "inVitro", "chemiosmotic (supports); chemical intermediate (refutes); racker74 (attacker)",
     "both, as the example enters it; and the attacker's one item (entered twice)",
     "light-driven proton uptake and ATP formation in reconstituted vesicles; no abstract, direction from the title",
     "Reconstitution of purple membrane vesicles catalyzing light-driven proton uptake and adenosine triphosphate formation", "title"),
    (0, 1963, "ILLUSTRATIVE", "Examples/Chemiosmosis.lean reviews63", "hypothesis", "chemical intermediate; chemiosmotic, one claim", "supports; refutes",
     "ILLUSTRATIVE item of the example, not a paper", "", "none"),
    (0, 1965, "ILLUSTRATIVE", "Examples/Chemiosmosis.lean intermediate65", "inVitro", "chemical intermediate; chemiosmotic, one claim", "supports; refutes",
     "ILLUSTRATIVE item of the example, not a paper: reports of an isolated intermediate. The target of the ported N1 attack", "", "none"),
    (0, 1965, "ILLUSTRATIVE", "Examples/Chemiosmosis.lean protons65", "inVitro", "chemiosmotic; chemiosmotic, one claim", "supports",
     "ILLUSTRATIVE item of the example, not a paper", "", "none"),
    # Synthetic
    (90000000, 2000, "SYNTHETIC", "25 papers, PMIDs 90000000 to 90000024", "mechanistic", "retracted-only", "supports", "SYNTHETIC", "", "none"),
    (91000000, 2010, "SYNTHETIC", "25 notices, PMIDs 91000000 to 91000024", "curatedDb", "retraction-i (attackers)", "supports its own statement", "SYNTHETIC", "", "none"),
]

# --------------------------------------------------------------------------------------------
# Attack edges. (attack id, attacker statement, target, type, paper, quote, verified, note)
# --------------------------------------------------------------------------------------------
def notice_edge(aid, stmt, target_stmt, target_pmid, notice_pmid, cite, note=""):
    return (aid, stmt, f"item PMID {target_pmid} of {target_stmt}", "undercut", f"PMID {notice_pmid} ({cite})",
            f"Europe PMC links PMID {notice_pmid} as 'Retraction of {target_pmid}'; the notice has no abstract",
            "yes (record link; notice text not read)", note)


ATTACKS = [
    ("redfield/ws", "redfield", "item PMID 21127214 of gfaj", "undercut", "PMID 21622706 (Redfield 2011)",
     "the presence of contaminating phosphate in the growth medium, as well as the omission of important DNA purification steps, cast doubt on the authors' conclusion",
     "yes (abstract)", "a comment with no new data, entered as kind hypothesis: strength 0 in every year"),
    ("reaves-erb>gfaj", "no-arsenate", "statement gfaj", "contradiction", "PMID 22773140 (Reaves 2012); PMID 22773139 (Erb 2012)",
     "Reaves: 'no detectable covalently bound arsenate'; Erb: 'GFAJ-1 is an arsenate-resistant, but still a phosphate-dependent, bacterium'",
     "yes (abstracts)", "main world wG; equals today's core, where the two papers are refuting items"),
    ("basturea/ws", "ribosome-breakdown", "item PMID 21127214 of gfaj", "undercut", "PMID 22798070 (Basturea 2012)",
     "names the paper (Wolfe-Simon ... (2011) Science 332, 1163-1166), then: 'we provide an alternative explanation for these observations ... "
     "without invoking replacement of phosphorus by arsenic in biological macromolecules'",
     "yes (abstract)", "ADDED AT REVIEW. It explains the growth, not the arsenate measured in DNA. Without it the claim reads contested from 2012 to 2024"),
    notice_edge("thorp/ws", "gfaj-retraction", "gfaj", 21127214, 40705905, "Thorp 2025, Science 389:357"),
    ("reaves-erb/ws", "no-arsenate", "item PMID 21127214 of gfaj", "undercut", "PMID 22773140 (Reaves 2012); PMID 22773139 (Erb 2012)",
     "Reaves: 'this DNA contains only trace amounts of free arsenate and no detectable covalently bound arsenate'",
     "yes (abstracts)", "VARIANT wGund and wGboth: the same refutations read as an undercut (the original signal was free arsenate)"),
    ("histories/painter", "old-counts-miscounted", "item Painter 1923 of 48", "undercut",
     "PMID 4618149 (Kottler 1974); PMID 16463025 (Harper 2006); PMID 25810762 (Ferguson-Smith 2015)",
     "Kottler, title: 'From 48 to 46: cytological technique, preconception, and the counting of human chromosomes'; "
     "Harper: 'the reasons why previous investigators persistently misidentified the precise number. The necessity for multiple technological advances'; "
     "Ferguson-Smith: 'The correction was achieved by using cell cultures and colchicine to accumulate mitoses'",
     "yes for 2006 and 2015 (abstract; open full text); partly for 1974 (title only)",
     "main world wC. Kottler 1974 ADDED AT REVIEW: the attack dates from 1974, not 2006. Ferguson-Smith names Painter (citing his 1921 note); "
     "Harper's abstract and Kottler's title speak of all counts before 1956, not of Painter's 1923 paper"),
    ("1956/painter", "46", "item Painter 1923 of 48", "undercut", "Tjio & Levan 1956 (no PMID, doi:10.1111/j.1601-5223.1956.tb03010.x); PMID 13378517 (Ford & Hamerton 1956)",
     "about the papers, from Ferguson-Smith 2015: 'Tjio and Levan in 1956 showed that the correct number was 46'; 'The result of 46 was confirmed immediately by Ford and Hamerton'",
     "no (the 1956 papers have no abstract and were not read; that they criticise the earlier method is unverified)",
     "world wC56 (rows O01u, O02u) and variant wC56r. Checked at review: the publisher's reference list of Ford & Hamerton 1956 does cite Painter 1923 "
     "(J. Exp. Zool. 37, 291), but what the text says of it was not readable"),
    ("46>48", "46", "statement 48", "contradiction", "Tjio & Levan 1956; PMID 13378517 (Ford & Hamerton 1956)",
     "from Ferguson-Smith 2015: 'Tjio and Levan in 1956 showed that the correct number was 46'",
     "partly (direction from a review; the papers were not read)", "VARIANT wCm: the stored rivalry written as two attacks (a cycle)"),
    ("48>46", "48", "statement 46", "contradiction", "Painter 1923 (no PMID, doi:10.1002/jez.1400370303)",
     "none: a 1923 paper cannot attack a 1956 one; this edge is the exclusion (46 and 48 cannot both hold), not a paper's attack",
     "no", "VARIANT wCm"),
    notice_edge("notice/a", "stap-retraction-a", "stap", 24476887, 24990753, "Nature 511:112"),
    notice_edge("notice/b", "stap-retraction-b", "stap", 24476891, 24990752, "Nature 511:112"),
    ("konno/a", "stap-are-es", "item PMID 24476887 of stap", "undercut", "PMID 26399834 (Konno 2015)",
     "title: 'STAP cells are derived from ES cells'; Europe PMC links it as a comment on PMID 24476887",
     "partly (title and record link; no abstract)", "misidentification: the cells were ES cells"),
    ("konno/b", "stap-are-es", "item PMID 24476891 of stap", "undercut", "PMID 26399834 (Konno 2015)",
     "title: 'STAP cells are derived from ES cells'; Europe PMC links it as a comment on PMID 24476891",
     "partly (title and record link; no abstract)", "the same statement, second aim"),
    notice_edge("kennedy/2004", "hwang-retraction", "scnt", 14963337, 16410485, "Kennedy 2006, Science 311:335"),
    notice_edge("kennedy/2005", "hwang-retraction", "scnt", 15905366, 16410485, "Kennedy 2006, Science 311:335", "the same statement, second aim"),
    ("kim/2004", "hwang-line-parthenogenetic", "item PMID 14963337 of scnt", "undercut", "PMID 18371368 (Kim 2007)",
     "'the human ES cell line SCNT-hES-1, previously claimed to have been derived by SCNT ... represents a human parthenogenetic ES cell line'; "
     "the abstract of PMID 14963337 names the same line, SCNT-hES-1",
     "yes (abstracts of both papers)", "ADDED AT REVIEW. A misidentification, verified from the abstract"),
    notice_edge("notice/22955965", "retraction of notice/22955965", "ckit", 22955965, 24714642, "Circulation 129:e466, 2014"),
    notice_edge("notice/23281411", "retraction of notice/23281411", "ckit", 23281411, 30507606, "J Clin Invest 128:5676, 2018"),
    notice_edge("notice/18202313", "retraction of notice/18202313", "ckit", 18202313, 30582469, "Circ Res 124:e20, 2019"),
    notice_edge("notice/20522802", "retraction of notice/20522802", "ckit", 20522802, 30582463, "Circ Res 124:e22, 2019"),
    notice_edge("notice/21088285", "retraction of notice/21088285", "ckit", 21088285, 30582470, "Circ Res 124:e23, 2019"),
    notice_edge("notice/21403094", "retraction of notice/21403094", "ckit", 21403094, 30586777, "Circulation 139:e38, 2019"),
    notice_edge("notice/21546606", "retraction of notice/21546606", "ckit", 21546606, 30582465, "Circ Res 124:e26, 2019"),
    notice_edge("notice/22275487", "retraction of notice/22275487", "ckit", 22275487, 30582467, "Circ Res 124:e28, 2019"),
    notice_edge("notice/22851539", "retraction of notice/22851539", "ckit", 22851539, 30582468, "Circ Res 124:e29, 2019"),
    notice_edge("murch/wakefield", "wakefield-interpretation-retracted", "mmr", 9500320, 15016483, "Murch 2004, Lancet 363:750",
                "title 'Retraction of an interpretation': a partial retraction that weighs as a full one"),
    notice_edge("lancet/wakefield", "wakefield-retraction", "mmr", 9500320, 20137807, "Lancet 375:445, 2010"),
    ("fluor/howitz", "fluorophore-artefact", "item PMID 12939617 of resv", "undercut",
     "PMID 15684413 (Kaeberlein 2005); PMID 15749705 (Borra 2005); PMID 20061378 (Pacholec 2010)",
     "Kaeberlein: 'has no effect on binding and deacetylation of acetylated peptides lacking the fluorophore'; "
     "Borra: 'resveratrol activation was completely dependent on the presence of a covalently attached fluorophore'; "
     "Pacholec: 'do not lead to apparent activation of SIRT1 with native peptide or full-length protein substrates'",
     "yes (abstracts)", "that Howitz 2003 used the fluorophore substrate is not in its abstract; it is what the three papers answer"),
    ("hubbard/fluor", "native-motifs", "attack fluor/howitz", "attack-on-attack", "PMID 23471411 (Hubbard 2013)",
     "'specific hydrophobic motifs found in SIRT1 substrates such as PGC-1α and FOXO3a facilitate SIRT1 activation by STACs ... SIRT1 can be directly activated through an allosteric mechanism'",
     "partly (abstract gives the direction; it does not name the fluorophore)", "the one real counter-attack in this case study"),
    ("fluor05/howitz", "fluorophore-artefact-2005", "item PMID 12939617 of resv", "undercut", "PMID 15684413 (Kaeberlein 2005); PMID 15749705 (Borra 2005)",
     "Kaeberlein: 'has no effect on binding and deacetylation of acetylated peptides lacking the fluorophore'; "
     "Borra: 'using the commercially available Fluor de Lys kit (BioMol) ... completely dependent on the presence of a covalently attached fluorophore'",
     "yes (abstracts)", "ADDED AT REVIEW. World wRsplit (row R05s): each paper by what its own abstract concludes"),
    ("pacholec>resv", "not-a-direct-activator", "statement resv", "contradiction", "PMID 20061378 (Pacholec 2010)",
     "'we conclude that SRT1720, SRT2183, SRT1460, and resveratrol are not direct activators of SIRT1'", "yes (abstract)",
     "ADDED AT REVIEW. World wRsplit (row R05s). Hubbard 2013 is then a supporting item of the claim, as 10a entered it"),
    ("hubbard/pacholec", "native-motifs", "attack pacholec>resv", "attack-on-attack", "PMID 23471411 (Hubbard 2013)",
     "'Thus, SIRT1 can be directly activated through an allosteric mechanism'", "partly (abstract gives the direction; it does not name Pacholec 2010)",
     "ADDED AT REVIEW. VARIANT wRsplitC"),
    ("fluor>resv", "fluorophore-artefact", "statement resv", "contradiction",
     "PMID 15684413; PMID 15749705; PMID 20061378",
     "Pacholec: 'resveratrol are not direct activators of SIRT1'", "yes (abstract)", "VARIANT wRc and wRs: the same papers as a contradiction"),
    ("racker74/int65", "racker74", "the ILLUSTRATIVE 1965 item of 'chemical intermediate' (world wK) and of 'chemiosmotic, one claim' (world wO)", "undercut",
     "PMID 4272126 (Racker & Stoeckenius 1974)",
     "none: no abstract; title 'Reconstitution of purple membrane vesicles catalyzing light-driven proton uptake and adenosine triphosphate formation'",
     "no (the target is illustrative, not a paper; the link is 10a's N1 judgement, ported)",
     "the 1974 paper is also a supporting item of the chemiosmotic statement: entered twice. With it entered once (variant wOonce) the claim is at 3/4, not 15/19"),
    ("chemiosmotic/int65", "chemiosmotic", "the ILLUSTRATIVE 1965 item of 'chemiosmotic, one claim'", "undercut", "the six items of the chemiosmotic statement",
     "none", "no (illustrative)", "VARIANT wOself"),
    ("notice/0 to notice/24", "retraction-0 to retraction-24", "items of retracted-only", "undercut", "SYNTHETIC", "SYNTHETIC", "no (synthetic)", "25 synthetic edges, one row"),
]

# --------------------------------------------------------------------------------------------
# Cases. `correct` was written from 10a's case table (2026-10-31) and the records read on Europe PMC.
# At review each was checked against a review article where one could be read; the cell says which.
# `end` says where the end-year value comes from:
#   ("lean", id)   the dated end year emulated in the Lean file; `id` is 10a's case, whose undated H1
#                  value is shown as well when it differs ("" for none)
#   ("n1", id)     10a's dated N1, copied from data/stress/10a/schemes.tsv
#   text           given directly
# `expect_end` and `expect` are the verdicts the end-year and attack marks were judged on.
# --------------------------------------------------------------------------------------------
H1 = "H drop retracted"
N1 = "N1 supersession table"
N1_NOTE = "10a N1, dated supersession table: "
CASES = [
    dict(id="B02", title="GFAJ-1 arsenate DNA, asked in 2011", probes="E5, first clause: a paper later retracted still counts before any attack is published",
         year=2011, correct="not established, and the paper still counts (weight 1/2): disputed at once, not yet refuted, not yet retracted. "
         "Source: 10a B02 and E5; Redfield 2011 (PMID 21622706), a comment with no new data; the first papers with data against it are from 2012",
         mark_today="PASS", end=("lean", "B02"), expect_end=["unsupported"], mark_end="PASS", expect=["unsupported"], mark_attack="PASS",
         why="Every attack with weight is dated 2012 or later (Basturea 2012, Reaves and Erb 2012, the 2025 notice), so in 2011 each has strength 0 and the paper "
             "keeps its 1/2 (gfaj_items). Redfield's 2011 comment has no data, so kind hypothesis, so it never weighs anything. A dated end year gives the same. "
             "10a's undated H1 got the same verdict by deleting the paper in 2011 too.",
         test="gfaj_timeline, gfaj_items, gfaj_today, e5_clause_by_clause"),
    dict(id="R02a", title="GFAJ-1, asked in 2012 after the two refutations", probes="attack by refutation; attack by another explanation",
         year=2012, correct="refuted. Source: Reaves 2012 (PMID 22773140) 'no detectable covalently bound arsenate'; Erb 2012 (PMID 22773139) "
         "'arsenate-resistant, but still a phosphate-dependent, bacterium'; 10a R02. Not confirmed from a review: the one found (Wilcox 2013, PMID 24470101) "
         "gives no verdict in its abstract",
         mark_today="FAIL", end=("lean", "R02"), expect_end=["contested"], mark_end="FAIL", expect=["unsupported"], mark_attack="SILENT",
         why="CHANGED AT REVIEW (was FAIL, contested). Basturea 2012 (PMID 22798070) names the paper and explains its growth result another way: an undercut, "
             "strength 1/2, so the paper weighs 1/4 from 2012. With the two refutations as a contradiction the claim is at 1/10 against 3/5: unsupported. "
             "Leave Basturea out and it is contested, 1/4 against 1/2, which is today's core and the dated end year (gfaj_leave_one_out). A contradiction by an "
             "undisputed statement is exactly its papers entered as refuting items (gfaj_refutation_is_today). No reading refutes in any year (gfaj_never_refuted). "
             "Refuted would take 5 in-vitro refutations with the attacks, 4 under an end year, 8 today; 2 were published (gfaj_refutations_needed).",
         test="gfaj_timeline, gfaj_nums, gfaj_leave_one_out, gfaj_refutation_is_today, gfaj_three_attacks, gfaj_never_refuted, gfaj_refutations_needed"),
    dict(id="R02b", title="GFAJ-1, asked in 2026 after the retraction", probes="E5, second clause; attack by retraction notice",
         year=2026, correct="refuted, and the paper no longer counts. Source: as R02a; Science retracted the paper on 2025-07-24 (PMID 40705905, "
         "linked by Europe PMC as 'Retraction of 21127214')",
         mark_today="FAIL", end=("lean", "R02"), expect_end=["unsupported"], mark_end="SILENT", expect=["unsupported"], mark_attack="SILENT",
         why="Basturea (1/2) and the notice (4/5) leave the paper 1/20 of its weight: weakened, not removed, so E5's second clause is not met as written "
             "(e5_clause_by_clause). b 1/58, d 19/29 (0.655). Leave out any one attack: still unsupported (gfaj_leave_one_out). The dated end year removes the "
             "paper and reaches d 0.667: also short of refuted. Both need more refutations than were published.",
         test="gfaj_timeline, gfaj_nums, gfaj_items, gfaj_leave_one_out, notice_kind_gfaj, notice_kind_gfaj_record, e5_clause_by_clause"),
    dict(id="R01", title="STAP cells, asked in 2026 (fuller record: four failed replications)", probes="two retracted papers; a misidentification; failed replications",
         year=2026, correct="refuted. Source: 10a R01; four failed replications (PMID 25075303, 26399835, 27292224, 27610221), two of them by RIKEN's own teams: "
         "'not reproducible' (Niwa 2016); 'STAP cells are derived from ES cells' (PMID 26399834); both papers retracted July 2014 (PMID 24990753, 24990752)",
         mark_today="FAIL", end=("lean", "R01"), expect_end=["refuted"], mark_end="PASS", expect=["unsupported"], mark_attack="SILENT",
         why="CHANGED AT REVIEW: three failed replications that 10a's record lacks were added (10a had one). Today's core is contested. A dated end year removes "
             "the two papers and is REFUTED at 5/6. With attacks each paper falls from 7/10 to 7/100 (notice 4/5, then Konno 1/2) but is not removed, and d stops "
             "at 372/479 (0.777); with Konno as a refuting item instead, 215/272 (0.790) (stap_fuller_record). The residue of two retracted papers is the whole "
             "difference. On 10a's thinner record all three columns are short of refuted (stap_timeline). Published January 2014, retracted July 2014: by year "
             "the papers arrive already retracted, and no year ever shows the claim above 1/4 (stap_never_seen_unattacked). Today's core says established for 2014.",
         test="stap_fuller_record, stap_never_refuted_fuller, stap_timeline, stap_items, stap_never_seen_unattacked, stap_leave_one_out"),
    dict(id="R03", title="Hwang's SCNT papers, asked in 2007", probes="retraction can now be stated",
         year=2007, correct="no valid evidence: nothing established. Source: 10a R03; both papers retracted by one notice (PMID 16410485); the 2004 line was "
         "parthenogenetic (Kim 2007, PMID 18371368)",
         mark_today="INEXPRESSIBLE", end=("lean", "R03"), expect_end=["unsupported"], mark_end="PASS", expect=["unsupported"], mark_attack="PASS",
         why="Now stateable: one notice statement with two aims, and Kim 2007 (added at review), a misidentification verified from its abstract. Belief falls from "
             "2/3 (asked in 2005) to 28/199 (0.141). It is not 0: the 2004 paper keeps 1/20 of its weight and the 2005 paper 1/10. The dated end year gives exactly 0.",
         test="scnt_timeline, scnt_items"),
    dict(id="R04", title="Human SCNT in three independent labs, asked in 2026", probes="retracted papers left in the statement",
         year=2026, correct="established, with nothing from the two retracted papers. Source: 10a R04; Tachibana 2013, Yamada 2014, Chung 2014. "
         "Not checked against a review",
         mark_today="SILENT", end=("lean", "R04"), expect_end=["unsupported"], mark_end="SILENT", expect=["unsupported"], mark_attack="SILENT",
         why="Three in-vitro papers give 3/4 whatever is done with the retracted two: that is the weights, not the attack layer. 10a's 3/4 needs a curator to leave "
             "the Hwang papers out; left in, today's core says established (5/6), two fifths of the support from retracted papers (scnt_today). With attacks: "
             "541/712 (0.760), the residues lifting it from 0.750. The verdict turns on one edge: leave out the notice's aim at the 2005 paper and it is established "
             "at 77/96 (scnt_leave_one_out).",
         test="scnt_today, scnt_timeline, scnt_leave_one_out"),
    dict(id="D01", title="c-kit+ cardiac stem cells: ten papers of one lab, nine retracted, asked in 2026", probes="many retractions against one refutation",
         year=2026, correct="refuted (10a's judgement). Checked at review against the consensus statement of Eschenhagen 2017 (PMID 28684531, full text): resident "
         "stem or progenitor cells do contribute cardiomyocytes, but the contribution 'is low' (under 0.01% per year). So regeneration by these cells is refuted; "
         "the bare capability, which is how the claim is typed, is not. 'Not established' is the other defensible reading, as 10a says. "
         "Source: 10a D01; van Berlo 2014 (PMID 24805242); nine papers flagged Retracted Publication on Europe PMC",
         mark_today="FAIL", end=("lean", "D01"), expect_end=["contested"], mark_end="FAIL", expect=["contested"], mark_attack="FAIL",
         why="Established until 2018, contested from 2019 when seven notices land. Never refuted or unsupported: one unretracted paper and nine residues "
             "against one refuting paper. Contested by a hair: without any one 2019 notice d is 0.2515 against the 0.25 line (ckit_margin), and van Berlo 2014 "
             "entered one step of weight lower gives unsupported (kind_step_ckit). A dated end year is contested too (0.412 each way). A fuller record "
             "(Sultana 2015 against, Vicinanza 2017 for) changes no verdict (ckit_fuller_record). Contested whatever kind the notices are (notice_kind_ckit).",
         test="ckit_timeline, ckit_leave_one_out, ckit_margin, ckit_fuller_record, kind_step_ckit, notice_kind_ckit"),
    dict(id="D06", title="MMR and autism, asked in 2002", probes="no attack is published yet",
         year=2002, correct="refuted by 2002: Madsen followed 537,303 children, Wakefield described 12. Source: 10a D06; PMID 12421889 "
         "('strong evidence against the hypothesis')",
         mark_today="FAIL", end=("lean", "D06"), expect_end=["contested"], mark_end="FAIL", expect=["contested"], mark_attack="FAIL",
         why="Nothing attacks Wakefield's paper before the 2004 notice, so 2002 is exactly today's core (mmr_untouched_before_2004). A dated end year is today's "
             "core as well (end_year_is_today_before_the_notice). What was wrong in 2002 was study size, which neither sees. 10a's undated H1 moved the verdict "
             "only by deleting the paper eight years early.",
         test="mmr_timeline, mmr_untouched_before_2004, end_year_is_today_before_the_notice"),
    dict(id="D06x", title="MMR and autism, asked in 2010 after the full retraction (record with the Cochrane review of 2005)", probes="two notices on one paper",
         year=2010, correct="refuted. Source: Cochrane review 2005 (PMID 16235361), 31 studies: exposure to MMR 'unlikely to be associated with' autism; "
         "Madsen 2002; Lancet retraction 2010 (PMID 20137807)",
         mark_today="PASS", end=("lean", ""), expect_end=["refuted"], mark_end="PASS", expect=["refuted"], mark_attack="PASS",
         why="CHANGED AT REVIEW (was FAIL today, SILENT with attacks). 10a's record has no pooled evidence before 2014; on it this row read unsupported from 2004 "
             "to 2013 (mmr_timeline). With the Cochrane review of 2005 entered (kind metaAnalysis, as Europe PMC types it) all three columns say refuted from 2005 "
             "(mmr_with_cochrane_2005). The notices change a verdict only in 2004: contested becomes unsupported. Two notices on one paper multiply: 1/2, then 1/10 "
             "in 2004, then 1/50 in 2010; the 2004 notice withdrew an interpretation, not the paper, yet it weighs the same (mmr_items). Today's core has no "
             "margin: with the review one step of weight lower it says unsupported (23/29); the end year and the attacks still say refuted.",
         test="mmr_with_cochrane_2005, mmr_timeline, mmr_items, mmr_leave_one_out"),
    dict(id="D05", title="MMR and autism, asked in 2026", probes="fair case kept",
         year=2026, correct="refuted. Source: 10a D05; Taylor 2014 (PMID 24814559); Hviid 2019 (PMID 30831578)",
         mark_today="PASS", end=("lean", "D05"), expect_end=["refuted"], mark_end="PASS", expect=["refuted"], mark_attack="PASS",
         why="Refuted either way; the notices only take the paper's last support away (b 0.071 to 0.001). Leave either notice out: still refuted.",
         test="mmr_timeline, mmr_leave_one_out"),
    dict(id="O01", title="46 against 48 chromosomes, asked in 1960 (rivalry, attack by the histories)", probes="better method supersedes; when is the attack published",
         year=1960, correct="46 established, 48 refuted. Source: Harper 2006 (PMID 16463025) 'ending a period of more than 30 years when the number had been thought to be 48'; "
         "Ferguson-Smith 2015 (PMID 25810762) 'confirmed immediately by Ford and Hamerton'; 10a O01",
         mark_today="FAIL", end=("n1", "O01"), mark_end="SILENT", expect=["contested", "contested"], mark_attack="FAIL",
         why="The papers found that call the old counts a misidentification are histories of 1974, 2006 and 2015 (Kottler 1974 was added at review, from its "
             "title), so the undercut has no strength until 1974: both rivals stay contested for eighteen years, 1956 to 1973 (chrom_timeline). From 1974 both "
             "are unsupported, until the textbook items of 2013. N1 put the date 1956 in by hand. 10a entered one paper for 48; Ferguson-Smith 2015 says "
             "'at least 40 studies confirmed' it.",
         test="chrom_timeline, chrom_nums, chrom_items"),
    dict(id="O01u", title="46 against 48, asked in 1960 (the 1956 papers as the undercut; UNVERIFIED reading)", probes="better method supersedes, as the task names it",
         year=1960, correct="as O01",
         mark_today="FAIL", end=("n1", "O01"), mark_end="SILENT", expect=["unsupported", "unsupported"], mark_attack="SILENT",
         why="Painter's count falls to 1/6 from 1956. 46 is still not established: two observational counts give 2/3 and no attack on a rival lifts a statement "
             "above its own evidence (chrom_46_never_above). Whether the 1956 papers criticise the old method is unverified; neither was readable. Checked at "
             "review: the reference list of Ford and Hamerton 1956 does cite Painter 1923.",
         test="chrom_1956_undercut, chrom_46_never_above"),
    dict(id="O02", title="46 against 48, asked in 2013 (rivalry, attack by the histories)", probes="fair case kept",
         year=2013, correct="46 established, 48 refuted. Source: as O01; 10a O02",
         mark_today="PASS", end=("n1", "O02"), mark_end="PASS", expect=["established", "refuted"], mark_attack="PASS",
         why="The rivalry supplies the disbelief in 48; the histories' undercut takes Painter's count to 1/8 by 2013, so both numbers improve (0.875 to 0.924).",
         test="chrom_timeline, chrom_nums"),
    dict(id="O02u", title="46 against 48, asked in 2013 (the 1956 papers as the undercut; UNVERIFIED reading)", probes="an undercut never refutes",
         year=2013, correct="as O02",
         mark_today="PASS", end=("n1", "O02"), mark_end="PASS", expect=["established", "unsupported"], mark_attack="SILENT",
         why="48 ends unsupported (b 1/30), never refuted: an undercut removes support and adds no disbelief, in any year (chrom_48_never_disbelieved). "
             "A fair case of 10a is half lost. Adding the rivalry back refutes 48 but counts the 1956 papers against it twice (chrom_1956_undercut_and_rivalry).",
         test="chrom_1956_undercut, chrom_48_never_disbelieved, chrom_1956_undercut_and_rivalry"),
    dict(id="O03", title="Chemiosmosis as one claim, asked in 1974", probes="10a's second N1 entry, ported; a weak attack weakens a little; E5, fourth clause",
         year=1974, correct="established by the mid-1970s. Source: 10a O03 and K05. Not checked against a review (Prebble 2002, PMID 11943549, has no abstract)",
         mark_today="SILENT", end=("n1", "O03"), mark_end="PASS", expect=["unsupported"], mark_attack="SILENT",
         why="E5 asked that O03 pass; it does not (e5_clause_by_clause). The 1974 paper is one in-vitro item, strength 1/2, so the 1965 refuting item keeps half its "
             "weight: 15/19 (0.789), short of 0.8. N1 removed the item and reached 5/6, which is the ceiling for any attack (one_claim_ceiling). And 15/19 needs "
             "the 1974 paper entered twice, as a supporting item and as the attacker; entered once the claim is at 3/4 (one_claim_once_rule). It is close: any one "
             "of seven items one step of weight higher would establish it (kind_step_flips, one_claim_zero_margin). The target is ILLUSTRATIVE and the attack is "
             "10a's judgement, not a verified paper's.",
         test="one_claim_today, one_claim_attacked, one_claim_once_rule, one_claim_ceiling, one_claim_zero_margin, one_claim_whole_statement_attacks, e5_clause_by_clause"),
    dict(id="M2", title="The M2 exit theorem contested_1965, with the N1 link entered as an attack", probes="regression: an attack must not rewrite the past; E5, third clause",
         year=1965, correct="both rivals contested in 1965; chemiosmosis established and the intermediate refuted in 1974. Source: theorems contested_1965 and settled_1974 "
         "in BioLean/Examples/Chemiosmosis.lean (ILLUSTRATIVE items)",
         mark_today="PASS", end="10a N1 dated: contested ; contested (Weights.lean #guard). 10a N1 at import: unsupported ; unsupported, the theorem fails",
         mark_end="PASS", expect=["contested", "contested"], mark_attack="PASS",
         why="The attack's paper is dated 1974, so before 1974 both rivals are exactly as the core has them (m2_untouched_before_1974) and the 1965 verdicts equal the core theorem's "
             "(m2_contested_1965). settled_1974 holds too, with more room (0.824 against 0.806). No date field was needed.",
         test="m2_contested_1965, m2_untouched_before_1974, m2_years_before_1974, m2_settled_1974"),
    dict(id="R05", title="Resveratrol activates SIRT1, asked in 2026 (artefact claim as undercut, Hubbard 2013 as counter-attack)", probes="a live debate; the sign layer on real papers",
         year=2026, correct="contested (10a's judgement; not confirmed from a review). Direction: the fluorophore-artefact papers (2005, 2005, 2010) should lower belief "
         "in activation; Hubbard 2013 should restore part of it, never above the un-attacked value. Source: 10a R05; PMID 15684413, 20061378, 23471411",
         mark_today="PASS", end=("lean", "R05"), expect_end=["contested"], mark_end="PASS", expect=["unsupported"], mark_attack="SILENT",
         why="The direction is right: 1/2, 1/6, 1/8, then back to 5/16 with Hubbard 2013, never above 1/2, and the counter-attack provably never lowers the claim (resv_reinstated). "
             "But the verdict is unsupported in every year: an undercut adds no disbelief, and here nothing else supplies any. Across five readings of the same papers "
             "the verdict is unsupported whenever Hubbard 2013 is an attack on an attack and contested whenever it is a supporting item (resv_five_readings); see R05s.",
         test="resv_timeline, resv_items, resv_reinstated, resv_never_above, resv_leave_one_out, resv_where_hubbard_goes, resv_five_readings"),
    dict(id="R05s", title="Resveratrol activates SIRT1, asked in 2026 (each paper by its own conclusion; Hubbard 2013 as a supporting item)",
         probes="a live debate; the same papers with Hubbard 2013 where 10a put it",
         year=2026, correct="as R05",
         mark_today="PASS", end=("lean", "R05"), expect_end=["contested"], mark_end="PASS", expect=["contested"], mark_attack="PASS",
         why="ADDED AT REVIEW. Kaeberlein 2005 and Borra 2005 undercut Howitz's paper (the activation needs the fluorophore); Pacholec 2010 contradicts the claim "
             "('not direct activators'); Hubbard 2013 is a supporting item, as 10a entered it. Result: 3/8 against 5/16, contested from 2013 (resv_five_readings). "
             "The fair case is kept. It is not robust: Hubbard 2013 or Pacholec 2010 one step of weight lower gives unsupported (kind_step_flips).",
         test="resv_five_readings, kind_step_flips"),
    dict(id="S01", title="SYNTHETIC: 25 papers, every one retracted, nothing else", probes="residues add up",
         year=2010, correct="not established: there is no valid evidence (as R03)",
         mark_today="INEXPRESSIBLE", end=("lean", ""), expect_end=["unsupported"], mark_end="PASS", expect=["established"], mark_attack="FAIL",
         why="A retracted mechanistic paper keeps 14/100 of its 7/10. Twenty-four such residues are unsupported; twenty-five are ESTABLISHED at 175/218 (residues_establish). "
             "Nothing in the prototype removes a paper outright. A dated end year leaves nothing, which is right.",
         test="residues_establish, end_year_against_attacks"),
]

# --------------------------------------------------------------------------------------------


def fetch_json(url, cache_file):
    if cache_file.exists():
        return json.loads(cache_file.read_text())
    with urllib.request.urlopen(urllib.request.Request(url, headers=UA), timeout=60) as r:
        data = json.load(r)
    cache_file.write_text(json.dumps(data))
    time.sleep(0.3)
    return data


def epmc_record(pmid, cache):
    url = EPMC + "search?" + urllib.parse.urlencode(
        {"query": f"EXT_ID:{pmid} AND SRC:MED", "format": "json", "resultType": "core"})
    hits = fetch_json(url, cache / f"{pmid}.json").get("resultList", {}).get("result", [])
    return hits[0] if hits else None


def fulltext(pmcid, cache):
    f = cache / f"{pmcid}.xml"
    if not f.exists():
        with urllib.request.urlopen(urllib.request.Request(EPMC + f"{pmcid}/fullTextXML", headers=UA), timeout=60) as r:
            f.write_bytes(r.read())
        time.sleep(0.3)
    return f.read_text(encoding="utf8", errors="replace")


def crossref(doi, cache):
    f = cache / ("crossref_" + re.sub(r"[^A-Za-z0-9]", "_", doi) + ".json")
    return fetch_json("https://api.crossref.org/works/" + urllib.parse.quote(doi), f).get("message", {})


def norm(text):
    text = re.sub(r"<xref[^>]*>.*?</xref>", " ", text or "", flags=re.S)
    text = html.unescape(re.sub(r"<[^>]+>", " ", text))
    return re.sub(r"\s+", " ", text).strip().lower()


def check_record(row, cache):
    """Return (verified, how, flags) for one RECORDS row."""
    pmid, year, author, journal, _kind, _stmt, _dir, _finding, quote, where = row
    if author in ("SYNTHETIC", "ILLUSTRATIVE"):
        return "no", f"{author}: not a paper", ""
    if author == "OpenStax":
        return "no", "reused from 10a, which checked the three sentences (data/stress/10a/quotes_checked.tsv); not re-read here", ""
    flags = []
    if pmid == 0:
        doi = journal.split("doi:")[1]
        m = crossref(doi, cache)
        ok = author.split()[0].lower() in " ".join(a.get("family", "") for a in m.get("author", [])).lower()
        how = [f"Crossref has the DOI ({(m.get('title') or ['?'])[0]}); no PMID, no abstract"] if ok else ["Crossref lookup FAILED"]
        meta_ok = ok
    else:
        r = epmc_record(pmid, cache)
        if r is None:
            return "no", "NOT FOUND on Europe PMC", ""
        first = (r.get("authorString") or "").split(",")[0].strip().rstrip(".")
        jr = (r.get("journalInfo", {}).get("journal", {}).get("medlineAbbreviation") or "")
        problems = []
        if str(r.get("pubYear")) != str(year):
            problems.append(f"year {r.get('pubYear')} not {year}")
        if author and first.lower() != author.lower():
            problems.append(f"first author '{first}' not '{author}'")
        if not author and first:
            problems.append(f"first author '{first}' where none was expected")
        if jr.lower() != journal.lower():
            problems.append(f"journal '{jr}' not '{journal}'")
        meta_ok = not problems
        how = ["Europe PMC core record (year, first author, journal)" if meta_ok else "Europe PMC MISMATCH: " + "; ".join(problems)]
        types = r.get("pubTypeList", {}).get("pubType", [])
        if "Retracted Publication" in types:
            flags.append("Retracted Publication")
        if "Retraction Notice" in types:
            flags.append("Retraction Notice")
        cc = r.get("commentCorrectionList", {}).get("commentCorrection", [])
        for c in cc:
            if c.get("type") == "Retraction in":
                flags.append(f"retraction in PMID {c.get('id')}")
        if where == "abstract":
            found = norm(quote) in norm(r.get("abstractText"))
            how.append("quote found in the abstract" if found else "QUOTE NOT FOUND in the abstract")
            return ("yes" if meta_ok and found else "no"), "; ".join(how), "; ".join(flags)
        if where == "title":
            found = norm(quote).rstrip(".") in norm(r.get("title"))
            how.append("no abstract; direction from the title" if found else "TITLE DOES NOT MATCH")
            return ("partly" if meta_ok and found else "no"), "; ".join(how), "; ".join(flags)
        if where.startswith("link:"):
            target = where.split(":")[1]
            found = all(any(c.get("type") == "Retraction of" and str(c.get("id")) == t for c in cc)
                        for t in target.split(","))
            target = target.replace(",", " and of ")
            how.append(f"Europe PMC links it as 'Retraction of {target}'; no abstract, notice text not read" if found
                       else f"NO 'Retraction of {target}' LINK")
            return ("yes" if meta_ok and found and "Retraction Notice" in types else "no"), "; ".join(how), "; ".join(flags)
    if where.startswith("fulltext:"):
        pmcid = where.split(":")[1]
        found = norm(quote) in norm(fulltext(pmcid, cache))
        how.append(f"direction from the open full text of Ferguson-Smith 2015 ({pmcid}): '{quote}'" if found
                   else f"QUOTE NOT FOUND in {pmcid}")
        own = pmid == 25810762
        return ("yes" if own and meta_ok and found else "partly" if meta_ok and found else "no"), "; ".join(how), "; ".join(flags)
    how.append("direction not checked: no abstract; statement reused unchanged from Examples/Chemiosmosis.lean")
    return ("partly" if meta_ok else "no"), "; ".join(how), "; ".join(flags)


def lean_cases(saved):
    if saved:
        text = Path(saved).read_text()
    else:
        run = subprocess.run(["lake", "env", "lean", LEAN], cwd=ROOT, capture_output=True, text=True)
        if run.returncode != 0:
            sys.exit(f"lean failed:\n{run.stdout}\n{run.stderr}")
        text = run.stdout
    rows = {}
    for line in text.splitlines():
        if line.startswith("CASE\t"):
            _, cid, today, end, attack = line.split("\t")
            rows[cid] = (today, end, attack)
    return rows


def schemes_10a():
    table = {}
    with SCHEMES_10A.open() as f:
        for row in csv.DictReader(f, delimiter="\t"):
            table[(row["scheme"], row["id"])] = (row["observed"], row["mark"])
    return table


def write(name, header, rows):
    with (OUT / name).open("w", newline="") as f:
        w = csv.writer(f, delimiter="\t", lineterminator="\n", quoting=csv.QUOTE_NONE, escapechar=None)
        w.writerow(header)
        for row in rows:
            assert all("\t" not in str(x) and "\n" not in str(x) for x in row), row
            w.writerow(row)
    print(f"wrote {OUT / name}: {len(rows)} rows")


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--lean-output")
    ap.add_argument("--cache", default=str(Path(tempfile.gettempdir()) / "attack_weights10a_cache"))
    args = ap.parse_args()
    cache = Path(args.cache)
    cache.mkdir(parents=True, exist_ok=True)
    OUT.mkdir(parents=True, exist_ok=True)

    # record.tsv
    rec_rows, bad = [], []
    for row in RECORDS:
        verified, how, flags = check_record(row, cache)
        pmid, year, author, journal, kind, stmt, direction, finding, _q, _w = row
        if any(w in how for w in ("MISMATCH", "NOT FOUND", "FAILED", "DOES NOT MATCH", "NO 'Retraction")):
            bad.append((pmid, how))
        rec_rows.append([pmid, year, author or "(none listed)", journal, kind, stmt, direction, finding, verified, how, flags])
    if bad:
        sys.exit("checks failed:\n" + "\n".join(f"  {p}: {h}" for p, h in bad))
    write("record.tsv", ["pmid", "year", "first_author", "journal", "kind", "statement", "direction", "finding",
                         "verified", "how_verified", "flags"], rec_rows)

    # attacks.tsv
    write("attacks.tsv", ["attack_id", "attacker_statement", "target", "type", "paper", "quote", "verified", "note"],
          [list(a) for a in ATTACKS])

    # cases.tsv
    observed = lean_cases(args.lean_output)
    old = schemes_10a()
    case_rows = []
    for c in CASES:
        today, end_lean, attack = observed[c["id"]]
        verdicts = [part.split()[-1] for part in attack.split(" ; ")]
        if verdicts != c["expect"]:
            sys.exit(f"{c['id']}: Lean says {verdicts}, the mark was judged on {c['expect']}")
        if isinstance(c["end"], tuple) and c["end"][0] == "lean":
            if [end_lean.split()[-1]] != c["expect_end"]:
                sys.exit(f"{c['id']}: Lean's end year says {end_lean}, the mark was judged on {c['expect_end']}")
            end = "dated end year (emulated in the Lean file): " + end_lean
            h1 = old.get((H1, c["end"][1]))
            if h1 and h1[0] != end_lean:
                end += f". 10a's undated H1, on 10a's record: {h1[0]} ({h1[1]})"
        elif isinstance(c["end"], tuple):
            if end_lean:
                sys.exit(f"{c['id']}: an N1 row has an end-year value from Lean")
            obs_end, mark_10a = old[(N1, c["end"][1])]
            if mark_10a != c["mark_end"]:
                sys.exit(f"{c['id']}: 10a marks N1/{c['end'][1]} {mark_10a}, not {c['mark_end']}")
            end = N1_NOTE + obs_end
        else:
            end = c["end"]
        case_rows.append([c["id"], c["title"], c["probes"], c["year"], c["correct"], today, c["mark_today"], end, c["mark_end"],
                          attack, c["mark_attack"], c["why"], "BioLean.Stress.Attack.Weights10a: " + c["test"]])
    write("cases.tsv", ["id", "title", "probes", "year_asked", "correct", "observed_today", "mark_today", "observed_end_year",
                        "mark_end_year", "observed_attack", "mark_attack", "why", "test"], case_rows)

    for col, key in (("today", "mark_today"), ("end year", "mark_end"), ("attack", "mark_attack")):
        marks = [c[key] for c in CASES]
        print(col, {m: marks.count(m) for m in ("PASS", "FAIL", "SILENT", "INEXPRESSIBLE", "n/a") if marks.count(m)})
    differ = [c["id"] for c in CASES if c["mark_end"] != c["mark_attack"]]
    print("rows where the end-year mark and the attack mark differ:", differ)
    v = [a[6].split()[0] for a in ATTACKS]
    print("attack edges (rows):", {k: v.count(k) for k in sorted(set(v))})


if __name__ == "__main__":
    main()
