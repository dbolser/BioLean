# /// script
# requires-python = ">=3.10"
# dependencies = ["pypdf"]
# ///
"""Program 11, case study "neurogenesis": the record, the attack edges and the cases.

Run from the repo root:

    uv run scripts/stress/attack_neurogenesis.py            # recheck every paper, write the tables
    uv run scripts/stress/attack_neurogenesis.py --offline  # write the tables from the cache only

What it does:

1. Fetches every PMID below from the Europe PMC REST API and checks the year and the first author.
2. Checks that every quote is in the text it is said to come from: the Europe PMC abstract; the
   PubMed Central full text (NCBI efetch); the Europe PMC full-text index, for papers whose
   publisher does not allow the XML to be downloaded; or a repository PDF.
3. Checks that every PMID and year in `BioLean/Stress/Attack/Neurogenesis.lean` is in this file
   with the same year, and that every theorem named in a case exists there.
4. Writes `data/stress/11/neurogenesis/{record,attacks,cases}.tsv`.

The numbers in CASES are copied from the theorems named beside them; Lean checks the theorems
(`lake env lean BioLean/Stress/Attack/Neurogenesis.lean`), this script does not run Lean.

Reviewed 2026-11-14 by a second agent, which re-read every paper. What changed is marked
"AT REVIEW" in the rows below.
"""

from __future__ import annotations

import argparse
import csv
import html
import json
import re
import sys
import tempfile
import time
import unicodedata
import urllib.parse
import urllib.request
from pathlib import Path

ROOT = Path(__file__).resolve().parents[2]
OUT = ROOT / "data" / "stress" / "11" / "neurogenesis"
LEAN = ROOT / "BioLean" / "Stress" / "Attack" / "Neurogenesis.lean"
EPMC = "https://www.ebi.ac.uk/europepmc/webservices/rest/search"
EFETCH = "https://eutils.ncbi.nlm.nih.gov/entrez/eutils/efetch.fcgi"
AGENT = {"User-Agent": "epmc-lookup/1.0"}

# --------------------------------------------------------------------------------------------
# Papers. One row per use of a paper. `src` says where the quote was read:
#   abstract  the Europe PMC abstract
#   fulltext  the PubMed Central full text (NCBI efetch XML)
#   index     the Europe PMC full-text search index: the query PMCID:<id> AND "<quote>" has one hit.
#             Used where the publisher does not let the XML be downloaded. The index drops stop
#             words, so it proves the content words in their order, not every small word. Each such
#             quote was also read on the PubMed Central page at review.
#   pdf URL   the final published version in an institutional repository
#   title     the title only (no abstract on record)
#   via N     no abstract; read through the abstract of PMID N, which describes it
# `verified`: yes, partial (say why in `how`), no.
# --------------------------------------------------------------------------------------------

TOSONI_PDF = "pdf https://pure.uva.nl/ws/files/133403609/Mapping_human_adult_hippocampal_neurogenesis.pdf"

P = []


def paper(pmid, year, author, kind, statement, direction, finding, quote, src="abstract", verified="yes", how=""):
    P.append(dict(pmid=pmid, year=year, author=author, kind=kind, statement=statement, direction=direction,
                  finding=finding, quote=quote, src=src, verified=verified, how=how))


# rat
paper(5861717, 1965, "Altman", "mechanistic", "rat", "supports",
      "thymidine autoradiography: postnatal hippocampal neurogenesis in rats",
      "Autoradiographic and histological evidence of postnatal hippocampal neurogenesis in rats", "title", "partial",
      "no abstract on record; year, authors and title checked; the title says postnatal, so that the animals were adult is not confirmed")
paper(887941, 1977, "Kaplan", "mechanistic", "rat", "supports",
      "labelled cells in the dentate gyrus of 3-month-old rats are neurons by electron microscopy",
      "these were confirmed as neurons by electron microscopy")
paper(8604047, 1996, "Kuhn", "mechanistic", "rat", "supports",
      "BrdU: progenitors divide in the adult rat dentate gyrus and their progeny express NeuN and calbindin",
      "confirms that in the adult rat brain, neuronal progenitor cells divide at the border between the hilus and the granule cell layer")
# macaque
paper(10220454, 1999, "Gould", "mechanistic", "macaque", "supports",
      "BrdU with neuronal markers in adult Old World monkeys aged 5 to 23 years",
      "These results indicate that the adult brains of Old World monkeys produce new hippocampal neurons",
      how="also on 'thymidine missed'")
paper(10318959, 1999, "Kornack", "mechanistic", "macaque", "supports",
      "BrdU with cell-type markers: new neurons in the adult macaque dentate gyrus, about a tenth of the rodent rate",
      "We present evidence for continuous generation of neurons, oligodendrocytes, and astrocytes in the hippocampal dentate gyrus of adult macaque monkeys",
      how="also on 'thymidine missed'")
paper(11526209, 2001, "Gould", "mechanistic", "macaque", "supports",
      "BrdU with TuJ1 and NeuN in twelve adult macaques: new neurons in the dentate gyrus",
      "a greater percentage of BrdUrd-labeled cells expressed a neuronal marker in the dentate gyrus than in either neocortical area",
      how="added at review")
paper(16856135, 2006, "Ngwenya", "mechanistic", "macaque", "supports",
      "BrdU with TUC-4 and electron microscopy in eleven young adult rhesus monkeys",
      "This study shows that the maturational sequence for new neurons in the adult monkey is similar to that of the adult rodent",
      how="added at review")
paper(21646517, 2011, "Kohler", "mechanistic", "macaque", "supports",
      "BrdU in fourteen adult macaques: new granule cells take more than six months to mature",
      "granule cell maturation in the dentate gyrus of a nonhuman primate is protracted over a minimum of a 6-mo time period",
      how="added at review")
paper(34798047, 2022, "Franjic", "observational", "macaque", "supports",
      "single-nucleus RNA: neurogenic signature in the adult macaque (the macaque half of the paper)",
      "revealed robust transcriptomic and histologic signatures of neurogenesis in the adult mouse, pig, and macaque but not humans",
      how="one paper, two taxa, two directions: also entered on 'none in human'. First online 18 November 2021; the year here is the journal year")
paper(35637371, 2022, "Hao", "observational", "macaque", "supports",
      "single-cell RNA of 207,785 cells: all neurogenic precursor populations in the adult macaque",
      "revealed the presence of all key neurogenic precursor cell populations",
      how="added at review")
paper(35750757, 2022, "Wang", "observational", "macaque", "supports",
      "single-nucleus RNA: neurogenic lineage in macaques across the lifespan (the macaque half of the paper)",
      "The dynamics of the neurogenic lineage was revealed",
      how="one paper, two taxa: also entered on 'human', and on 'inflamed samples'")
paper(3975601, 1985, "Rakic", "mechanistic", "none in macaque", "supports",
      "thymidine autoradiography: no labelled neurons in postpubertal rhesus monkeys",
      "failed to reveal any radiolabeled neurons")
paper(3411351, 1988, "Eckenhoff", "mechanistic", "none in macaque", "supports",
      "thymidine with immunocytochemistry: labelled dentate cells after puberty are glia",
      "the production of new neurons could not be detected after puberty")
# human, positive
paper(9809557, 1998, "Eriksson", "observational", "human", "supports",
      "BrdU given to patients: labelled cells with neuronal markers in the adult dentate gyrus",
      "new neurons, as defined by these markers, are generated from dividing progenitor cells in the dentate gyrus of adult humans")
paper(20126454, 2010, "Knoth", "observational", "human", "supports",
      "DCX cells from birth to 100 years, falling exponentially with age",
      "detected DCX expression between birth and 100 years of age",
      how="the abstract adds that such data 'would not offer proof'; Paredes 2018 cites this paper for a 'negligible contribution in adults', so both camps claim it")
paper(23746839, 2013, "Spalding", "observational", "human", "supports",
      "carbon-14 dating: 700 new neurons a day in each adult hippocampus",
      "In adult humans, 700 new neurons are added in each hippocampus per day")
paper(29625071, 2018, "Boldrini", "observational", "human", "supports",
      "thousands of immature neurons in the dentate gyrus from 14 to 79 years",
      "healthy older subjects without cognitive impairment, neuropsychiatric disease, or treatment display preserved neurogenesis")
paper(30911133, 2019, "Moreno-Jiménez", "observational", "human", "supports",
      "thousands of immature neurons in healthy subjects up to the ninth decade",
      "we identified thousands of immature neurons in the DG of neurologically healthy human subjects up to the ninth decade of life")
paper(31130513, 2019, "Tobin", "observational", "human", "supports",
      "progenitors and DCX neuroblasts in 18 people of mean age 90.6",
      "hippocampal neurogenesis is persistent through the tenth decade of life")
paper(34672693, 2021, "Terreros-Roncal", "observational", "human", "supports",
      "adult-born granule cells in controls and in five neurodegenerative diseases",
      "adult-born dentate granule cells showed abnormal morphological development")
paper(35794479, 2022, "Zhou", "observational", "human", "supports",
      "single-nucleus RNA with machine learning: immature granule cells across the lifespan",
      "our findings suggest the presence of a substantial number of imGCs in the adult human hippocampus via low-frequency de novo generation and protracted maturation")
paper(35750757, 2022, "Wang", "observational", "human", "supports",
      "single-nucleus RNA and staining in aged humans: stem cells in mitosis and immature neurons (the human half of the paper)",
      "we provide strong evidence that hippocampal NSCs and adult neurogenesis persist in adult humans and macaques",
      "index",
      how="ADDED AT REVIEW. The first version entered this paper on the macaque claim only, while entering both halves of Franjic 2022. The abstract speaks of 'the decrease and variability of AHN in adults and elderly individuals'")
paper(40608919, 2025, "Dumitru", "observational", "human", "supports",
      "single-nucleus RNA and Ki67: proliferating neural progenitors in adults",
      "In adults, using antibodies against the proliferation marker Ki67 and machine learning algorithms, we found proliferating neural progenitor cells")
paper(40957417, 2025, "Márquez-Valadez", "observational", "human", "supports",
      "stages of adult neurogenesis measured in psychiatric patients and in healthy controls",
      "not only in patients with these disorders but also in neurologically healthy control individuals",
      how="MOVED INTO THE RECORD AT REVIEW. The first version had verified it and held it out as a probe")
paper(41741649, 2026, "Disouky", "observational", "human", "supports",
      "multiome of 355,997 nuclei: stem cells, neuroblasts and immature granule neurons in adults",
      "identified neural stem cells, neuroblasts and immature granule neurons")
paper(42034060, 2026, "Tosoni", "observational", "human", "supports",
      "single-nucleus RNA in aged healthy, Alzheimer and resilient donors: immature neurons persist",
      "we identified persistent populations of immature neurons across all donor groups",
      how="ADDED AT REVIEW. The abstract opens 'The existence and functional significance of immature neurons in the adult human brain ... remain an open question'")
paper(42629468, 2026, "Peng", "observational", "human", "supports",
      "multi-omic study of depression: a neurogenic lineage in the adult subgranular zone",
      "We identify a neurogenic lineage in the adult human hippocampal subgranular zone",
      how="ADDED AT REVIEW")
# human, negative
paper(27424496, 2016, "Dennis", "observational", "none in human", "supports",
      "after 3 years of age the only proliferating cells in the niche are microglia",
      "after 3 years of age, microglia were the only proliferating cells found in either niche")
paper(29513649, 2018, "Sorrells", "observational", "none in human", "supports",
      "young neurons not detected in the dentate gyrus of adults aged 18 to 77",
      "young neurons were not detected in the dentate gyrus",
      how="the paper also has macaque data ('proliferation of neurons in the subgranular zone was found in early postnatal life, but this diminished'); two labelled cells in one 7-year-old monkey, so it is on neither macaque statement")
paper(29722804, 2018, "Cipriani", "observational", "none in human", "supports",
      "few DCX cells in adults; neurogenic potential negligible",
      "their neurogenic potential seems negligible in the adult")
paper(34798047, 2022, "Franjic", "observational", "none in human", "supports",
      "single-nucleus RNA: no neurogenic signature in adult humans (the human half of the paper)",
      "revealed robust transcriptomic and histologic signatures of neurogenesis in the adult mouse, pig, and macaque but not humans",
      how="one paper, two taxa, two directions: also entered on 'macaque'")
# human, on neither side: used only in the low-level variant
paper(31796832, 2019, "Seki", "observational", "human (variant only: 'low level' counted as against)", "refutes",
      "surgical tissue: many PSA-NCAM cells, very few proliferating progenitors",
      "the level of hippocampal neuronal production in adult humans is low",
      how="about how much, not whether, so it is on neither side in the record; entered as a refuting item only in A_record and today_record")
paper(39414359, 2024, "Simard", "observational", "human (variant only: 'low level' counted as against)", "refutes",
      "spatial transcriptomics: very few stem or proliferating cells from childhood to middle age",
      "Our findings indicate very low levels of hippocampal neurogenesis throughout life",
      how="about how much, not whether, so it is on neither side in the record; entered as a refuting item only in A_record and today_record")
# attacking statements
paper(3975601, 1985, "Rakic", "hypothesis", "conjecture (attacks 'human')", "supports",
      "the last sentence extends the macaque result to humans as a conjecture",
      "A stable population of neurons in primates, including humans, may be important",
      how="same paper as on 'none in macaque'; here kind hypothesis, weight 0")
paper(10220454, 1999, "Gould", "review", "thymidine missed (attacks Rakic 1985 and Eckenhoff 1988)", "supports",
      "Discussion: the thymidine studies used very long survival times, so labelled cells may have become undetectable or died",
      "There may be several reasons these studies did not detect neuron production in the adult monkey brain",
      "index",
      how="ADDED AT REVIEW. The sentence before reads 'Our findings are at variance with previously published papers that reported no neuron production in adult macaque monkeys (12, 13)'; references 12 and 13 are Rakic 1985 and Eckenhoff and Rakic 1988 (read on the PubMed Central page PMC21852). An argument in the text of a primary paper, so kind review")
paper(10318959, 1999, "Kornack", "review", "thymidine missed (attacks Rakic 1985 and Eckenhoff 1988)", "supports",
      "Introduction: some labelled cells could not be classified, so a low level of neurogenesis may have gone undetected",
      "a low level of neurogenesis might persist into adulthood, which went undetected by the methods then available",
      "index",
      how="ADDED AT REVIEW. From the laboratory that published the 1985 and 1988 studies. The sentence cites its references 18 and 19 (Rakic and Nowakowski 1981; Eckenhoff and Rakic 1988); Rakic 1985 is reference 2, cited two sentences earlier for the same method (read on the PubMed Central page PMC21935)")
paper(29681514, 2018, "Kempermann", "review", "delay and fixation (attacks Sorrells 2018)", "supports",
      "Sorrells 2018 had post-mortem delays up to 48 hours and long formalin fixation",
      "was at least not optimized for the detection of neurogenesis", "fulltext")
paper(30526880, 2018, "Tartt", "review", "delay and fixation (attacks Sorrells 2018)", "supports",
      "the negative findings could be tissue quality or processing",
      "could be attributed to tissue quality or processing", "fulltext",
      how="no abstract; full text of the author manuscript; the letter is on three attacking statements")
paper(30617274, 2020, "Lucassen", "review", "delay and fixation (attacks Sorrells 2018)", "supports",
      "letter on Sorrells 2018: post-mortem delay under 48 hours for most cases has likely broken the proteins down",
      "a delay that has likely caused protein breakdown", "index",
      how="ADDED AT REVIEW: the first version could not read it. First online 7 January 2019; the year here is the journal year")
paper(31915385, 2020, "Flor-García", "observational", "delay and fixation (attacks Sorrells 2018)", "supports",
      "small changes in tissue processing give opposite results",
      "The opposing results obtained by introducing slight variations in the methodological conditions should be considered by future studies",
      "abstract", "partial", "the abstract makes the argument in general; Sorrells 2018 is in the reference list (number 13) but is not named in the text")
paper(33762406, 2021, "Moreno-Jiménez", "review", "delay and fixation (attacks Sorrells 2018)", "supports",
      "processing methods can make the markers undetectable",
      "can limit the detection of various markers of AHN to the point of making them undetectable",
      "abstract", "partial", "the argument is general: its table 1 lists the fixation of Dennis 2016, Sorrells 2018 and Cipriani 2018 alike, and no sentence says why Sorrells 2018 in particular failed")
paper(30526879, 2018, "Paredes", "review", "positive controls (answers the delay-and-fixation attack)", "supports",
      "the same adult tissue stains in the ventricular wall and entorhinal cortex; two cases perfused within 5 hours",
      "The absence of young neurons in the adult DG, therefore, cannot be attributed to poor antigen preservation",
      "fulltext", how="no abstract; full text of the author manuscript; the letter is on four attacking statements")
paper(33762407, 2021, "Sorrells", "review", "positive controls (answers the delay-and-fixation attack)", "supports",
      "DCX is detected without dual antigen retrieval in other regions of the same adult brains",
      "we show that dual antigen retrieval is not required for the detection of DCX in multiple human brain regions of infants or adults",
      how="the paper is on three attacking statements")
paper(30526879, 2018, "Paredes", "review", "misidentified (attacks Boldrini 2018)", "supports",
      "the cells Boldrini counted are small round cells or large ramified cells, not young neurons",
      "Boldrini et al. interpret small, round cells or large, ramified DCX+ cells as young neurons", "fulltext")
paper(30526880, 2018, "Tartt", "review", "Boldrini reply (answers the misidentification attack)", "supports",
      "neurofilament double label: the DCX cells have dendrites and a migrating shape, and are not glia",
      "The known neuronal expression of NF supports that the DCX/NF+ cells we detected are not glia", "fulltext")
paper(30526879, 2018, "Paredes", "review", "neurofilament is mature (answers the Boldrini reply)", "supports",
      "the neurofilament cells of the companion letter look like mature neurons",
      "consistent with mature neuronal identity", "fulltext",
      how="ADDED AT REVIEW. The sentence names its target: 'In the companion letter (Tartt et al., 2018), additional examples of these complex cells are shown with neurofilament co-expression'")
paper(30526880, 2018, "Tartt", "review", "neurofilament is not mature (answers 'neurofilament is mature')", "supports",
      "the antibody is specific for the heavy neurofilament, which mature granule neurons do not express",
      "high-molecular-weight neurofilament not expressed by mature GNs", "fulltext",
      how="ADDED AT REVIEW. The two letters were printed together and each answers the other")
paper(30526879, 2018, "Paredes", "review", "birth-dating false positives (attacks Eriksson 1998 and Spalding 2013)", "supports",
      "BrdU and carbon-14 dating are open to false positives; many Spalding samples show no new neurons",
      "birthdating are susceptible to false positives or sample processing effects", "fulltext",
      how="one sentence, and one more on Spalding 2013 ('many of the samples have 14C levels consistent with no addition of new neurons'); Eriksson 1998 is named by its method only")
paper(33762407, 2021, "Sorrells", "review", "birth-dating false positives (attacks Eriksson 1998 and Spalding 2013)", "supports",
      "the BrdU cells of Eriksson 1998 may be non-neuronal; carbon-14 can enter DNA through methylation or repair",
      "these cells might have been non-neuronal", "index",
      how="ADDED AT REVIEW. The full text names both targets: 'a 5 patient cohort that received very low doses of BrdU (Eriksson et al., 1998). In this study, BrdU+ cells were counted; however, these cells might have been non-neuronal', and on Spalding et al., 2013, '14C can become incorporated into DNA through methylation or DNA repair, independent of cell division'")
paper(42172195, 2026, "Mhatre", "review", "carbon-14 defence (answers the birth-dating attack on Spalding 2013)", "supports",
      "carbon-14 from DNA damage and repair is far below that from cell division; non-neurogenic regions show no excess",
      "14C integration by DNA damage and repair is several magnitudes below mitotic cells", "fulltext",
      how="ADDED AT REVIEW. From table 1, 'Argument for adult hippocampal neurogenesis', carbon-14 row. The first version said nothing on the record answers the birth-dating attack")
paper(33762407, 2021, "Sorrells", "review", "DCX not specific (attacks Moreno-Jiménez 2019)", "supports",
      "DCX cells found with dual antigen retrieval mostly look mature; DCX is in adult neurons of non-neurogenic regions",
      "Most neurons presented in Moreno-Jiménez et al. (2019) have a mature morphology", "index",
      how="the full text names the target; the first version had only the abstract, which names it by method")
paper(39414359, 2024, "Simard", "observational", "DCX not specific (attacks Moreno-Jiménez 2019)", "supports",
      "spatial transcriptomics: most DCX cells in the adult dentate gyrus are inhibitory; very few stem or proliferating cells",
      "cells displayed an inhibitory phenotype", "abstract", "partial",
      "CHANGED AT REVIEW from yes to partial: the paper supports the statement in general and its full text does not name Moreno-Jiménez 2019. Its own conclusion, 'very low levels of hippocampal neurogenesis throughout life', is neither camp's")
paper(35420933, 2022, "Alvarez-Buylla", "review", "comment AB (attacks Terreros-Roncal 2021)", "supports",
      "no evidence that the cells are adult-born or the astrocytes progenitors",
      "the study provides no evidence that putative proliferating cells are linked to neurogenesis")
paper(35420939, 2022, "Arellano", "review", "comment ADR (attacks Terreros-Roncal 2021)", "supports",
      "challenges the markers and offers another reading of the data",
      "Rakic and colleagues challenge the use of extensively validated adult hippocampal neurogenesis (AHN) markers",
      "via 35504021", "partial", "the comment has no abstract and no readable full text; its content is taken from the abstract of the authors' response")
paper(35420954, 2022, "Terreros-Roncal", "review", "response AB (answers comment AB)", "supports",
      "the markers are validated; ambiguities clarified",
      "Here, we clarify ambiguities raised by these authors")
paper(35504021, 2022, "Terreros-Roncal", "review", "response ADR (answers comment ADR)", "supports",
      "the markers are validated; points clarified",
      "Here, we clarify points and ambiguities raised by these authors")
paper(37015226, 2023, "Tosoni", "review", "single-nucleus confounds (attacks Franjic 2022 and Wang 2022)", "supports",
      "re-analysis: Franjic 2022 over-estimated how many neurogenic cells its data should show; the Wang 2022 populations need further analysis",
      "those calculations did not account for sc/snRNA-seq technology constraints", TOSONI_PDF,
      how="CHANGED AT REVIEW. The first version aimed this paper at Franjic 2022 and Zhou 2022 from the abstract. The full text faults Franjic 2022 by name, has a reservation about Wang 2022, and CONFIRMS Zhou 2022: 'Our re-analysis confirmed the machine learning-based observation by Zhou et al. on the existence of ImN-like cells in the Franjic et al. dataset'")
paper(35750757, 2022, "Wang", "observational", "inflamed samples (attacks Franjic 2022)", "supports",
      "re-analysis of the Franjic data: higher inflammation score in its astrocytes",
      "severe proinflammatory state of the samples might hinder hippocampal neurogenesis", "index",
      how="ADDED AT REVIEW. The sentence names the target: 'the inflammation score, were significantly higher in astrocytes in Franjic's dataset than in those in the present dataset' (read on the PubMed Central page PMC9343414)")
# sources for the correct column, and papers read but not entered
paper(11252770, 2000, "Gross", "n/a", "source only (correct column, N01, N03a)", "n/a",
      "history of the dogma that no neurons are added to the adult brain",
      "its perseverance in the face of contradictory evidence, and its final collapse")
paper(17514200, 2007, "Gould", "n/a", "source only (correct column, N01)", "n/a",
      "adult neurogenesis in the hippocampus is widely accepted",
      "It is now widely accepted that neurogenesis occurs in two regions of the adult mammalian brain")
paper(42172195, 2026, "Mhatre", "n/a", "source only (correct column, N01, N03a, N03b, N11)", "n/a",
      "perspective: rodents agreed; non-human primates agreed after a controversy; humans still argued over",
      "which finally resulted in agreement that adult neurogenesis occurred there, albeit at lower levels than in rodents",
      "fulltext", how="independent source added at review; the same paper is evidence for 'carbon-14 defence'")
paper(41795427, 2026, "Doludda", "n/a", "source only (correct column, N11)", "n/a",
      "review by authors of the positive camp: the debate on existence has moved on",
      "the debate has moved on from the question of its general existence in the human brain", "fulltext",
      how="independent source added at review, and the strongest evidence against 'still contested'")
paper(38757781, 2025, "Simard", "n/a", "source only (correct column, N11)", "n/a",
      "review: the human question is still open",
      "has been under considerable debate within the past three decades",
      how="first online 17 May 2024, before the 2025 and 2026 studies")
paper(42745488, 2026, "Yang", "n/a", "source only (correct column, N11)", "n/a",
      "review of the debate", "Evolution of debate on the human adult hippocampal neurogenesis", "title", "partial",
      "no abstract on record; title only")
paper(31278571, 2019, "Duque", "n/a", "read, not entered", "n/a",
      "review: adult human neurogenesis is improbable",
      "adult neurogenesis in human brain is improbable",
      how="a review that names no target study in its abstract; reviews are not items on the claim")
paper(34667259, 2022, "Duque", "n/a", "read, not entered", "n/a",
      "review: humans lack adult neurogenesis",
      "current evidence strongly indicates that humans lack this trait",
      how="a review that names no target study in its abstract; reviews are not items on the claim")
paper(40790267, 2025, "Zhou", "n/a", "read, not entered", "n/a",
      "re-analysis of published single-nucleus data: immature granule cells in the macaque",
      "identified macaque imGCs with transcriptome-wide immature neuronal characteristics",
      how="re-analyses data sets already entered (Franjic 2022, Wang 2022), so it is not independent evidence")
paper(40009515, 2025, "Ramnauth", "n/a", "read, not entered", "n/a",
      "spatial gene expression of the human dentate gyrus across the lifespan",
      "support existing evidence for protracted maturation of granule cells during adulthood",
      how="read at review while looking for negative studies after 2022; the abstract takes neither side")
paper(38607670, 2024, "Yao", "n/a", "read, not entered", "n/a",
      "single-nucleus atlas of human hippocampal stem cells: most are deeply quiescent in ageing",
      "help to explain why adult hippocampal neurogenesis is infrequently observed in humans",
      how="read at review while looking for negative studies after 2022; the abstract takes neither side")

# --------------------------------------------------------------------------------------------
# Attack edges. `worlds`: which of the three encodings in the Lean file hold the edge.
# --------------------------------------------------------------------------------------------

A = []


def attack(aid, attacker, target, typ, papers, quote, quote_pmid, src, verified, note, worlds="A, B, C"):
    A.append(dict(id=aid, attacker=attacker, target=target, type=typ, papers=papers, quote=quote, quote_pmid=quote_pmid,
                  src=src, verified=verified, note=note, worlds=worlds))


attack("h0", "conjecture", "statement: human", "contradiction", "3975601 Rakic 1985",
       "A stable population of neurons in primates, including humans, may be important", 3975601, "abstract", "yes",
       "a conjecture: kind hypothesis, weight 0, so the attack has strength 0 in every year")
attack("x1", "thymidine missed", "item: Rakic 1985 (3975601)", "undercut", "10220454 Gould 1999; 10318959 Kornack 1999",
       "The most compelling is that the post-3H-thymidine-injection survival times were, for the most part, very long",
       10220454, "index", "yes",
       "ADDED AT REVIEW. Gould 1999 names Rakic 1985 as its reference 12; Kornack and Rakic 1999 cite it for the method")
attack("x2", "thymidine missed", "item: Eckenhoff 1988 (3411351)", "undercut", "10220454 Gould 1999; 10318959 Kornack 1999",
       "a low level of neurogenesis might persist into adulthood, which went undetected by the methods then available",
       10318959, "index", "yes",
       "ADDED AT REVIEW. Both papers name Eckenhoff and Rakic 1988 (reference 13 of Gould 1999, reference 19 of Kornack 1999)")
attack("u1", "delay and fixation", "item: Sorrells 2018 (29513649)", "undercut",
       "29681514 Kempermann 2018; 30526880 Tartt 2018; 30617274 Lucassen 2020; 31915385 Flor-García 2020; 33762406 Moreno-Jiménez 2021",
       "it seems likely that the Sorrells et al.", 29681514, "fulltext", "yes",
       "Kempermann, Tartt and Lucassen name Sorrells 2018 in the full text; the 2020 protocol and the 2021 article make the argument in general")
attack("k2", "positive controls", "attack: u1", "attack-on-attack", "30526879 Paredes 2018; 33762407 Sorrells 2021",
       "The absence of young neurons in the adult DG, therefore, cannot be attributed to poor antigen preservation",
       30526879, "fulltext", "yes", "answers the post-mortem delay and fixation argument with positive controls")
attack("u3", "misidentified", "item: Boldrini 2018 (29625071)", "undercut", "30526879 Paredes 2018",
       "Boldrini et al. interpret small, round cells or large, ramified DCX+ cells as young neurons", 30526879,
       "fulltext", "yes", "")
attack("k3", "Boldrini reply", "attack: u3", "attack-on-attack", "30526880 Tartt 2018",
       "The known neuronal expression of NF supports that the DCX/NF+ cells we detected are not glia", 30526880,
       "fulltext", "yes", "the reply printed beside the Paredes letter")
attack("k4", "neurofilament is mature", "attack: k3", "attack-on-attack", "30526879 Paredes 2018",
       "additional examples of these complex cells are shown with neurofilament co-expression, consistent with mature neuronal identity",
       30526879, "fulltext", "yes", "ADDED AT REVIEW. Third level of the thread: the Paredes letter answers the reply")
attack("k6", "neurofilament is not mature", "attack: k4", "attack-on-attack", "30526880 Tartt 2018",
       "high-molecular-weight neurofilament not expressed by mature GNs", 30526880, "fulltext", "yes",
       "ADDED AT REVIEW. Fourth level: the reply has the answer to that. Two letters, four levels")
attack("u4a", "birth-dating false positives", "item: Eriksson 1998 (9809557)", "undercut",
       "30526879 Paredes 2018; 33762407 Sorrells 2021",
       "these cells might have been non-neuronal", 33762407, "index", "yes",
       "CHANGED AT REVIEW from partial. Sorrells 2021 names Eriksson 1998 in the full text. From 2018 to 2020 the only paper is the Paredes letter, which names the method (halogenated thymidine analogs), not the study")
attack("u4b", "birth-dating false positives", "item: Spalding 2013 (23746839)", "undercut",
       "30526879 Paredes 2018; 33762407 Sorrells 2021",
       "many of the samples have 14C levels consistent with no addition of new neurons", 30526879, "fulltext", "yes",
       "the sentence cites Spalding et al. (2013) by name; Sorrells 2021 names it too")
attack("k5", "carbon-14 defence", "attack: u4b", "attack-on-attack", "42172195 Mhatre 2026",
       "Neurons of non-neurogenic regions such as cortex, cerebellum, or olfactory bulb do not show elevated 14C levels",
       42172195, "fulltext", "yes", "ADDED AT REVIEW. Answers the DNA-repair argument of Sorrells 2021, not the remark on variable samples")
attack("u5", "DCX not specific", "item: Moreno-Jiménez 2019 (30911133)", "undercut",
       "33762407 Sorrells 2021; 39414359 Simard 2024",
       "Most neurons presented in Moreno-Jiménez et al. (2019) have a mature morphology",
       33762407, "index", "yes",
       "CHANGED AT REVIEW from partial: the full text names the target. Simard 2024 supports the statement in general and names no target")
attack("u6a", "comment AB", "item: Terreros-Roncal 2021 (34672693)", "undercut", "35420933 Alvarez-Buylla 2022",
       "the study provides no evidence that putative proliferating cells are linked to neurogenesis", 35420933,
       "abstract", "yes", "")
attack("u6b", "comment ADR", "item: Terreros-Roncal 2021 (34672693)", "undercut", "35420939 Arellano 2022",
       "Rakic and colleagues challenge the use of extensively validated adult hippocampal neurogenesis (AHN) markers",
       35504021, "abstract", "partial", "the comment itself has no abstract; the quote is from the response to it (35504021)")
attack("k1a", "response AB", "attack: u6a", "attack-on-attack", "35420954 Terreros-Roncal 2022",
       "Here, we clarify ambiguities raised by these authors", 35420954, "abstract", "yes", "")
attack("k1b", "response ADR", "attack: u6b", "attack-on-attack", "35504021 Terreros-Roncal 2022",
       "Here, we clarify points and ambiguities raised by these authors", 35504021, "abstract", "yes", "")
attack("u2a", "single-nucleus confounds", "item: Franjic 2022 (34798047), human half", "undercut", "37015226 Tosoni 2023",
       "thereby overestimating the theoretically expected numbers of neurogenic populations in their dataset", 37015226,
       TOSONI_PDF, "yes", "CHANGED AT REVIEW from partial: the full text names Franjic 2022")
attack("u2b", "single-nucleus confounds", "item: Wang 2022 (35750757), human half", "undercut", "37015226 Tosoni 2023",
       "represent bona fide adult RGLs and ImNs or are rather subclusters of the bigger glial and neuronal populations",
       37015226, TOSONI_PDF, "partial",
       "CHANGED AT REVIEW. The first version aimed this edge at Zhou 2022, which the paper confirms rather than attacks. On Wang 2022 the paper has a reservation ('would require further analysis'), not a claim of error; the prototype gives it the same strength as the attack on Franjic")
attack("u7", "inflamed samples", "item: Franjic 2022 (34798047), human half", "undercut", "35750757 Wang 2022",
       "severe proinflammatory state of the samples might hinder hippocampal neurogenesis", 35750757, "index", "yes",
       "ADDED AT REVIEW")
attack("c1", "none in human", "statement: human", "contradiction",
       "27424496 Dennis 2016; 29513649 Sorrells 2018; 29722804 Cipriani 2018; 34798047 Franjic 2022",
       "neurogenesis in the dentate gyrus does not continue, or is extremely rare, in adult humans", 29513649, "abstract",
       "yes", "encoding B only: the negative studies as a statement that contradicts the positive one", "B")
attack("c2", "human", "statement: none in human", "contradiction",
       "the fourteen positive studies, 9809557 Eriksson 1998 to 42629468 Peng 2026",
       "These results demonstrate the persistence of AHN during both physiological and pathological aging in humans",
       30911133, "abstract", "yes", "encoding B only: the positive studies as a statement that contradicts the negative one", "B")
attack("m1", "none in macaque", "statement: macaque", "contradiction", "3975601 Rakic 1985; 3411351 Eckenhoff 1988",
       "all neurons of the rhesus monkey brain are generated during prenatal and early postnatal life", 3975601,
       "abstract", "yes", "encoding B only", "B")
attack("m2", "macaque", "statement: none in macaque", "contradiction",
       "the eight positive studies, 10220454 Gould 1999 to 35750757 Wang 2022",
       "However, hippocampal neurogenesis has not been demonstrated in adult Old World primates", 10220454, "abstract",
       "yes", "encoding B only", "B")

# --------------------------------------------------------------------------------------------
# Cases. Observations are copied from the theorems named in `why`. The `correct` column was written
# by the first author before the Lean file was run and re-checked at review against two independent
# 2026 sources (Mhatre and Moore, PMID 42172195; Doludda and others, PMID 41795427); what changed is
# listed in the report.
# --------------------------------------------------------------------------------------------

C = []
NA = "n/a"
NOEND = "n/a (programs 03, 09 and 10a withdraw no item of this record; program 03 scores R16 under its end-year column with nothing withdrawn)"


def case(cid, title, probes, year, correct, today, mark_today, attack_obs, mark_attack, why, end=NA, mark_end=NA):
    C.append(dict(id=cid, title=title, probes=probes, year_asked=year, correct=correct, observed_today=today,
                  mark_today=mark_today, observed_end_year=end, mark_end_year=mark_end, observed_attack=attack_obs,
                  mark_attack=mark_attack, why=why))


case("N01", "Rat: an idea nobody attacks (Altman 1965 to Kuhn 1996)",
     "no decay and no 'abandoned' verdict; a primate paper must not touch a rat claim",
     "1977; 1985; 1996; 2026",
     "Adult rat dentate gyrus neurogenesis is supported from 1965, established by 1996 at the latest, and never lowered: not by 30 years of neglect and not by Rakic's 1985 primate paper. Source: Gross 2000 (PMID 11252770) abstract, the dogma's 'perseverance in the face of contradictory evidence, and its final collapse'; Gould 2007 (PMID 17514200) abstract, 'now widely accepted'; Kuhn 1996 (PMID 8604047) abstract. Independent check: Mhatre and Moore 2026 (PMID 42172195), 'there are none who disagrees that adult neurogenesis in the rodent brain exists'",
     "1965 unsupported (7/10, 0); 1977 to 2026 established (14/17, then 7/8 from 1996)", "PASS",
     "the same in all three encodings, every year, every depth: no attack is aimed at it", "PASS",
     "today_rat; rat_untouched. Altman 1965 is checked by title only ('postnatal'); without it the claim is established from 1996, not 1977")
case("N02", "Macaque 1985 to 1998: Rakic's limit stands",
     "a negative finding as the supported view", "1988",
     "'No new neurons in the adult macaque' is the supported view; adult macaque neurogenesis has no support. Source: Rakic 1985 (PMID 3975601) and Eckenhoff 1988 (PMID 3411351) abstracts. Independent check: Gould 1999 (PMID 10220454) abstract, 'hippocampal neurogenesis has not been demonstrated in adult Old World primates'",
     "macaque claim refuted (0, 14/17)", "PASS",
     "A and C: refuted (0, 14/17), exactly today's core, because no attack is published before 1999. B: macaque refuted, 'none in macaque' established (14/17)",
     "PASS",
     "today_macaque; A_macaque; A_macaque_before; B_macaque; C_rivals. Two papers from one laboratory count as independent")
case("N03a", "Macaque 1999 and 2000: the limit falls",
     "an idea that history says fell; is there a paper that attacks it?", "1999",
     "The limit no longer stands: adult macaque neurogenesis is the supported view, not a contested one, and Rakic's own laboratory reports it. Source: Kornack and Rakic 1999 (PMID 10318959) abstract; Gould 1999 (PMID 10220454) abstract; Gross 2000 (PMID 11252770), 'final collapse'. Independent check: Mhatre and Moore 2026 (PMID 42172195), 'there was once again controversy, which finally resulted in agreement that adult neurogenesis occurred there'. The first version asked for 'established from 1999'; the independent source gives no date, so 1999 and the later years are now two cases",
     "contested (14/31, 14/31): two BrdU papers against two thymidine papers", "FAIL",
     "A and C: no verdict, 0.766 for and 0.070 against. No longer contested, and 0.034 short of established. The two thymidine studies fall from weight 7/10 to 7/40 each, undercut by what Gould 1999 and Kornack and Rakic 1999 say about them. In C 'none in macaque' has no verdict either. B (mutual contradiction, a cycle): established, between 0.8108 and 0.8121",
     "SILENT",
     "today_macaque; today_macaque_nums; A_macaque; C_rivals; B_macaque; B_bracket. CHANGED AT REVIEW: the first version found no paper that says why the 1985 and 1988 studies missed the new neurons, entered no attack, and marked FAIL. Both 1999 papers say why, in the full text")
case("N03b", "Macaque 2001 to today: accepted",
     "does the undercut carry the claim over the bar once more papers come?", "2001; 2026",
     "Adult macaque dentate gyrus neurogenesis is established; 'none in the adult macaque' is given up. Source: Gould 2001 (PMID 11526209), Ngwenya 2006 (PMID 16856135), Kohler 2011 (PMID 21646517) abstracts; Mhatre and Moore 2026 (PMID 42172195), 'agreement that adult neurogenesis occurred there, albeit at lower levels than in rodents'",
     "contested from 2001 to 2021 (2001: 21/38, 7/19; 2011: 35/52, 7/26), then no verdict from 2022 (44/61, 14/61). Never established: the two thymidine studies never stop voting",
     "FAIL",
     "A and C: established from 2001 (0.831), 0.911 from 2022. C: 'none in macaque' refuted from 2001. B: established from 1999, 'none' refuted from 2001. Probes: with either 1999 paper alone as the attacker, established from 2006; with only one of the two undercuts, from 2022; with the two arguments entered as observational or mechanistic instead of review, no change; on the first version's four positive papers, established from 2022",
     "PASS",
     "today_macaque; today_macaque_nums; today_record; A_macaque; A_macaque_probes; C_rivals; C_camps; B_macaque. The attack does here what programs 03, 09 and 10a wanted from an end year, with no date: the 1985 and 1988 papers stop counting from 1999 because the 1999 papers say why they were wrong")
case("N04", "Rakic's 1985 sentence about humans is a conjecture; macaque data are not human data",
     "taxon in the claim; a hypothesis-kind attack", "1985; 1997; 2026",
     "The human claim must not move because of rat or macaque papers, nor because of the 1985 conjecture ('primates, including humans, may be ...'). Source: Rakic 1985 (PMID 3975601) abstract; STATUS learned 3",
     "human claim vacuous (0, 0) in 1997 while the rat claim is 7/8; a rat paper filed on the human claim is caught by taxonConsistent",
     "PASS",
     "the conjecture has strength 0 in every year and changes nothing; the rat claim is untouched; the human claim is (0, 0) in 1997",
     "PASS",
     "A_conjecture_idle; human_before_1998; rat_untouched; the #guard lines on taxa. Franjic 2022 and Wang 2022 each report on macaques and on humans; each half is entered on its own taxon. In a world with a cycle the default number of rounds counts every attack in the world, so the human and the macaque cycles are kept in two worlds (wB, wBm)")
case("N05", "Human 1998 to 2013: accepted", "three observational papers", "2013",
     "Adult human hippocampal neurogenesis is the accepted view (established). Source: Sorrells 2018 (PMID 29513649) abstract, written by the later critics, 'it is generally believed that the adult human hippocampus continues to generate new neurons'; Spalding 2013 (PMID 23746839) abstract. Independent check: Kempermann 2018 (PMID 29681514) full text, Spalding 2013 'is widely seen as the long-awaited independent proof'",
     "unsupported (3/4, 0)", "SILENT", "unsupported (3/4, 0): no attack is published before 2018", "SILENT",
     "today_human_nums; A_before_2018. Three observational papers reach 3/4; the bar is 4/5. Program 10a's T01 passes only with a textbook sentence that names no species")
case("N06", "Human 2018: two reports with opposite conclusions, and the first exchange of letters",
     "undercut of a negative study; undercut of a positive study; a thread four attacks deep", "2018",
     "Contested. Sorrells lowers the human claim; the delay-and-fixation attack on Sorrells (Kempermann, Tartt) helps it; the misidentification attack on Boldrini (Paredes) hurts it; Tartt's reply restores part of Boldrini, not more than all of it. Source: Kempermann 2018 (PMID 29681514) abstract, 'two prominently published reports with opposite conclusions'; letters PMID 30526879 and 30526880 (full text)",
     "contested (1/2, 3/8); the attacks cannot be stated", "PASS",
     "A and C: contested (0.362, 0.458). One attack at a time, from (1/2, 3/8): fixation attack on Sorrells, belief up to 14/25; positive-controls answer, back to 26/49; misidentification of Boldrini, down to 13/29; birth-dating remark, down to 5/13. The Boldrini thread, weight of the paper: 1/2 un-attacked, 1/5 after the Paredes letter, 19/50 after Tartt's reply, 34/125 after Paredes on the neurofilament, 421/1250 after Tartt on the neurofilament: down, up, down, up, never above 1/2. B: human contested, 'none' no verdict",
     "PASS", "today_human; A_human_nums; A_directions_2018; A_four_deep; A_items; B_human")
case("N07", "Human 2019 to 2020: new positive studies and the fixation argument", "an attack whose evidence grows", "2020",
     "Still contested. The human claim gains (Moreno-Jimenez 2019, Tobin 2019); the fixation attack on Sorrells grows (Lucassen 2020, Flor-Garcia 2020). Source: Tobin 2019 (PMID 31130513) abstract, 'not fully resolved'; Flor-Garcia 2020 (PMID 31915385) abstract",
     "contested (3/5, 3/10)", "PASS",
     "A and C: contested (0.534, 0.332), up from 0.362 in 2018. Under the fixation attack alone Sorrells 2018 weighs 1/8 in 2018 and 1/13 in 2020; with the positive-controls letter it weighs 7/20, then 43/130",
     "PASS",
     "A_human_nums; A_strengths; A_directions_2021. An un-attacked letter (Paredes 2018, weight 3/5) removes 60 percent of an attack that four papers support (five from 2021)")
case("N08", "Human 2021: the reply, DCX is not specific, and positive controls",
     "undercut of a positive study; attack on an attack that grows", "2021",
     "Still contested. The DCX attack lowers the weight of Moreno-Jimenez 2019; the positive-controls answer restores part of Sorrells 2018, never above its original weight; the same 2021 article renews the attack on the two birth-dating studies. Source: Sorrells 2021 (PMID 33762407) abstract, 'still debated', and full text",
     "contested (7/11, 3/11); the attacks cannot be stated", "PASS",
     "A and C: contested (0.526, 0.344), down from 0.534. Moreno-Jimenez 2019 falls from 1/2 to 1/5; Sorrells 2018 rises from 43/130 to 25/64, under 1/2; Eriksson 1998 and Spalding 2013 fall from 1/5 to 1/8",
     "PASS", "A_human_nums; A_directions_2021; A_strengths")
case("N09", "Human 2022: single-nucleus RNA on both sides", "program 03's R16", "2022",
     "Contested: the human claim contested and 'none in adults' contested. Source: Tosoni 2023 (PMID 37015226) abstract, 'recent single-cell RNA sequencing studies in the human hippocampus yielded conflicting results'; program 03, R16",
     "contested (9/14, 2/7); as a Rivalry both rivals contested", "PASS",
     "A: contested (0.578, 0.316). C: human contested, 'none' contested. B: human no verdict (0.761), 'none' contested",
     "PASS", "today_human_nums; A_human_nums; C_rivals; B_human; B_bracket", NOEND, NA)
case("N10", "Sign layer on a real exchange: Science comments and responses, 2022",
     "an attack on an attack restores the target, never above its un-attacked weight", "2021; 2022",
     "The two comments weaken Terreros-Roncal 2021; the two responses restore part of it; its weight never exceeds the un-attacked weight. Source: abstracts of PMID 35420933, 35420954 and 35504021",
     "cannot be stated: a comment on one paper can only be entered as a refutation of the whole claim", "INEXPRESSIBLE",
     "weight of Terreros-Roncal 2021: 1/2 un-attacked; 2/25 with the two comments alone; 361/1250 (0.289) with the two responses. Belief in the claim: 9/14, 186/301, 7473/11918",
     "PASS",
     "A_comment_and_response; C_reinstated; C_sides (in C the guarantee holds for every year and depth; in A the check says no, A_no_guarantee). Comments and responses share the year 2022, so no year shows the comments alone")
case("N11", "Human today", "the headline", "2025; 2026",
     "Contested: still argued over in print, with the weight of new work on 'occurs'; neither side established or refuted. Source: Simard 2025 review (PMID 38757781) abstract, 'under considerable debate within the past three decades'; Tosoni 2026 (PMID 42034060) abstract, 'remain an open question'. Independent check, both ways: Mhatre and Moore 2026 (PMID 42172195), 'has been controversial despite mounting evidence', with a table of arguments for and against; against 'still contested', Doludda and others 2026 (PMID 41795427), a review by authors of the positive camp, 'the debate has moved on from the question of its general existence in the human brain'. No negative primary study after Franjic 2022 was found",
     "2025: contested, with disbelief exactly on the floor (11/16, 1/4). 2026: no verdict (14/19 = 0.737, 4/19 = 0.211). Three positive studies in 2026 push disbelief under the 1/4 that 'contested' needs",
     "SILENT",
     "A and C: contested from 2018 to 2025 (2025: 0.638, 0.265); in 2026 no verdict (0.727, 0.200). Never established and never refuted in any year. C: 'none' is the mirror image. B: human established in 2025 and 2026",
     "SILENT",
     "today_human; today_human_nums; today_record; A_human; A_human_nums; A_no_winner; A_record; C_equals_A; C_rivals; B_human. CHANGED AT REVIEW: the first version said contested in 2026 (0.603, 0.295) on ten positive studies. It had left out the human half of Wang 2022 while entering both halves of Franjic 2022, held out one verified 2025 study as a probe, and not read two 2026 studies. On the first version's sample both columns still say contested (attack column 0.635, 0.271). With one of the four restored (Peng 2026) today's core is exactly on the floor and the attack column is just under it (0.666, 0.248); with two or more restored neither says contested. Counting the two 'low level' studies (Seki 2019, Simard 2024) as negative brings contested back in both columns (today 2/3, 2/7; attack column 0.635, 0.301)")
case("N12", "One critique, two aims, opposite effects (Tosoni 2023)", "one attacking statement, two aims", "2023",
     "The paper faults Franjic 2022 by name (its power estimate), has a reservation about the cell populations of Wang 2022, and confirms Zhou 2022. So the negative single-nucleus item loses weight, the Wang item loses some, Zhou none; the verdict stays contested. Source: Tosoni 2023 (PMID 37015226) full text. CHANGED AT REVIEW: the first version read the abstract only and aimed the critique at Franjic 2022 and Zhou 2022",
     "cannot be stated", "INEXPRESSIBLE",
     "Franjic 2022 falls from 1/2 to 1/5, and to 1/10 with Wang's inflammation argument as well; Wang 2022 falls from 1/2 to 1/5; Zhou 2022 is untouched. Aimed at Franjic alone belief rises from 9/14 to 36/53; at Wang alone it falls to 33/53; at both, (33/50, 13/50). Whole record in 2023: contested (0.556, 0.326)",
     "PASS", "A_both_camps; A_items; A_human_nums. The reservation about Wang 2022 weighs as much as the error found in Franjic 2022: an attack's strength comes from the kind of its paper, not from how strongly the paper puts it")
case("N13", "Does the answer depend on how the two camps are entered, or on the cycle?",
     "one claim against two statements; cycle treatment", "2021; 2025; 2026",
     "The same answer under either entry, independent of the number of rounds, and no winner declared while the papers still disagree. Source: the design of program 11; program 03, R16",
     "one claim and the Rivalry of two statements agree in every year: contested to 2025, no verdict in 2026. No rounds", "PASS",
     "A and C agree to the last digit, for the human and for the macaque. B does not: it declares 'occurs' established in 2025 (0.814) and 2026 (0.883); with the two contradictions alone, and no other attack, established from 2021 (0.819), a year in which both camps were in print against each other; in 2025 the verdict changes with the number of rounds (round 1 contested, rounds 3 and 5 no verdict, rounds 2, 4, 6 and later established); on the first version's sample B also says established in 2026 (0.813 or more)",
     "FAIL",
     "B_human; B_rounds; B_winner; B_contradictions_only; B_first_sample; B_leave_one_out; B_bracket; today_rivalry; C_equals_A. In B only the contradiction by 'occurs', left out, takes the claim under the bar. Mutual contradiction fed back round after round lets the larger camp shrink the smaller camp's vote. The first version reported B at 0.785, just short of established; with the record and the edges corrected it is over the bar")
case("N14", "March 2018: Sorrells is out, Boldrini is not", "year resolution", "2018 (March)",
     "Shaken: one strong negative report against the accepted view, before the reply. Source: Europe PMC first publication dates 2018-03-07 and 2018-04-05; program 10a, T02",
     "cannot be asked: Evidence.year is a year", "INEXPRESSIBLE",
     "cannot be asked: an attack counts from the year of its paper, and Sorrells, Boldrini and both letters are all 2018",
     "INEXPRESSIBLE", "same_year. The same for the Science comments and responses of April 2022. Three papers here went online the year before their journal year (Franjic 2022, Lucassen 2020, Simard 2025); the record uses the journal year")
case("N15", "How much, not whether", "the dispute is partly about a rate", "2024",
     "The camps partly disagree about rate: '700 new neurons per day' against 'does not continue, or is extremely rare' against 'very low levels'. A rare-neurogenesis finding is for 'occurs' and against 'abundant'. Source: abstracts of Spalding 2013 (PMID 23746839), Sorrells 2018 (PMID 29513649), Seki 2019 (PMID 31796832), Simard 2024 (PMID 39414359); STATUS known limits",
     "cannot be stated: the claim is 'occurs'", "INEXPRESSIBLE",
     "cannot be stated: Seki 2019 and Simard 2024 are on neither side; Knoth 2010 is claimed by both camps; Cipriani 2018 ('negligible') is entered as against. Which side the 'low' papers go on decides the 2026 verdict (A_record)",
     "INEXPRESSIBLE", "A_record; today_record. A quantity claim (Claim.measure) with a rate per day would be a different case")
case("N16", "Leave each entry out in turn; move each paper's kind one step", "a verdict that flips on one paper, one attack or one kind", "2022; 2025; 2026",
     "A live debate should keep its verdict whichever single paper or commentary is left out, and whichever single paper's kind is moved one step on the weight table. Source: program 11, method step 5",
     "2025: 4 of 15 papers, left out, lose the verdict (each of the four negative studies). 2026: no paper changes it (no verdict either way)",
     "SILENT",
     "2022: no single attack of the 20 changes the verdict. 2025: 5 of 20 do (the positive-controls answer, both birth-dating undercuts, the DCX undercut, the reservation about Wang 2022): without any one of them the claim is no longer contested. 5 of 33 papers do (Dennis 2016, Sorrells 2018, Cipriani 2018, the Paredes 2018 letter, Sorrells 2021). One kind, one step: 3 of 33 papers change the 2025 verdict (the same three negative studies, entered as text-mined instead of observational). 2026: nothing changes the verdict. Every review moved to observational or to mechanistic, or every observational study moved to review: no change in 2018, 2022, 2025 or 2026",
     "SILENT", "today_one_paper; A_leave_one_out; A_kinds; A_four_rounds. 'Contested' needs disbelief of 1/4. The first version reported that no single attack changes the verdict; that was on its smaller record")
case("N17", "A critique of a method, not of one paper", "an aim is one evidence item", "2024; 2026",
     "'DCX is not specific' bears on every study that counts DCX cells as new neurons (Knoth 2010, Boldrini 2018, Moreno-Jimenez 2019, Tobin 2019, Terreros-Roncal 2021), not only on the one Sorrells 2021 names. In the same way 'long fixation hides the markers' bears on all three negative staining studies (Dennis 2016, Sorrells 2018, Cipriani 2018), which Moreno-Jimenez 2021 lists in one table. Source: Sorrells 2021 (PMID 33762407); Franjic 2022 (PMID 34798047) abstract, DCX 'did not define immature neuron populations'; Moreno-Jimenez 2021 (PMID 33762406) full text",
     "cannot be stated", "INEXPRESSIBLE",
     "cannot be stated as one attack: an aim picks out one item. Entered on the named study only, 2024 belief is 0.552. DCX critique entered by hand on all five: 0.373, still contested. Fixation critique entered by hand on all three: 0.710 with no verdict, and established in 2026 (0.842). Both are my inference, not on the record",
     "INEXPRESSIBLE", "A_broad. The curator's choice of targets moves 2024 belief between 0.37 and 0.71 and decides whether 2026 has a winner")

# --------------------------------------------------------------------------------------------


def get(url: str) -> bytes:
    req = urllib.request.Request(url, headers=AGENT)
    with urllib.request.urlopen(req, timeout=90) as r:
        return r.read()


def epmc(pmid: int, cache: Path, offline: bool) -> dict:
    f = cache / f"{pmid}.json"
    if f.exists():
        return json.loads(f.read_text())
    if offline:
        return {}
    q = urllib.parse.urlencode({"query": f"EXT_ID:{pmid} AND SRC:MED", "format": "json", "resultType": "core"})
    res = json.loads(get(f"{EPMC}?{q}")).get("resultList", {}).get("result", [])
    rec = res[0] if res else {}
    f.write_text(json.dumps(rec))
    time.sleep(0.2)
    return rec


def fulltext(pmcid: str, cache: Path, offline: bool) -> str:
    f = cache / f"{pmcid}.xml"
    if not f.exists():
        if offline:
            return ""
        f.write_bytes(get(f"{EFETCH}?db=pmc&id={pmcid[3:]}"))
        time.sleep(0.4)
    m = re.search(r"<body.*?</body>", f.read_text(errors="replace"), re.S)
    return m.group(0) if m else ""


def in_index(pmcid: str, quote: str, cache: Path, offline: bool) -> bool:
    """Is the quote in the Europe PMC full-text index of this article? One query per quote."""
    f = cache / "index.json"
    seen = json.loads(f.read_text()) if f.exists() else {}
    key = f"{pmcid}|{quote}"
    if key not in seen:
        if offline:
            return False
        q = urllib.parse.urlencode({"query": f'PMCID:{pmcid} AND "{quote}"', "format": "json", "resultType": "lite"})
        seen[key] = json.loads(get(f"{EPMC}?{q}")).get("hitCount", 0)
        f.write_text(json.dumps(seen, indent=1))
        time.sleep(0.25)
    return seen[key] == 1


def pdf_text(url: str, cache: Path, offline: bool) -> str:
    f = cache / (re.sub(r"\W+", "_", url)[-80:] + ".txt")
    if not f.exists():
        if offline:
            return ""
        import io

        from pypdf import PdfReader

        pages = PdfReader(io.BytesIO(get(url))).pages
        f.write_text("\n".join(p.extract_text() or "" for p in pages))
    return f.read_text()


def plain(s: str) -> str:
    s = re.sub(r"<xref[^>]*>.*?</xref>", "", s or "", flags=re.S)
    s = html.unescape(re.sub(r"<[^>]+>", "", s))
    return re.sub(r"\s+", " ", s.replace("’", "'").replace("‘", "'"))


def norm(s: str) -> str:
    """Letters and digits only, lower case; ligatures and accents folded (PDF text has both)."""
    s = unicodedata.normalize("NFKD", s)
    return "".join(c for c in s.lower() if c.isalnum())


def found_in(pmid: int, src: str, quote: str, cache: Path, offline: bool) -> tuple[bool, str]:
    """Is the quote in the text it is said to come from? Also a description of that text."""
    rec = epmc(pmid, cache, offline)
    if src == "title":
        return norm(quote) in norm(plain(rec.get("title", ""))), "Europe PMC title"
    if src == "fulltext":
        pmc = rec.get("pmcid")
        text = plain(fulltext(pmc, cache, offline)) if pmc else ""
        return norm(quote) in norm(text), f"PubMed Central full text ({pmc}, NCBI efetch)"
    if src == "index":
        pmc = rec.get("pmcid")
        return bool(pmc) and in_index(pmc, quote, cache, offline), f"Europe PMC full-text index ({pmc}; also read on the PubMed Central page)"
    if src.startswith("pdf "):
        url = src.split()[1]
        return norm(quote) in norm(pdf_text(url, cache, offline)), f"final published version, repository PDF ({url})"
    if src.startswith("via "):
        other = int(src.split()[1])
        text = plain(epmc(other, cache, offline).get("abstractText", ""))
        return norm(quote) in norm(text), f"Europe PMC abstract of PMID {other}"
    return norm(quote) in norm(plain(rec.get("abstractText", ""))), "Europe PMC abstract"


def main() -> int:
    ap = argparse.ArgumentParser(description=__doc__.split("\n")[0])
    ap.add_argument("--offline", action="store_true", help="use the cache only")
    ap.add_argument("--cache", type=Path, default=Path(tempfile.gettempdir()) / "attack_neurogenesis_cache")
    args = ap.parse_args()
    args.cache.mkdir(parents=True, exist_ok=True)
    OUT.mkdir(parents=True, exist_ok=True)
    problems: list[str] = []

    # 1 and 2: papers
    rows = []
    for p in P:
        rec = epmc(p["pmid"], args.cache, args.offline)
        if not rec:
            problems.append(f"PMID {p['pmid']}: no Europe PMC record")
            continue
        year = int(rec.get("pubYear", 0))
        first = rec.get("authorString", "").split(",")[0]
        journal = rec.get("journalInfo", {}).get("journal", {}).get("title", "")
        if year != p["year"]:
            problems.append(f"PMID {p['pmid']}: year {p['year']} here, {year} at Europe PMC")
        if norm(p["author"]) not in norm(first):
            problems.append(f"PMID {p['pmid']}: first author {p['author']} here, {first} at Europe PMC")
        found, where = found_in(p["pmid"], p["src"], p["quote"], args.cache, args.offline)
        if not found:
            problems.append(f"PMID {p['pmid']} ({p['statement']}): quote not found in the {where}")
        how = f"Europe PMC record (year, first author, journal); quote found in the {where}: \"{p['quote']}\""
        if p["how"]:
            how += f". {p['how']}"
        rows.append([p["pmid"], year, first, journal, p["kind"], p["statement"], p["direction"], p["finding"],
                     p["verified"] if found else "no", how])
    with (OUT / "record.tsv").open("w", newline="") as f:
        w = csv.writer(f, delimiter="\t", lineterminator="\n")
        w.writerow(["pmid", "year", "first_author", "journal", "kind", "statement", "direction", "finding",
                    "verified", "how_verified"])
        w.writerows(rows)

    # attacks
    rows = []
    for a in A:
        found, where = found_in(a["quote_pmid"], a["src"], a["quote"], args.cache, args.offline)
        if not found:
            problems.append(f"attack {a['id']}: quote not found in the {where} of PMID {a['quote_pmid']}")
        rows.append([a["id"], a["attacker"], a["target"], a["type"], a["papers"], a["quote"],
                     f"PMID {a['quote_pmid']}, {where}", a["verified"] if found else "no", a["worlds"], a["note"]])
    with (OUT / "attacks.tsv").open("w", newline="") as f:
        w = csv.writer(f, delimiter="\t", lineterminator="\n")
        w.writerow(["attack_id", "attacker_statement", "target", "type", "papers", "quote", "quote_from", "verified",
                    "encodings", "note"])
        w.writerows(rows)

    # cases
    with (OUT / "cases.tsv").open("w", newline="") as f:
        cols = ["id", "title", "probes", "year_asked", "correct", "observed_today", "mark_today", "observed_end_year",
                "mark_end_year", "observed_attack", "mark_attack", "why"]
        w = csv.writer(f, delimiter="\t", lineterminator="\n")
        w.writerow(cols)
        for c in C:
            w.writerow([c[k] for k in cols])

    # 3: the Lean file and this file agree
    lean = LEAN.read_text()
    known = {(p["pmid"], p["year"]) for p in P}
    for m in re.finditer(r"\b(?:ev\s+\S+|cite)\s+(\d+)\s+(\d{4})\b", lean):
        pmid, year = int(m.group(1)), int(m.group(2))
        if pmid and (pmid, year) not in known:
            problems.append(f"Lean file: PMID {pmid} with year {year} is not in this script")
    used = {int(m.group(1)) for m in re.finditer(r"\b(?:ev\s+\S+|cite)\s+(\d+)\s+\d{4}\b", lean)}
    for p in P:
        if p["kind"] != "n/a" and p["pmid"] not in used:
            problems.append(f"PMID {p['pmid']} is entered here but not in the Lean file")
    attack_ids = set(re.findall(r'\.(?:undercut|contradict|counter)\s+"([^"]+)"', lean))
    for a in A:
        if a["id"] not in attack_ids:
            problems.append(f"attack {a['id']} is entered here but not in the Lean file")
    for aid in sorted(attack_ids - {a["id"] for a in A}):
        if not re.fullmatch(r"u[15][b-e]", aid):  # the inferred edges of A_broad are not on the record
            problems.append(f"Lean file: attack {aid} is not in this script")
    theorems = set(re.findall(r"^theorem\s+(\S+)", lean, re.M))
    for c in C:
        for name in re.findall(r"\b((?:today|A|B|C|rat|human|same)_\w+)", c["why"]):
            if name not in theorems:
                problems.append(f"case {c['id']}: no theorem {name} in the Lean file")

    def tally(key):
        t = {"PASS": 0, "FAIL": 0, "SILENT": 0, "INEXPRESSIBLE": 0}
        for c in C:
            t[c[key]] += 1
        return t

    n_edges = len(A)
    print(f"papers: {len({p['pmid'] for p in P})} distinct PMIDs, {len(P)} rows")
    print(f"attack edges: {n_edges}; verified yes {sum(a['verified'] == 'yes' for a in A)}, "
          f"partial {sum(a['verified'] == 'partial' for a in A)}, no {sum(a['verified'] == 'no' for a in A)}")
    print(f"cases: {len(C)}; today {tally('mark_today')}; attack {tally('mark_attack')}")
    print(f"wrote {OUT}/record.tsv, attacks.tsv, cases.tsv")
    for p in problems:
        print("PROBLEM:", p)
    return 1 if problems else 0


if __name__ == "__main__":
    sys.exit(main())
