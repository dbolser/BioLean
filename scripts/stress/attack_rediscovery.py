"""Program 11, case study "rediscovery": write the tables from an observed Lean run.

Runs `lake env lean BioLean/Stress/Attack/Rediscovery.lean` (or reads a saved output given as the
argument), takes the `OBS <case> <column> <text>` lines it prints, joins them with the case
descriptions below, and writes into data/stress/11/rediscovery/:

  record.tsv   every paper: the 37 evidence items of the Lean file, the sources of the "correct"
               column, and the papers looked at and not entered
  attacks.tsv  every attack edge, one row per paper that makes it (two edges are variants only)
  cases.tsv    the 22 cases

Observed values come only from the Lean output; nothing here computes a belief. The same values
are pinned as theorems in the Lean file.

The "correct" column. The first author decided it from abstracts and the historical reviews before
any theorem was run, and typed it in after the first print of the by-year numbers. The review of
2026-11-14 rewrote it for R2, R4, M2, M4, G3, G8, G9 and G10 and added R6 and G11, from papers
read at review (Weldon 1902, Bateson 1902, Tschermak 1900 in translation, Pires and Branco 2010
in full) and four more historical reviews. The reviewer had worked the arithmetic out by hand
before writing them, so they are not blind either.

Checks made on every run: the evidence items in the Lean file are exactly the entered rows below
(PMID, year, kind). With --verify, every PMID is looked up again in Europe PMC (year, first author,
journal, volume, first page), every quote is searched for in the abstract it is said to come from,
every full-text phrase is searched for through Europe PMC full-text search, and the publisher
pages, the open full texts and the Crossref records are fetched again. The requests carry a generic
client name only.

A limit of the full-text phrase search, found at review: it ignores stop words ("not", "no", "is",
"the", "of" and so on) but keeps their positions. "is not a virus" does not match "is a virus", yet
it would match "is the a virus". A phrase that turns on a stop word alone proves nothing; the
phrases used here turn on content words.

usage: uv run python scripts/stress/attack_rediscovery.py [--verify] [SAVED_LEAN_OUTPUT]
"""
import csv
import html
import json
import os
import re
import subprocess
import sys
import time
import urllib.parse
import urllib.request
from collections import Counter
from pathlib import Path

ROOT = Path(__file__).resolve().parents[2]
OUT = ROOT / "data/stress/11/rediscovery"
LEAN = "BioLean/Stress/Attack/Rediscovery.lean"
UA = {"User-Agent": "literature-check/1.0"}
CONTROL = "zebra unicorn"  # a phrase in none of the papers: the full-text search must find 0

ABS = "Europe PMC record and abstract read; the quote is in the abstract"
FT = ("Europe PMC record; no abstract; PDF not readable from here (HTTP 403), so the paper was not read. "
      "Europe PMC full-text search finds these phrases in the body (a control phrase finds 0): ")
XREF = "no PMID; citation confirmed in Crossref by DOI (title, year, journal, volume, pages); "
ESP = "the 1950 English translation (Genetics 35, 5 part 2; reprint at esp.org)"
WELDON_TXT = "https://archive.org/download/biometrika119011902pear/biometrika119011902pear_djvu.txt"
BATESON_TXT = "https://archive.org/download/mendelsprinciple00bate_1/mendelsprinciple00bate_1_djvu.txt"
EPMC_XML = "https://www.ebi.ac.uk/europepmc/webservices/rest/{}/fullTextXML"
PIRES_FULL = "the full text of Pires & Branco 2010 (arXiv:1104.2975, read)"

# Each paper once. `entered` rows are the evidence items of the Lean file.
# quote: text that must be in the Europe PMC abstract. phrases: (PMCID, [text in the full text]).
# page: (URL, text that must be on that page).
PAPERS = [
    # --- Rous
    dict(pmid=19867421, year=1911, author="Rous P", journal="J Exp Med 13:397", kind="mechanistic",
         statement="rous-sarcoma-agent", direction="supports", entered=True,
         finding="A fowl sarcoma is transmitted by a cell-free filtrate of the tumour",
         verified="yes", phrases=("PMC2124874", ["Berkefeld filter", "the filtrate", "cell-free"]),
         page=(EPMC_XML.format("PMC3256973"), "successfully tested a cell-free filtrate"),
         how=FT + "'Berkefeld filter', 'the filtrate', 'cell-free'. The title states the finding. Review 2026-11-14: Weiss & Vogt 2011 "
             "(PMID 22110182, open-access full text read) says Rous 'successfully tested a cell-free filtrate (Rous, 1911)'"),
    dict(pmid=19867749, year=1914, author="Rous P", journal="J Exp Med 19:52", kind="mechanistic",
         statement="rous-sarcoma-agent", direction="supports", entered=True,
         finding="A causative agent that passes Berkefeld filters was separated from three distinct chicken tumours",
         verified="yes", quote="All pass through Berkefeld cylinders impermeable at the same test to small bacteria", how=ABS),
    dict(pmid=19868320, year=1919, author="Rous P", journal="J Exp Med 29:305", kind="mechanistic",
         statement="rous-sarcoma-agent", direction="supports", entered=True,
         finding="Goose antisera stop the tumour-producing agent of the filterable chicken sarcoma; antibodies to chicken tissue do not",
         verified="yes", quote="their sera acquired the power to prevent the tumor-producing agent from causing growths",
         how=ABS + ". Added at review: it falls inside the stretch 1914 to 1927 that the first version called ignored"),
    dict(pmid=19869151, year=1926, author="Carrel A", journal="J Exp Med 43:647", kind="mechanistic",
         statement="rous-sarcoma-agent", direction="supports", entered=True,
         finding="The agent in filtered sarcoma extract ('Rous virus') multiplies in culture only with fresh tissue, and the culture fluid gives tumours",
         verified="yes", quote="there is no doubt that its increase depends on the presence of fresh tissues within the medium",
         how=ABS + ". Added at review: it falls inside the stretch 1914 to 1927 that the first version called ignored"),
    dict(pmid=19869489, year=1928, author="Mueller JH", journal="J Exp Med 48:343", kind="mechanistic",
         statement="rous-sarcoma-agent", direction="supports", entered=True,
         finding="Candle filtrates of the Rous sarcoma are infectious; oxidation inactivates them and cysteine prevents it",
         verified="yes", quote="The variability of infectiousness of candle filtrates is due in part at least to oxidative changes", how=ABS),
    dict(pmid=19870986, year=1940, author="Claude A", journal="J Exp Med 71:619", kind="mechanistic",
         statement="rous-sarcoma-agent", direction="supports", entered=True,
         finding="Tumour-producing activity of a purified fraction follows the integrity of a ribonucleoprotein",
         verified="yes", quote="The parallelism between tumor-producing activity and the integrity of the tumor ribonucleoprotein", how=ABS),
    dict(pmid=13769267, year=1960, author="Mellors RC", journal="J Exp Med 112:963", kind="observational",
         statement="rous-sarcoma-agent", direction="supports", entered=True,
         finding="Fluorescent antibody finds Rous viral antigens in sarcoma cells from 4 days after inoculation",
         verified="yes", quote="Sarcoma cells containing viral antigens were identified as early as 4 days after inoculation of Rous virus", how=ABS),
    dict(pmid=19867215, year=1962, author="Morgan HR", journal="J Exp Med 116:329", kind="mechanistic",
         statement="rous-sarcoma-agent", direction="supports", entered=True,
         finding="Chick fibroblasts infected with the virus in vitro give typical Rous sarcomas in chicks",
         verified="yes", quote="Chick embryo fibroblasts infected with Rous sarcoma virus in vitro are rendered malignant", how=ABS),
    dict(pmid=4317808, year=1970, author="Martin GS", journal="Nature 227:1021", kind="mechanistic",
         statement="rous-sarcoma-agent", direction="supports", entered=True,
         finding="A temperature-sensitive mutant shows part of the viral genome is needed for transformation, not for growth",
         verified="yes", page=("https://www.nature.com/articles/2271021a0", "part of the viral genome is required for transformation but not for growth"),
         how="Europe PMC record; no abstract there. Summary read on the publisher's page (nature.com); paper not read"),
    dict(pmid=19870002, year=1932, author="Sturm E", journal="J Exp Med 55:441", kind="mechanistic",
         statement="rous-agent-not-a-virus (variant world of case R6 only)", direction="supports its own statement; disputes one term of rous-sarcoma-agent", entered=True,
         finding="Ultra-violet inactivation of the tumour agent differs from that of bacteria, virus and phage: a different chemical character",
         verified="yes", quote="its inactivation is due to the destruction of a substance having an essentially different spectral absorption, and therefore of a different chemical character",
         how=ABS + ". Found at review. It disputes that the agent is a virus, not that a cell-free filtrate transmits the tumour"),
    dict(pmid=19870219, year=1933, author="Shope RE", journal="J Exp Med 58:607", kind="mechanistic",
         statement="rabbit-papilloma-virus", direction="supports", entered=True,
         finding="The rabbit papilloma is transmitted by an agent that passes Berkefeld filters: a filtrable virus",
         verified="yes", quote="The activities and properties of the papilloma-producing agent warrant its classification as a filtrable virus", how=ABS),
    dict(pmid=19870432, year=1935, author="Rous P", journal="J Exp Med 62:523", kind="mechanistic",
         statement="rabbit-papilloma-virus", direction="supports", entered=True,
         finding="Virus-induced rabbit papillomas progress to carcinoma; the virus is their primary cause",
         verified="yes", quote="The virus that gives rise to the rabbit papillomas must be looked upon as the primary cause of the cancers developing therefrom", how=ABS),
    # --- McClintock
    dict(pmid=15430309, year=1950, author="McClintock B", journal="Proc Natl Acad Sci U S A 36:344", kind="mechanistic",
         statement="maize-transposition", direction="supports", entered=True,
         finding="The Ds locus changes its position in the maize chromosomes",
         verified="yes", phrases=("PMC1063197", ["transposition of Ds", "transposed to", "new position"]),
         how=FT + "'transposition of Ds', 'transposed to', 'new position'. Direction also from Comfort 1999 (PMID 11623812, abstract)"),
    dict(pmid=17247408, year=1952, author="Brink RA", journal="Genetics 37:519", kind="mechanistic",
         statement="maize-transposition", direction="supports", entered=True,
         finding="Modulator is transposed away from the P locus: transposition found in a second laboratory",
         verified="yes", phrases=("PMC1209573", ["transposition of Modulator", "Modulator is transposed", "transposition of Modulator from the P locus to another"]),
         how=FT + "'transposition of Modulator', 'Modulator is transposed', 'transposition of Modulator from the P locus to another'"),
    dict(pmid=17247459, year=1953, author="McClintock B", journal="Genetics 38:579", kind="mechanistic",
         statement="maize-transposition", direction="supports", entered=True,
         finding="Ds and Ac transposed to chosen loci make them unstable",
         verified="yes", phrases=("PMC1209627", ["transposition of Ds", "transposed"]),
         how=FT + "'transposition of Ds', 'transposed'"),
    dict(pmid=24435949, year=1970, author="Peterson PA", journal="Theor Appl Genet 40:367", kind="mechanistic",
         statement="maize-transposition", direction="supports", entered=True,
         finding="The element En transposes away from the a1 locus, to linked and to independent sites",
         verified="yes", quote="Secondary transpositions take place to new linked sites",
         how=ABS + ". Added at review: it falls inside the stretch 1953 to 1982 that the first version left empty"),
    dict(pmid=17248659, year=1974, author="Greenblatt IM", journal="Genetics 77:671", kind="mechanistic",
         statement="maize-transposition", direction="supports", entered=True,
         finding="Two predictions of the model of Modulator movement from one chromosomal site to another are met",
         verified="yes", quote="Both expectations have been realized and herein reported",
         how=ABS + ". Added at review: it falls inside the stretch 1953 to 1982 that the first version left empty"),
    dict(pmid=6313225, year=1983, author="Fedoroff N", journal="Cell 35:235", kind="mechanistic",
         statement="maize-transposition", direction="supports", entered=True,
         finding="Ac and Ds cloned: they are 4.3, 4.1 and 2.0 kb insertions at the Waxy locus",
         verified="yes", quote="Evidence is presented that the genetically defined Ac element corresponds to a 4.3 kb insertion", how=ABS),
    dict(pmid=6327080, year=1984, author="Pohlman RF", journal="Cell 37:635", kind="mechanistic",
         statement="maize-transposition", direction="supports", entered=True,
         finding="Sequence of Ac: 4563 bp, terminal repeats, an ORF for a function needed for transposition",
         verified="yes", quote="the large ORF is the structural gene for a trans-acting function required for transposition", how=ABS),
    dict(pmid=4903362, year=1969, author="Shapiro JA", journal="J Mol Biol 40:93", kind="mechanistic",
         statement="ecoli-transposition", direction="supports", entered=True,
         finding="gal mutations in E. coli are caused by inserted genetic material",
         verified="no", how="Europe PMC record only; no abstract, not open access, not read. Direction taken from the title"),
    dict(pmid=4609125, year=1974, author="Hedges RW", journal="Mol Gen Genet 132:31", kind="mechanistic",
         statement="ecoli-transposition", direction="supports", entered=True,
         finding="The ampicillin-resistance determinant of RP4 transposes onto unrelated replicons",
         verified="yes", page=("https://link.springer.com/article/10.1007/BF00268228", "can be transposed onto various other replicons"),
         how="Europe PMC record; no abstract there. Summary read on the publisher's page (link.springer.com); paper not read"),
    dict(pmid=1102715, year=1975, author="Kleckner N", journal="J Mol Biol 97:561", kind="mechanistic",
         statement="ecoli-transposition", direction="supports", entered=True,
         finding="A drug-resistance element with an inverted repeat inserts into genes and mutates them",
         verified="no", how="Europe PMC record only; no abstract, not open access, not read. Direction taken from the title"),
    dict(pmid=14942727, year=1951, author="McClintock B", journal="Cold Spring Harb Symp Quant Biol 16:13", kind="hypothesis",
         statement="controlling-elements", direction="supports", entered=True,
         finding="Proposes that movable elements control gene action in development",
         verified="no", how="Europe PMC record only; no abstract, not read. That these papers propose the control theory is from Comfort 1999 (PMID 11623812, abstract), which does not name this paper"),
    dict(pmid=13433592, year=1956, author="McClintock B", journal="Cold Spring Harb Symp Quant Biol 21:197", kind="hypothesis",
         statement="controlling-elements", direction="supports", entered=True,
         finding="Controlling elements and the gene: the control theory restated",
         verified="no", how="Europe PMC record only; no abstract, not read. Direction from the title and Comfort 1999 (PMID 11623812, abstract), which does not name this paper"),
    # --- Mendel
    dict(pmid=0, year=1866, author="Mendel G", journal="Versuche ueber Pflanzen-Hybriden (Verh Naturf Ver Bruenn)", kind="mechanistic",
         statement="particulate", direction="supports", entered=True, doi="10.5962/bhl.title.61004",
         finding="Pea crosses: characters segregate in fixed ratios",
         verified="yes", page=(EPMC_XML.format("PMC5068836"), "pronounced average ratio of 3:1"),
         how=XREF + "German original not read. Read at review in the English translation of Abbott & Fairbanks 2016 (PMID 27729492, "
             "open-access full text): the recessive characters reappear 'in the determinate and pronounced average ratio of 3:1'; over all "
             "experiments 'an average ratio ... of 2.98:1 or 3:1'"),
    dict(pmid=0, year=1900, author="de Vries H", journal="Ber Dtsch Bot Ges 18:83", kind="mechanistic",
         statement="particulate", direction="supports", entered=True, doi="10.1111/j.1438-8677.1900.tb04884.x",
         finding="The law of segregation of hybrids, from his own crosses",
         verified="yes, indirectly",
         how=XREF + "this paper not read. CORRECTED at review: PMID 14773779 is not a translation of this paper but of de Vries's "
             "Comptes Rendus note of the same year (C R Acad Sci 130:845). That note was read in " + ESP + ": 'The totality of these experiments "
             "establishes the law of segregation of hybrids'. Correns 1900 (read) says de Vries gave 'more details concerning his "
             "experiments' in this Berichte paper"),
    dict(pmid=0, year=1900, author="Correns C", journal="Ber Dtsch Bot Ges 18:158", kind="mechanistic",
         statement="particulate", direction="supports", entered=True, doi="10.1111/j.1438-8677.1900.tb04893.x",
         finding="Mendel's rule for the offspring of variety hybrids, confirmed in his own crosses",
         verified="yes",
         how=XREF + "German original not read. Read at review in " + ESP + ", PMID 14773780: 'The facts, which Mendel found, I can fully "
             "confirm'. He adds that there is not always a dominant member and that the law of segregation 'cannot be applied universally'"),
    dict(pmid=0, year=1900, author="Tschermak E", journal="Ber Dtsch Bot Ges 18:232", kind="mechanistic",
         statement="particulate", direction="supports", entered=True, doi="10.1111/j.1438-8677.1900.tb04903.x",
         finding="Pea crosses: dominant to recessive seeds about 3:1 in the second generation; 'confirm Mendel's teachings'",
         verified="yes",
         how=XREF + "German original not read. Read at review in " + ESP + ", PMID 14773781: 'The ratio of seeds carrying the dominant ... "
             "character to those carrying the recessive is about 3:1'; Correns's experiments 'confirm, just as my own, Mendel's teachings'. "
             "Monaghan & Corcos 1987 (PMID 3302014) dispute his understanding of these results, not the counts"),
    dict(pmid=0, year=1902, author="Weldon WFR", journal="Biometrika 1:228", kind="observational",
         statement="mendel-laws-not-general", direction="supports its own statement; contradicts particulate", entered=True,
         doi="10.1093/biomet/1.2.228",
         finding="Mendel's laws of dominance and segregation do not hold universally, even for his characters of peas; ancestry must be taken into account",
         verified="yes", page=(WELDON_TXT, "I see no escape from the conclusion that they do not hold universally for the characters of Peas"),
         how=XREF + "read in full at review (archive.org scan of Biometrika volume 1, OCR text). 'I see no escape from the conclusion that "
             "they do not hold universally for the characters of Peas which Mendel so carefully describes'; 'The fundamental mistake which "
             "vitiates all work based upon Mendel's method is the neglect of ancestry'. The same paper holds the first test of fit of Mendel's "
             "counts: 'the odds against a result as good as this or better are 20 to 1'. Entered once, as the contradiction"),
    dict(pmid=0, year=1902, author="Bateson W", journal="Mendel's Principles of Heredity: A Defence (Cambridge University Press)", kind="review",
         statement="weldon-objections-baseless", direction="supports its own statement; answers the attack 'weldon'", entered=True,
         finding="Weldon's objections are dispelled by reference to the original records",
         verified="yes", page=(BATESON_TXT, "Weldon's criticism is baseless and for the most part irrelevant"),
         how="no PMID, no DOI; a book. Preface and pages 104 to 108 read at review (archive.org scan, OCR text): 'After close study of his "
             "article it is evident to me that Professor Weldon's criticism is baseless and for the most part irrelevant'. It quotes the "
             "summary Biometrika sent out with Weldon's article: 'Mendel's results do not justify any general statement concerning "
             "inheritance in cross-bred Peas'"),
    dict(pmid=0, year=1936, author="Fisher RA", journal="Ann Sci 1:115", kind="observational",
         statement="mendel-data-too-good", direction="supports", entered=True, doi="10.1080/00033793600200111",
         finding="Mendel's counts fit his expectations more closely than chance allows",
         verified="yes, through secondary sources",
         how=XREF + "original not read. Its conclusion is quoted in the abstract of Pires & Branco 2010 (Crossref) and described in the "
             "abstract of Piegorsch 1990 (PMID 2085640). " + PIRES_FULL[0].upper() + PIRES_FULL[1:] + " also quotes page 132: 'it remains a "
             "possibility among others that Mendel was deceived by some assistant who knew too well what was expected'"),
    dict(pmid=3542070, year=1986, author="Edwards AW", journal="Biol Rev Camb Philos Soc 61:295", kind="observational",
         statement="mendel-data-too-good", direction="supports", entered=True,
         finding="A second analysis finds the fit too good; the results were adjusted rather than censored",
         verified="yes, through a secondary source",
         how="Europe PMC record only; no abstract; not read. Entered at review on the description in " + PIRES_FULL + ": Edwards (1986a) and "
             "Seidenfeld 'both find the \"too good to be true\" characteristic and come to the conclusion that Mendel's results were adjusted "
             "rather than censored'"),
    dict(pmid=0, year=2010, author="Pires AM", journal="Stat Sci 25:545", kind="observational",
         statement="mendel-data-too-good", direction="supports", entered=True, doi="10.1214/10-STS342",
         finding="A model with unconscious bias fits Mendel's data and keeps Fisher's analysis",
         verified="yes", xref_quote="a certain unconscious bias was systematically introduced in Mendel's experimentation",
         how="no PMID; Crossref record and abstract read; the quote is in the abstract. Full text read at review (arXiv:1104.2975): 'Fisher's "
             "analysis has resisted all attempts to be either refuted or explained'; 'there are no errors in Mendel's laws'"),
    dict(pmid=11353700, year=2001, author="Fairbanks DJ", journal="Am J Bot 88:737", kind="review",
         statement="mendel-no-fraud", direction="supports", entered=True,
         finding="Botanical and historical review: Mendel did not fabricate his data",
         verified="yes", quote="Mendel did not fabricate his data", how=ABS),
    dict(pmid=17384156, year=2007, author="Hartl DL", journal="Genetics 175:975", kind="review",
         statement="mendel-no-fraud", direction="supports", entered=True,
         finding="The allegation of deliberate falsification is not supported",
         verified="yes, by a sentence found in the full text",
         phrases=("PMC1840063", ["allegation of deliberate falsification can finally be put to rest, because on closer analysis it has proved to be unsupported by convincing evidence"]),
         how="Europe PMC record; no abstract; PDF not readable from here (HTTP 403), so the paper was not read. At review the whole sentence was "
             "found as one phrase by Europe PMC full-text search: 'allegation of deliberate falsification can finally be put to rest, because on "
             "closer analysis it has proved to be unsupported by convincing evidence'. Four altered versions (cannot; has not proved; supported; "
             "accidental) and a control phrase find 0"),
    dict(pmid=35414696, year=2022, author="Fairbanks DJ", journal="Heredity (Edinb) 129:4", kind="review",
         statement="mendel-no-fraud", direction="supports", entered=True,
         finding="Lists 'falsified data' among the unfounded suppositions about Mendel",
         verified="yes", quote="falsified data to better accord with his theory", how=ABS),
    dict(pmid=3302014, year=1987, author="Monaghan FV", journal="J Hered 78:208", kind="review",
         statement="tschermak-not-rediscoverer (aimed at nothing; an undercut only in the variant gloss_costs)", direction="supports", entered=True,
         finding="Tschermak's 1900 papers show he did not understand Mendelian ratios or segregation",
         verified="yes", quote="Nowhere did he develop the ideas of segregation and independent assortment",
         how=ABS + ". The abstract disputes his understanding and his standing as a rediscoverer; it does not dispute his counts"),
    # --- sources of the "correct" column (not evidence items)
    dict(pmid=20503720, year=2010, author="Becsei-Kilborn E", journal="J Hist Biol 43:111", kind="n/a",
         statement="source for 'correct' (Rous)", direction="n/a", entered=False,
         finding="Rous's finding met scepticism; a viral origin of cancer was not taken up before the 1950s",
         verified="yes", quote="could not be incorporated into the existing body of knowledge about cancer before the 1950s", how=ABS),
    dict(pmid=22110182, year=2011, author="Weiss RA", journal="J Exp Med 208:2351", kind="n/a",
         statement="source for 'correct' (Rous)", direction="n/a", entered=False,
         finding="The discovery opened tumour virology and showed some cancers are infectious",
         verified="yes", quote="It showed that some cancers have infectious etiology", how=ABS + "; open-access full text read at review"),
    dict(pmid=11623812, year=1999, author="Comfort NC", journal="J Hist Biol 32:133", kind="n/a",
         statement="source for 'correct' (McClintock)", direction="n/a", entered=False,
         finding="Transposition was accepted at once and confirmed in the early 1950s; the control theory was discarded",
         verified="yes", quote="Transposition was accepted immediately by both maize and bacterial geneticists", how=ABS),
    dict(pmid=2085640, year=1990, author="Piegorsch WW", journal="Biometrics 46:915", kind="n/a",
         statement="source for 'correct' (Mendel)", direction="n/a", entered=False,
         finding="Fisher found the fit of Mendel's ratios unusually good; the controversy continues",
         verified="yes", quote="was unusually good", how=ABS),
    dict(pmid=35313209, year=2022, author="Radick G", journal="Stud Hist Philos Sci 93:39", kind="n/a",
         statement="source for 'correct' (Mendel)", direction="n/a", entered=False,
         finding="'Too good to be true' was understood soon after 1900 and is still argued over",
         verified="yes", quote="too good to be true was well understood almost immediately after the famous", how=ABS),
    dict(pmid=11619806, year=1998, author="Magnello ME", journal="Ann Sci 55:35", kind="n/a",
         statement="source for 'correct' (Mendel, Weldon)", direction="n/a", entered=False,
         finding="Weldon found the fit 'too good' in 1902, unacknowledged; Bateson read the paper as a rejection of Mendelism; by 1904 Pearson accepted Mendel's fundamental idea",
         verified="yes", quote="Weldon reached the same conclusion in 1902, but his results were never acknowledged", how=ABS + ". Found at review"),
    dict(pmid=11147093, year=2000, author="Sloan PR", journal="C R Acad Sci III 323:1069", kind="n/a",
         statement="source for 'correct' (Mendel, Weldon)", direction="n/a", entered=False,
         finding="Pearson and Weldon made mathematically sophisticated attacks on Mendel's claims",
         verified="yes", quote="mathematically sophisticated attacks on Mendel's claims by Pearson and Weldon", how=ABS + ". Found at review"),
    dict(pmid=21972912, year=2011, author="Simunek M", journal="Plant Biol (Stuttg) 13:835", kind="n/a",
         statement="source for 'correct' (Tschermak)", direction="n/a", entered=False,
         finding="Since the 1950s Tschermak's conceptual contribution has been questioned and he was dropped from the rediscoverers",
         verified="yes", quote="serious questions have arisen concerning both the chronology and the specific conceptual contribution", how=ABS + ". Found at review"),
    dict(pmid=11147092, year=2000, author="Harwood J", journal="C R Acad Sci III 323:1061", kind="n/a",
         statement="source for 'correct' (Tschermak)", direction="n/a", entered=False,
         finding="Tschermak at first misunderstood segregation because he read Mendel as a breeder",
         verified="yes", quote="his initial misunderstanding of the concept of segregation", how=ABS + ". Found at review"),
    # --- looked at, not entered
    dict(pmid=15082533, year=2004, author="Novitski E", journal="Genetics 166:1133", kind="n/a",
         statement="not entered (would be a reply to Fisher)", direction="unverified", entered=False,
         finding="On Fisher's criticism of Mendel's results with the garden pea",
         verified="no", how="Europe PMC record only; no abstract; not read. The title does not give the direction, and full-text phrase "
                           "search at review did not settle it"),
    dict(pmid=3549880, year=1986, author="Monaghan F", journal="J Hered 77:468", kind="n/a",
         statement="not entered (part I of the Tschermak critique)", direction="unverified", entered=False,
         finding="Tschermak: a non-discoverer of Mendelism. I. An historical note",
         verified="no", how="Europe PMC record only; no abstract; not read. Part II (PMID 3302014) is entered"),
    dict(pmid=17755307, year=1931, author="Murphy JB", journal="Science 73:266", kind="n/a",
         statement="not entered (may dispute that the Rous agent is a virus)", direction="unverified", entered=False,
         finding="Observations concerning the causative agent of a chicken tumor",
         verified="no", how="Europe PMC record only; no abstract; not read. A paper of the same group with an abstract, Sturm, Gates & Murphy "
                           "1932 (PMID 19870002), is entered for case R6"),
    dict(pmid=13616179, year=1958, author="Temin HM", journal="Virology 6:669", kind="n/a",
         statement="not entered (would support rous-sarcoma-agent)", direction="unverified", entered=False,
         finding="Characteristics of an assay for Rous sarcoma virus and Rous sarcoma cells in tissue culture",
         verified="no", how="Europe PMC record only; no abstract; not read"),
    dict(pmid=19869137, year=1926, author="Carrel A", journal="J Exp Med 43:461", kind="n/a",
         statement="not entered (would support rous-sarcoma-agent; a second Carrel paper of 1926)", direction="supports", entered=False,
         finding="Filtered extract of Rous sarcoma turns cultured monocytes into fibroblasts",
         verified="yes", quote="The inoculation af cultures of monocytes with filtered extract of Rous sarcoma frequently determined the appearance of fibroblasts",
         how=ABS + ". Found at review; left out because the record is a sample: the other Carrel paper of 1926 is entered"),
    dict(pmid=17248733, year=1976, author="Peterson PA", journal="Genetics 84:469", kind="n/a",
         statement="not entered (would support maize-transposition, inside the 1974 to 1982 flat stretch)", direction="supports", entered=False,
         finding="En transposed away from the a2 locus acts as a standard En at its new position",
         verified="yes", quote="it behaves, at the new position, like a standard En",
         how=ABS + ". Found at review; left out because the record is a sample. A Europe PMC title search for 1954 to 1982 lists 37 maize "
                   "papers on transposition and controlling elements, so every flat stretch of the maize record is a stretch of what was entered"),
    dict(pmid=17249083, year=1981, author="Burr B", journal="Genetics 98:143", kind="n/a",
         statement="not entered (would support maize-transposition, inside the 1974 to 1982 flat stretch)", direction="supports", entered=False,
         finding="Ds insertions at the Shrunken locus are large insertions of DNA",
         verified="yes", quote="The changes appear to be large insertions",
         how=ABS + ". Found at review; left out because the record is a sample"),
]

ATTACKS = [
    dict(id="weldon", attacker="mendel-laws-not-general", target="the statement 'particulate'", type="contradiction",
         paper="Weldon 1902, Biometrika 1:228, doi:10.1093/biomet/1.2.228 (no PMID)",
         quote="\"I see no escape from the conclusion that they do not hold universally for the characters of Peas which Mendel so carefully "
               "describes\"; \"The fundamental mistake which vitiates all work based upon Mendel's method is the neglect of ancestry\" (read in full)",
         verified="yes"),
    dict(id="bateson", attacker="weldon-objections-baseless", target="the attack 'weldon'", type="attack-on-attack",
         paper="Bateson 1902, Mendel's Principles of Heredity: A Defence, Cambridge University Press (no PMID)",
         quote="\"it is evident to me that Professor Weldon's criticism is baseless and for the most part irrelevant\"; almost all of his "
               "objections \"are dispelled by no more elaborate process than a reference to the original records\" (preface and pages 104 to 108 read)",
         verified="yes"),
    dict(id="fisher", attacker="mendel-data-too-good", target="the Mendel 1866 item of 'particulate'", type="undercut",
         paper="Fisher 1936, Ann Sci 1:115, doi:10.1080/00033793600200111 (no PMID)",
         quote="\"the data of most, if not all, of the experiments have been falsified so as to agree closely with Mendel's expectations\" "
               "(Fisher 1936, as quoted in the abstract of Pires & Branco 2010; the original was not read)",
         verified="yes, through a secondary abstract"),
    dict(id="fisher", attacker="mendel-data-too-good", target="the Mendel 1866 item of 'particulate'", type="undercut",
         paper="Edwards 1986, Biol Rev 61:295, PMID 3542070",
         quote="finds \"the 'too good to be true' characteristic\" and concludes \"that Mendel's results were adjusted rather than censored\" "
               "(the words of Pires & Branco 2010, full text; Edwards's paper was not read)",
         verified="yes, through a secondary full text"),
    dict(id="fisher", attacker="mendel-data-too-good", target="the Mendel 1866 item of 'particulate'", type="undercut",
         paper="Pires & Branco 2010, Stat Sci 25:545, doi:10.1214/10-STS342 (no PMID)",
         quote="\"There are reasonable grounds to assume that a certain unconscious bias was systematically introduced in Mendel's experimentation\"; "
               "their model \"does not offend Fisher's analysis\" (third paper of the same attacking statement; full text read)",
         verified="yes"),
    dict(id="replies", attacker="mendel-no-fraud", target="the attack 'fisher'", type="attack-on-attack",
         paper="Fairbanks & Rytting 2001, Am J Bot 88:737, PMID 11353700",
         quote="\"(1) Are Mendel's data too good to be true? ... Mendel did not fabricate his data\"",
         verified="yes"),
    dict(id="replies", attacker="mendel-no-fraud", target="the attack 'fisher'", type="attack-on-attack",
         paper="Hartl & Fairbanks 2007, Genetics 175:975, PMID 17384156",
         quote="\"allegation of deliberate falsification can finally be put to rest, because on closer analysis it has proved to be unsupported by "
               "convincing evidence\" (the whole sentence found by full-text search; the paper was not read)",
         verified="yes, by a sentence found in the full text"),
    dict(id="replies", attacker="mendel-no-fraud", target="the attack 'fisher'", type="attack-on-attack",
         paper="Fairbanks 2022, Heredity 129:4, PMID 35414696",
         quote="lists among \"unfounded suppositions\" the assertion that he \"falsified data to better accord with his theory\"",
         verified="yes"),
    dict(id="monaghan (variant only, not in the main world)", attacker="tschermak-not-rediscoverer", target="the Tschermak 1900 item of 'particulate'",
         type="undercut, judged a gloss at review",
         paper="Monaghan & Corcos 1987, J Hered 78:208, PMID 3302014",
         quote="\"he was not a rediscoverer of Mendelism ... he had no idea of the nature of Mendelian ratios. Nowhere did he develop the "
               "ideas of segregation and independent assortment\"",
         verified="the paper yes; the aim no: it disputes his understanding, not his counts, and Tschermak 1900 (read) reports about 3:1"),
    dict(id="murphy (variant only, case R6)", attacker="rous-agent-not-a-virus", target="the statement 'rous-sarcoma-agent'",
         type="contradiction, the only aim available",
         paper="Sturm, Gates & Murphy 1932, J Exp Med 55:441, PMID 19870002",
         quote="\"the data for the tumor agent suggest that its inactivation is due to the destruction of a substance having an essentially "
               "different spectral absorption, and therefore of a different chemical character\" (from bacteria, virus and phage)",
         verified="the paper yes; the aim no: it disputes that the agent is a virus, not that a filtrate transmits the tumour"),
]

NA = "n/a"
CANT = ("cannot be stated: an evidence item is for or against its own statement, and this paper is neither for nor "
        "against 'inheritance is particulate'. Left out, ")
R12 = ("program 03, case R12, withdrawal year emulated (A2H; nothing is withdrawn in this case, so it equals the "
       "single-entry run): ")

CASES = [
    dict(id="R1", title="Rous 1911, the first three years", year="1911",
         probes="one report from one laboratory; no attack",
         correct="Supported, not established: one report, 'received with some scepticism' (Becsei-Kilborn 2010, PMID 20503720). "
                 "Expect belief above 0 and no verdict of established.",
         today="PASS", attack="PASS",
         why="One mechanistic paper gives 7/10, short of 4/5. With nothing aimed at the statement the prototype is today's core (theorem unattacked_is_core)."),
    dict(id="R2", title="Rous 1914 to 1927: the years the story calls ignored", year="1920 (asked of every year 1914 to 1927)",
         probes="NO DECAY between papers; is the stretch really empty",
         correct="Not an empty stretch. Rous dropped the tumour work at the start of the war (Weiss & Vogt 2011, PMID 22110182), but the record "
                 "has Rous, Robertson & Oliver 1919 and Carrel 1926 building on the filterable agent. No paper disputing the filtrate result "
                 "was found. What was not accepted before the 1950s was a viral origin of cancer in general (Becsei-Kilborn 2010). Expect: "
                 "the same belief in every year between papers, a rise in 1919 and in 1926, no fall.",
         today="PASS", attack="PASS",
         why="14/17 in each year 1914 to 1918 and 7/8 in each year 1919 to 1925 (theorems rsv_flat_1914_1918, rsv_flat_1919_1925, for every "
             "year, not a sample); 28/31 from 1926. REVIEW: the first version entered nothing between 1914 and 1928 and pinned fourteen flat "
             "years; that gap was in the entry, not in the literature. The verdict is 'established' on papers from one institute, and it says "
             "nothing about the neglect of the wider idea, which the system has no word for."),
    dict(id="R3", title="Rous 1928 to 1970: later work adds; the 1966 Nobel prize does not", year="1966",
         probes="later support fuses on top of the old papers; a prize is not evidence",
         correct="Established, and higher than in 1927: the 1928, 1940, 1960 and 1962 papers add. 1966 must equal 1965. "
                 "(Weiss & Vogt 2011.)",
         today="PASS", attack="PASS",
         why="28/31 (1927), 35/38 (1928), 14/15 (1940), 15/16 (1960), 52/55 (1962), 59/62 (1970); 1965 = 1966 = 52/55. The 1911 paper still counts in full in 2026 (theorem rsv_flat_from_1970)."),
    dict(id="R4", title="Rous: the filtrate result is never contested", year="every year",
         probes="with no attack there is no disbelief, ever",
         correct="No paper was found that disputes that a cell-free filtrate transmits the tumour, so the statement is never refuted and never "
                 "contested. (What the agent IS was disputed in print: case R6.)",
         today="PASS", attack="PASS",
         why="Disbelief is 0 in every year (theorem never_disputed). This rests on not finding an attack on the filtrate result; Murphy et al. "
             "1931 (PMID 17755307) could not be read."),
    dict(id="R5", title="The idea that was ignored: viruses cause cancer in general", year="1950 and 1966",
         probes="the neglected claim is wider than any entered statement",
         correct="1950: not accepted; it 'could not be incorporated into the existing body of knowledge about cancer before the 1950s' "
                 "(Becsei-Kilborn 2010). 1966: accepted (Nobel prize; Weiss & Vogt 2011). The fowl case (1911) and the rabbit case "
                 "(Shope & Hurst 1933; Rous & Beard 1935) each stand; the fowl paper must not count for the rabbit.",
         today="SILENT", attack="SILENT",
         why="The fowl paper does not leak into the rabbit statement (0 in 1932), which is right. But the general claim is not a statement here, "
             "and nothing derives it from two species with different viruses and tumours: no conclusion in 1950 or in 1966. Attacks add nothing to this."),
    dict(id="R6", title="1932: is the agent a virus? An attack on one term of the claim", year="1932 to 1939",
         probes="an attacking paper that disputes one term of a claim and leaves the rest alone",
         correct="The filtrate result stands and should stay established. The nature of the agent is disputed in print from 1932, from inside "
                 "Rous's own institute: the tumour agent's inactivation points to 'a substance having an essentially different spectral "
                 "absorption, and therefore of a different chemical character' from bacteria, virus and phage (Sturm, Gates & Murphy 1932, "
                 "PMID 19870002). The field 'held that cancer was not infectious' (Becsei-Kilborn 2010). So: 'a filterable agent causes the "
                 "sarcoma' unchanged; 'that agent is a virus' in dispute.",
         today="INEXPRESSIBLE", attack="INEXPRESSIBLE",
         why="The claim names the virus as its subject, and neither a refuting item (today) nor an aim (prototype) can pick out one term. "
             "Entered against the whole statement, both give the same wrong reading: the filtrate result is 'unsupported' from 1932 to 1939 "
             "(7/9, disbelief 7/45) and established again in 1940 (theorem one_word). Left out, the dispute is not said. The way round is to "
             "split the statement in two by hand; nothing prompts the curator to."),
    dict(id="M1", title="McClintock 1950 to 1953: report, then confirmation", year="1951",
         probes="one laboratory, then an independent one",
         correct="1951: one laboratory's report, belief above 0. Established once confirmed: 'Transposition was accepted immediately "
                 "by both maize and bacterial geneticists. Maize geneticists confirmed it repeatedly in the early 1950s' "
                 "(Comfort 1999, PMID 11623812).",
         today="PASS", attack="PASS",
         why="7/10 in 1950 and 1951; established at 14/17 in 1952 when Brink & Nilan find it independently."),
    dict(id="M2", title="McClintock 1953 to 1982: the decades the standard story calls ignored", year="1965 (asked of every year 1953 to 1982)",
         probes="NO DECAY between papers; is the stretch really empty",
         correct="Established throughout, and not an empty stretch: 'by the late 1950s it was considered a classic discovery' (Comfort 1999), "
                 "and maize papers on transposition appear all through these decades (Peterson 1970 and Greenblatt 1974 are entered; a Europe "
                 "PMC title search lists 37 for 1954 to 1982). The standard story, ignored until the 1970s, is wrong for transposition "
                 "itself. Expect: the same belief in every year between papers, a rise at each, no fall.",
         today="PASS", attack="PASS",
         why="7/8 in each year 1953 to 1969, 28/31 from 1970, 35/38 in each year 1974 to 1982 (theorems maize_flat_1953_1969, "
             "maize_flat_1974_1982). REVIEW: the first version entered no maize paper between 1953 and 1983 and pinned thirty flat years; "
             "the gap was in the entry. The flat stretches still pinned are stretches of a sampled record (two more papers inside them are "
             "listed in record.tsv, not entered)."),
    dict(id="M3", title="McClintock 1983 to 1984: the elements are cloned and sequenced", year="1984",
         probes="later support fuses on top",
         correct="Established, and higher than in 1982 (Fedoroff et al. 1983; Pohlman et al. 1984).",
         today="PASS", attack="PASS",
         why="35/38 to 14/15 to 49/52, then unchanged for ever (theorem maize_flat_from_1984)."),
    dict(id="M4", title="The bacterial rediscovery, 1969 to 1975", year="1975",
         probes="each paper once: evidence about another organism does not raise the maize claim",
         correct="The bacterial work showed generality, not truth in maize: 'soon discovered in microorganisms and by the late 1970s "
                 "recognized as a phenomenon of biomedical importance' (Comfort 1999). The bacterial papers of 1969 and 1975 must not "
                 "move the maize claim; a bacterial claim should rise.",
         today="PASS", attack="PASS",
         why="Maize is 7/8 in 1968 and in 1969 (Shapiro 1969 does not count), 35/38 in 1974 and in 1975 (Kleckner 1975 does not count); its "
             "rise in 1970 and 1974 is its own two papers. E. coli goes 0, 7/10, 14/17, 7/8. Two of the three bacterial papers are entered "
             "on their titles alone (unverified)."),
    dict(id="M5", title="McClintock's control theory: fell, with no attacking paper found", year="1965",
         probes="an idea history says was discarded, left un-attacked",
         correct="Not accepted: 'highly speculative and was not widely accepted'; 'When Jacob and Monod presented ... the operon, her "
                 "controller argument was discarded as incorrect' (Comfort 1999). Expect: not established in any year, and fallen "
                 "after 1961. No paper attacking it was found, so it is left un-attacked.",
         today="SILENT", attack="SILENT",
         why="Entered as a hypothesis it weighs 0 in every year (theorem control_never_moves): right that it is not established, but the same "
             "before and after 1961, so the fall is not said. Entered as data the same two papers establish it in 1956 and for ever "
             "(theorem control_as_data): wrong. The answer is set by the curator's choice of kind, not by anything published against it."),
    dict(id="G1", title="Mendel 1866 to 1899: thirty-four ignored years", year="1899 (asked of every year 1866 to 1899)",
         probes="NO DECAY; a proposal that carries data; the one gap that is real",
         correct="Belief above 0 and not established: one paper with data, little noticed, not attacked (program 03, case R12); 'cited only "
                 "three times in the next 35 years' (Pires & Branco 2010). Expect the same belief in every year 1866 to 1899.",
         today="PASS", attack="PASS", end_year=R12 + "1899 particulate unsupported (7/10, 0)", mark_end_year="PASS",
         why="7/10 in each of the thirty-four years (theorem laws_flat_1866_1899). Before 1902 the attacks have no strength, so this is today's core (theorem laws_before_weldon)."),
    dict(id="G2", title="Mendel rediscovered, 1900", year="1900",
         probes="rediscovery adds to the old paper, which was still there",
         correct="Established in 1900 by the three papers of that year, with Mendel 1866 still counting (program 03, case R12).",
         today="PASS", attack="PASS", end_year=R12 + "1900 particulate established (28/31, 0)", mark_end_year="PASS",
         why="7/10 to 28/31. The 1866 paper is one of the four items."),
    dict(id="G3", title="Fisher 1936 does not overturn the laws", year="1936 and 1990",
         probes="an attack on the data, not on the claim",
         correct="Still established: Fisher questioned the fit of the data, not the laws (Piegorsch 1990, PMID 2085640; Fairbanks & Rytting "
                 "2001, PMID 11353700); 'there are no errors in Mendel's laws' (Pires & Branco 2010). The undercut must add no disbelief.",
         today="PASS", attack="PASS",
         why="0.882 falls to 392/457 (0.858) in 1936 and 672/787 (0.854) in 1986 to 2000, the lowest; established throughout (theorem laws_established, every "
             "year from 1900). The disbelief in the row is Weldon's contradiction (case G11), not Fisher's undercut, which adds none. "
             "Today's core cannot state Fisher and stays at 14/17."),
    dict(id="G4", title="Fisher 1936 lowers the weight of Mendel's own paper", year="1936",
         probes="undercut of one evidence item; timing from the attacker's year",
         correct="The weight of Mendel's counts as evidence should fall without vanishing: 'the data of most, if not all, of the experiments "
                 "have been falsified so as to agree closely with Mendel's expectations' (Fisher 1936, quoted in Pires & Branco 2010). A "
                 "second analysis that finds the same (Edwards 1986) should take a little more.",
         today="INEXPRESSIBLE", attack="PASS", today_text=CANT + "the 1866 item keeps 7/10.",
         why="7/10 to 7/20 in 1936, not before; 7/30 in 1986. How far it falls is the kind chosen for the re-analyses: 7/20 as observational, "
             "7/100 as meta-analysis (theorem fisher_kind). No kind fits a re-analysis. Fisher's paper was itself 'mostly overlooked' until "
             "about 1964 (Pires & Branco 2010); the attack counts in full from 1936 all the same."),
    dict(id="G5", title="The replies of 2001 and 2007 restore the paper", year="2007",
         probes="attack on an attack; never above the un-attacked value",
         correct="The 1866 item should come most of the way back and never exceed its original weight: 'Mendel did not fabricate his data' "
                 "(Fairbanks & Rytting 2001); the 'allegation of deliberate falsification can finally be put to rest' (Hartl & Fairbanks "
                 "2007, PMID 17384156, sentence found by search).",
         today="INEXPRESSIBLE", attack="PASS", today_text=CANT + "the 1866 item keeps 7/10.",
         why="7/30 to 77/150 (2001) to 7/12 (2007), below 7/10. Proved for every year and depth: the replies never lower the laws "
             "(replies_never_lower) and the laws never exceed their own evidence (laws_never_above). The replies deny fraud; they do not deny "
             "that the fit is too good (Pires & Branco 2010 on Franklin et al. 2008), so 'most of the way back' is the aim's doing."),
    dict(id="G6", title="Pires and Branco 2010: the bias is real, the fraud is not", year="2010",
         probes="a new paper for the attacker after the replies",
         correct="Live debate about the data. Direction: the 1866 item should not gain in 2010, and should stay above its 1936 "
                 "level: 'a certain unconscious bias was systematically introduced' and the model 'does not offend Fisher's analysis' "
                 "(Pires & Branco 2010).",
         today="INEXPRESSIBLE", attack="PASS", today_text=CANT + "the 1866 item keeps 7/10.",
         why="7/12 to 91/160 (0.583 to 0.569), above 7/20. Right, but it depends on the aim of the replies: aimed at the attack (as here) the "
             "replies of 2001 and 2007 also discount the 2010 paper written after them; aimed at Fisher's 1936 paper they do not, and the item "
             "is 49/220, below its 1936 level (theorem reply_aimed_four_ways)."),
    dict(id="G7", title="Is 'Mendel's data are too good' itself contested?", year="2022",
         probes="can the system say a debate is live",
         correct="Contested: statisticians uphold the too-close fit (Edwards 1986; Pires & Branco 2010), geneticists reject falsification "
                 "(Fairbanks 2022, PMID 35414696), and the matter is still argued (Radick 2022, PMID 35313209).",
         today="PASS", attack="SILENT",
         why="With the replies as an attack on the attack, as the design asks, nothing reads contested: Fisher's statement is 'unsupported' (3/4, 0) and the "
             "replies' statement 'established' (9/11, 0) on three reviews sharing an author. Today's core says 'contested' (6/17, 9/17) if the replies are "
             "entered as refuting items of Fisher's statement; the prototype says the same if they are entered as a contradiction (theorems debate_not_visible, today_says_contested)."),
    dict(id="G8", title="Monaghan and Corcos 1987 on Tschermak", year="1987",
         probes="a paper that disputes an author's understanding, not his counts: is it an attack on the evidence?",
         correct="No. Tschermak's paper reports dominant to recessive 'about 3:1' and says the results 'confirm ... Mendel's teachings' (read "
                 "in translation). What is disputed is his understanding and his standing as a rediscoverer (Monaghan & Corcos 1987, PMID "
                 "3302014; Simunek et al. 2011, PMID 21972912; Harwood 2000, PMID 11147092). Nobody disputes the counts. So the item must "
                 "keep its weight, the laws must not move, and the dispute should stand as a statement of its own.",
         today="PASS", attack="PASS",
         why="Held as its own statement and aimed at nothing, it reads 'unsupported' at 3/5 and the laws and the item do not move: right in "
             "both systems. REVIEW: the first version entered it as an undercut of the item. The prototype takes that without complaint "
             "(problems and notes empty): the item falls 7/10 to 7/25, the laws 0.854 to 0.811, and on the thin record of case G10 they read "
             "'unsupported' from 1986 for ever (theorem gloss_costs). The right answer here is the curator's doing; nothing checks what an "
             "attacking paper disputes."),
    dict(id="G9", title="Leave each attack out in turn", year="1936, 1986 and 2022",
         probes="does any one attack or reply decide the verdict",
         correct="No single attack or reply should change the verdict on the laws in any year: Mendel's laws were not in doubt in 1936 "
                 "or in 1986, whatever one polemic of 1902 said.",
         today="PASS", attack="FAIL",
         why="With Bateson's 1902 reply left out, the laws read 'unsupported' from 1936 to 2000 (49/62, then 84/107: 0.790, 0.785) and come "
             "back in 2001 only because the replies to Fisher arrive. Every other row is established in every cell (theorems "
             "leave_one_attack_out, leave_one_debate_paper_out). Weldon's contradiction alone does not flip anything; it takes Fisher's "
             "undercut on top. Today's core cannot state the undercut, so it stays established with Weldon in or out. No cycle (depth_free)."),
    dict(id="G10", title="A thin record: leave one 1900 paper out", year="1990",
         probes="a verdict that flips on one paper",
         correct="Still established: the laws do not rest on any one paper of 1900.",
         today="FAIL", attack="FAIL",
         why="With de Vries, Correns or Tschermak 1900 left out, the prototype reads 'unsupported' from 1986 to 2000: 1372/1717 (0.7991), "
             "one part in a thousand short. Today's core is worse: with Weldon as a refuting item and nothing to answer him it reads "
             "'unsupported' (7/9) from 1902 for ever (theorem thin_record). The record is thin by construction: the supporting side stops "
             "at 1900, and no later confirmation of the laws is entered."),
    dict(id="G11", title="Weldon 1902: the laws attacked in print, and defended the same year", year="1902",
         probes="contradiction of a whole statement; a reply in the same year; timing with no date",
         correct="The rediscovered laws were not left alone. Weldon 1902 argued they 'do not hold universally' even for Mendel's own pea "
                 "characters (read); historians call this 'mathematically sophisticated attacks on Mendel's claims by Pearson and Weldon' "
                 "(Sloan 2000, PMID 11147093). Bateson answered within months: 'baseless and for the most part irrelevant' (read). The laws "
                 "were not overturned; by 1904 Pearson 'accepted the fundamental idea of Mendel' (Magnello 1998, PMID 11619806). Expect: "
                 "some disbelief from 1902 and not before, less with Bateson's reply than without, never contested or refuted, still "
                 "established.",
         today="PASS", attack="PASS",
         why="1901: (28/31, 0). 1902: (112/127, 3/127), established; without Bateson's reply (14/17, 3/34), which is also what today's core "
             "gives with Weldon as a refuting item. Disbelief stays below 1/20 in every year (theorem laws_disbelief_small). Today's core "
             "reaches the right verdict but cannot state the reply. The same paper also holds the first test of fit of Mendel's counts, "
             "thirty-four years before Fisher; a paper with two findings can only be entered twice (theorem weldon_two_findings)."),
]


def get(url, timeout=60):
    return urllib.request.urlopen(urllib.request.Request(url, headers=UA), timeout=timeout).read().decode("utf-8", "replace")


def epmc(query, result_type="core"):
    url = ("https://www.ebi.ac.uk/europepmc/webservices/rest/search?query=" + urllib.parse.quote(query)
           + f"&format=json&resultType={result_type}&pageSize=2")
    time.sleep(0.15)
    return json.loads(get(url))


def norm(s, tags=True):
    s = html.unescape(re.sub(r"<[^>]+>", "", s or "") if tags else s or "")
    return re.sub(r"\s+", " ", s.replace("’", "'").replace("‘", "'").replace("“", '"').replace("”", '"')).lower()


def verify():
    bad = 0

    def report(ok, what):
        nonlocal bad
        bad += 0 if ok else 1
        print(("  ok   " if ok else "  FAIL ") + what)

    report(epmc(f'PMCID:PMC2124874 AND "{CONTROL}"', "lite")["hitCount"] == 0, f"control phrase '{CONTROL}' finds nothing")
    for p in PAPERS:
        print(f"{p['pmid'] or p.get('doi') or 'no id'}  {p['author']} {p['year']}")
        if p["pmid"]:
            res = epmc(f"EXT_ID:{p['pmid']} AND SRC:MED")["resultList"]["result"]
            if len(res) != 1:
                report(False, "not found in Europe PMC")
                continue
            x = res[0]
            ji = x.get("journalInfo", {})
            cite = f"{ji.get('journal', {}).get('medlineAbbreviation')} {ji.get('volume')}:{(x.get('pageInfo') or '').split('-')[0]}"
            report(x.get("pubYear") == str(p["year"]), f"year {x.get('pubYear')}")
            report(norm(x.get("authorString", "")).startswith(norm(p["author"])), f"first author {x.get('authorString', '')[:30]}")
            report(cite == p["journal"], f"citation {cite}")
            if "quote" in p:
                report(norm(p["quote"]) in norm(x.get("abstractText")), "quote is in the abstract")
        elif "doi" in p:
            m = json.loads(get("https://api.crossref.org/works/" + urllib.parse.quote(p["doi"], safe="/")))["message"]
            year = (m.get("issued", {}).get("date-parts") or [[None]])[0][0]
            report(year == p["year"], f"Crossref year {year}: {(m.get('title') or [''])[0][:60]}")
            if "xref_quote" in p:
                report(norm(p["xref_quote"]) in norm(m.get("abstract")), "quote is in the Crossref abstract")
        if "phrases" in p:
            pmc, phrases = p["phrases"]
            for ph in phrases:
                report(epmc(f'PMCID:{pmc} AND "{ph}"', "lite")["hitCount"] == 1, f"full text of {pmc} contains '{ph}'")
        if "page" in p:
            url, text = p["page"]
            try:
                # a plain-text scan has stray "<" and ">" from the OCR: do not strip tags there
                report(norm(text) in norm(get(url, 180), tags=not url.endswith(".txt")), f"page contains '{text[:50]}'")
            except Exception as e:  # a publisher may refuse; say so
                report(False, f"page not fetched: {e}")
    print("verify: " + ("all checks passed" if bad == 0 else f"{bad} check(s) FAILED"))
    return bad == 0


def lean_items():
    text = (ROOT / LEAN).read_text()
    return Counter((int(a), int(b), c) for a, b, c in
                   re.findall(r"\{ pmid := (\d+), year := (\d+), kind := \.(\w+)", text))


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


def write(name, cols, rows):
    with open(OUT / name, "w", newline="") as f:
        w = csv.writer(f, delimiter="\t", lineterminator="\n")
        w.writerow(cols)
        w.writerows(rows)
    print(f"wrote {OUT / name} ({len(rows)} rows)")


def main():
    args = [a for a in sys.argv[1:] if a != "--verify"]
    if "--verify" in sys.argv and not verify():
        sys.exit(1)

    entered = Counter((p["pmid"], p["year"], p["kind"]) for p in PAPERS if p["entered"])
    if entered != lean_items():
        sys.exit(f"the Lean file and PAPERS disagree: {sorted((entered - lean_items()) + (lean_items() - entered))}")

    obs = {}
    for line in lean_output(args[0] if args else None).splitlines():
        if line.startswith("OBS\t"):
            _, case, col, text = line.split("\t", 3)
            obs.setdefault((case, col), []).append(text)
    used = set()

    def observed(c, col):
        used.add((c["id"], col))
        return " | ".join(obs[(c["id"], col)])

    OUT.mkdir(parents=True, exist_ok=True)
    write("record.tsv",
          ["pmid", "year", "first_author", "journal", "kind", "statement", "direction", "finding", "verified", "how_verified"],
          [[p["pmid"], p["year"], p["author"], p["journal"] + (f", doi:{p['doi']}" if "doi" in p else ""), p["kind"],
            p["statement"], p["direction"], p["finding"], p["verified"], p["how"]] for p in PAPERS])
    write("attacks.tsv",
          ["attack_id", "attacker_statement", "target", "type", "paper", "quote_or_paraphrase", "verified"],
          [[a["id"], a["attacker"], a["target"], a["type"], a["paper"], a["quote"], a["verified"]] for a in ATTACKS])
    rows = []
    for c in CASES:
        today = c.get("today_text") or observed(c, "today")
        rows.append([c["id"], c["title"], c["probes"], c["year"], c["correct"], today, c["today"],
                     c.get("end_year", NA), c.get("mark_end_year", NA), observed(c, "attack"), c["attack"], c["why"]])
    if set(obs) - used:
        sys.exit(f"OBS lines not used: {sorted(set(obs) - used)}")
    write("cases.tsv",
          ["id", "title", "probes", "year_asked", "correct", "observed_today", "mark_today", "observed_end_year",
           "mark_end_year", "observed_attack", "mark_attack", "why"], rows)
    for col, key in (("today", "today"), ("end year", "mark_end_year"), ("attack", "attack")):
        print(f"{col}: " + ", ".join(f"{k} {v}" for k, v in sorted(Counter(c.get(key, NA) for c in CASES).items())))


if __name__ == "__main__":
    main()
