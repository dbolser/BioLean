"""Program 11, case study "junkdna": how much of the human genome is functional.

Writes data/stress/11/junkdna/record.tsv, attacks.tsv and cases.tsv from the tables below.
The Lean side is BioLean/Stress/Attack/Junkdna.lean; every observed number here is pinned there
by the theorem named in the `test` column, and this script checks that each named theorem exists
and that the PMIDs agree between the two.

The `correct` column was written before anything was run (JD-19 is the one exception and says so).

Reviewed 2026-11-14 by an independent re-check. Rows changed or added then say so in the text
("[Review]", "ADDED AT REVIEW"). The edge pal-md, three papers and the cases JD-20 to JD-22 were
added; JD-03 and JD-12 were re-marked; the expectations of JD-20 to JD-22 were fixed before their runs.

usage:
  uv run python scripts/stress/attack_junkdna.py            write the three tables, check against Lean
  uv run python scripts/stress/attack_junkdna.py --verify   also re-check every PMID on Europe PMC

The Europe PMC check sends a PMID and a generic client name, nothing else.
"""
import csv
import json
import re
import sys
import time
import urllib.parse
import urllib.request
from pathlib import Path

ROOT = Path(__file__).resolve().parents[2]
LEAN = ROOT / "BioLean/Stress/Attack/Junkdna.lean"
OUT = ROOT / "data/stress/11/junkdna"
EPMC = "https://www.ebi.ac.uk/europepmc/webservices/rest/search?query={q}&format=json&resultType=core"

# pmid, year, first author, journal, kind, statement, direction, finding, verified, how verified, flags
RECORD = [
    (
     22955616, 2012, 'ENCODE Project Consortium', 'Nature 489:57', 'inVitro', 'F80 (world A), B80 (world B)', 'supports',
     "'These data enabled us to assign biochemical functions for 80% of the genome'",
     'yes',
     'Europe PMC core record (title, first author, year, journal); direction read from the abstract; full text read as the author manuscript PMC3439153 through NCBI E-utilities (the Europe PMC full-text call fails)',
     "the abstract says 'biochemical functions'; the claim as argued over is 'functional'. Full text: 'The vast majority (80.4%) of the human genome participates in at least one biochemical RNA and/or chromatin associated event in at least one cell type'. It also says 'at least 3-8% of bases are under purifying (negative) selection': it reads the conservation figure as a lower bound",
    ),
    (
     20693480, 2010, 'Meader S', 'Genome Res 20:1335', 'observational', 'C15 (A), S15 (B)', 'supports',
     "'between 200 and 300 Mb (about 6.5%-10%) of the human genome is under functional constraint'",
     'yes',
     'Europe PMC core record (title, first author, year, journal); direction read from the abstract',
     'states both ends of a range; same group as Ponting 2011 and Rands 2014: not independent',
    ),
    (
     21993624, 2011, 'Lindblad-Toh K', 'Nature 478:476', 'observational', 'C15 (A), S15 (B)', 'supports the lower end only', "'at least 5.5% of the human genome has undergone purifying selection'", 'yes',
     'Europe PMC core record (title, first author, year, journal); direction read from the abstract',
     "a lower bound ('at least'): it says nothing on 'at most 15 percent', so it does not conflict with 'at least 80 percent' (JD-21)",
    ),
    (
     21875934, 2011, 'Ponting CP', 'Genome Res 21:1769', 'review', 'C15 (A), S15 (B)', 'supports', "'the steady-state value of alpha(sel) lies between 10% and 15%'", 'yes',
     'Europe PMC core record (title, first author, year, journal); direction read from the abstract',
     "states both ends of a range; review with its own estimate; same group as Meader 2010 and Rands 2014. Also says deep conservation gives 'at least, a twofold underestimate'",
    ),
    (
     22956687, 2012, 'Ward LD', 'Science 337:1675', 'observational', 'C15 (A), S15 (B)', 'supports the lower end only',
     "'only 5% of the human genome is conserved across mammals'; 'at least an additional 4% of the human genome subject to lineage-specific constraint'",
     'yes',
     'Europe PMC core record (title, first author, year, journal); direction read from the abstract; full text read as the author manuscript PMC4104271 through NCBI E-utilities',
     "a lower bound in the abstract ('at least'); the full text gives a point estimate, 'an additional 137 Mb (4%)'. The paper argues FOR selection on non-conserved ENCODE-active DNA, so its thrust is on ENCODE's side although its number fits 5 to 15 percent. Disputed by Green and Ewing 2013, defended by the authors 2013. Palazzo and Gregory 2014 (full text) call the estimate 'somewhat questionable'",
    ),
    (
     25057982, 2014, 'Rands CM', 'PLoS Genet 10:e1004525', 'observational', 'C15 (A), S15 (B)', 'supports',
     "'8.2% (7.1-9.2%) of the human genome is presently subject to negative selection and thus is likely to be functional'",
     'yes',
     'Europe PMC core record (title, first author, year, journal); direction read from the abstract; open full text (PMC4109858) read for what it says on ENCODE',
     "states both ends of a range. The abstract does not mention the 80 percent claim; the full text does: 'It is also questionable whether, for instance, introns should be classified as functional based merely on their transcription'. Same group as Meader 2010",
    ),
    (
     37104599, 2023, 'Christmas MJ', 'Science 380:eabn3943', 'observational', 'C15 (A), S15 (B)', 'supports the lower end only',
     "'At least 332 million bases (~10.7%) in the human genome are unusually conserved across species'",
     'yes',
     'Europe PMC core record (title, first author, year, journal); direction read from the abstract; full text read as the author manuscript PMC10250106 through NCBI E-utilities',
     "a lower bound: full text 'a minimum of 332 Mb (10.7%)', 'We computed this lower-bound'. It does not conflict with 'at least 80 percent' (JD-21). Neutral reference: 'Ancestral repeats are a reasonable proxy for neutrally evolving sequence'",
    ),
    (
     5065367, 1972, 'Ohno S', 'Brookhaven Symp Biol 23:366', 'hypothesis', 'JUNK', 'supports',
     'proposes that most of the genome is junk. The genetic-load argument and any number in it are UNVERIFIED',
     'no',
     "Europe PMC core record (title, author, year, journal) only: no abstract, not open access. Graur 2013 (open full text): 'the term was coined by Ohno (1972)', 'a genomic segment on which selection does not operate'. Palazzo and Gregory 2014 (open full text) describe Ohno's junk as the pseudogenes left by gene duplication and give other references for the load argument. Fagundes 2022 (open full text) quotes it: 'is it a wonder that our genome too is filled with the remains of extinct genes?'. No source read attributes a genetic-load argument to this paper",
     'entered at weight 0, so it moves no number',
    ),
    (
     29207982, 2017, 'Doolittle WF', 'BMC Biol 15:116', 'review', 'JUNK', 'supports',
     "'Recent estimates suggest that perhaps 90% of our DNA, though biochemically active, does not contribute to fitness in any sequence-dependent way'",
     'yes',
     'Europe PMC core record (title, first author, year, journal); direction read from the abstract',
     'ADDED AT REVIEW. Same first author as Doolittle 2013 and Doolittle 2014',
    ),
    (
     28854598, 2017, 'Graur D', 'Genome Biol Evol 9:1880', 'review', 'L25 (A), SL25 (B)', 'supports',
     "'the functional fraction within the human genome cannot exceed 25%, and is probably considerably lower'",
     'yes',
     'Europe PMC core record (title, first author, year, journal); direction read from the abstract; open full text (PMC5570035) read',
     "a model calculation, entered as review because no kind fits. Corrected 2019 (PMID 31697388): the corrected article on PMC, abstract and body, says 'cannot exceed 15%'; the MEDLINE abstract on Europe PMC still says 25%. The statement L25 keeps the figure as first published",
    ),
    (
     23431001, 2013, 'Graur D', 'Genome Biol Evol 5:578', 'review', 'Dinf (A), Infl (B)', 'supports',
     "ENCODE reached 80 percent 'chiefly by employing the seldom used causal role definition of biological function', 'by committing a logical fallacy known as affirming the consequent', 'by using analytical methods that yield biased errors and inflate estimates of functionality'",
     'yes',
     'Europe PMC core record (title, first author, year, journal); direction read from the abstract; open full text (PMC3622293) read',
     "a critique with no new data, entered as review. Full text: 'the fraction is unlikely to be anything even approaching 80%'",
    ),
    (
     23479647, 2013, 'Doolittle WF', 'Proc Natl Acad Sci U S A 110:5294', 'review', 'Dinf (A); no place in world B', 'supports',
     "'ENCODE's definition of functional element identifies many sites that would not be considered functional or phenotype-determining by standard uses in biology'",
     'yes',
     'Europe PMC core record (title, first author, year, journal); direction read from the abstract',
     "a critique with no new data. The quoted clause is proposition (ii) of three in the abstract, which goes on: 'Good cases can be made for propositions ii and iii'",
    ),
    (
     23268340, 2013, 'Niu DK', 'Biochem Biophys Res Commun 430:1340', 'review', 'Dinf (A); no place in world B', 'supports',
     "'The biochemical activity is very different from functionality in the light of evolution'",
     'yes',
     'Europe PMC core record (title, first author, year, journal); direction read from the abstract',
     "online 2012-12-22, publication year 2013. Also says 'the proportion of functional regions would be underestimated when sequence constraints are used alone': it speaks on both sides and is entered once",
    ),
    (
     0, 2013, 'Mattick JS', 'HUGO J 7:2', 'review', 'MD (A); no place in world B', 'supports',
     "'conservation is a relative measure based on circular assumptions'; transcription 'is a more reliable indicator of genetic function than conservation'",
     'yes',
     'no PMID on Europe PMC; found by PMCID PMC4685169 (title, authors, year, journal); direction read from the abstract; open full text read',
     'pmid 0; citation: Mattick JS, Dinger ME. The extent of functionality in the human genome. HUGO J 2013;7:2. One paper that makes two attacks in the main world (md-conserved, md-infer), both on the side of the 80 percent claim',
    ),
    (
     24753594, 2014, 'Kellis M', 'Proc Natl Acad Sci U S A 111:6131', 'review', 'K14 (A); no place in world B', 'supports',
     "'we review the strengths and limitations of biochemical, evolutionary, and genetic approaches for defining functional DNA segments'",
     'yes',
     'Europe PMC core record (title, first author, year, journal); direction read from the abstract',
     "does not defend the 80 percent figure: 'raising the question of whether nonconserved but biochemically active regions are truly functional'. Full text not readable (Europe PMC returns HTTP 500, NCBI returns no body). Critics still read it as ENCODE's position (Graur, Zheng and Azevedo 2015, full text). Commented on by Brunet and Doolittle 2014, with a reply by the authors; neither is readable",
    ),
    (
     24814287, 2014, 'Doolittle WF', 'Genome Biol Evol 6:1234', 'review', 'D14 (A); no place in world B', 'supports',
     "'although all genomic structures have effects, only some of them should be said to have functions'; note added in proof on Kellis 2014",
     'yes',
     'Europe PMC core record (title, first author, year, journal); direction read from the abstract; the note added in proof read in the open full text (PMC4041003)',
     'same first author as Doolittle 2013',
    ),
    (
     32108234, 2020, 'Galeota-Sprung B', 'Genome Biol Evol 12:273', 'review', 'GS', 'supports',
     "'the functional fraction is not very likely to be limited substantially by mutational load'",
     'yes',
     'Europe PMC core record (title, first author, year, journal); direction read from the abstract; the open full text (PMC7151545) names Graur (2017)',
     'a model calculation, entered as review',
    ),
    (
     23661742, 2013, 'Green P', 'Science 340:682', 'observational', 'GE', 'supports',
     "'the polymorphism trends are primarily attributable to mutational variation and technical artifacts rather than selection'",
     'yes',
     'Europe PMC core record (title, first author, year, journal); direction read from the abstract',
     'a comment with a re-analysis',
    ),
    (
     23661743, 2013, 'Ward LD', 'Science 340:682', 'observational', 'WKR', 'supports',
     "'The improved methodology supports our initial conclusion of extensive lineage-specific constraint concentrated in ENCODE elements'",
     'yes',
     'Europe PMC core record (title, first author, year, journal); direction read from the abstract',
     'the authors of the disputed paper: not independent of it',
    ),
    (
     24809441, 2014, 'Palazzo AF', 'PLoS Genet 10:e1004351', 'review', 'PAL (A); no place in world B', 'supports',
     "on Mattick and Dinger 2013 (its reference 120): 'it remains unclear whether the majority of unstable noncoding RNAs have any effect on DNA or chromatin, let alone contribute to the fitness of the organism'; 'the declaration that we are in the midst of a paradigm shift with regards to eukaryotic genomes and gene expression ... seems premature'",
     'yes',
     'Europe PMC core record; no abstract there, read in the open full text (PMC4014423)',
     "ADDED AT REVIEW as an evidence item (it was listed as not entered). It speaks to three statements and is entered once: it also draws the contradiction from conservation ('incompatible with the view that 80% of the genome is functional in the sense implied by ENCODE') and asserts junk outright ('at least 90% of the genome consists of junk DNA')",
    ),
    (
     25674102, 2015, 'Palazzo AF', 'Front Genet 6:2', 'review', 'PAL (A); no place in world B', 'supports',
     "'Some researchers have tried to claim tissue-specific expression patterns provide some proof of functionality (... Mattick and Dinger, 2013); however, such a restricted expression of the ncRNA is entirely consistent with a lack of function'",
     'yes',
     'Europe PMC core record; abstract; the passage on Mattick and Dinger read in the open full text (PMC4306305)',
     'ADDED AT REVIEW. Same first author as Palazzo and Gregory 2014: not independent of it',
    ),
    (
     17690206, 2007, 'Pheasant M', 'Genome Res 17:1245', 'review', 'PM07 (variant only: JD01_pheasant)', 'supports',
     "'these estimates rely on the assumption that reference sequences (usually ancient transposon-derived sequences) have evolved neutrally, which may not be the case'; 'it is likely that much more than 5% of the genome encodes functional information'",
     'yes',
     'Europe PMC core record (title, first author, year, journal); direction read from the abstract',
     "ADDED AT REVIEW, in a variant only. It objects to the estimates of its day ('approximately 5% (3%-8%)'); whether the objection applies to each of the six papers entered here is not verified. Same senior author as Mattick and Dinger 2013",
    ),
    (
     31697388, 2019, 'Graur D', 'Genome Biol Evol 11:3158', 'not entered', 'none (case JD-16)', 'n/a',
     "corrigendum to Graur 2017: a 2 was omitted from equation (3); 'The author thanks Ben Galeota-Sprung and Paul Sniegowski for discovering the omission'",
     'yes', 'Europe PMC core record; read in the open full text (PMC6836708)',
     "the corrected article on PMC (PMC5570035, abstract and body) says 'cannot exceed 15%'; the MEDLINE abstract on Europe PMC still says 25%",
    ),
    (
     23137679, 2012, 'Eddy SR', 'Curr Biol 22:R898', 'not entered', 'none (left out)', 'n/a',
     'an early critique of ENCODE by its title; listed among the critics in Doolittle 2014 and in Fagundes 2022 (full texts). Direction UNVERIFIED',
     'no', 'Europe PMC core record only: no abstract, not open access', 'left out, so the first critique in the data is dated 2013, not 2012',
    ),
    (
     23578867, 2013, 'Eddy SR', 'Curr Biol 23:R259', 'not entered', 'none (found at review)', 'n/a',
     '\'ENCODE\'s publicity first presented a misleading "all the textbooks are wrong" narrative about noncoding human DNA. Now several critiques of ENCODE\'s narrative have been published\'',
     'yes',
     'Europe PMC core record (title, first author, year, journal); direction read from the abstract',
     "a critique of the publicity; it would be one more item on the critics' side",
    ),
    (
     25107292, 2014, 'Brunet TD', 'Proc Natl Acad Sci U S A 111:E3365', 'not entered', 'none (found at review)', 'n/a',
     'a letter commenting on Kellis 2014 (Europe PMC comment link). Title: \'Getting "function" right\'. Direction UNVERIFIED beyond the title',
     'no', 'Europe PMC core record only: no abstract, full text not readable', 'it would be a second source for the edge d14-kellis',
    ),
    (
     25275169, 2014, 'Kellis M', 'Proc Natl Acad Sci U S A 111:E3366', 'not entered', 'none (found at review)', 'n/a',
     "the authors' reply to Brunet and Doolittle (Europe PMC comment link). Title: 'Both selected effect and causal role elements can influence human biology and disease'. Direction UNVERIFIED beyond the title",
     'no', 'Europe PMC core record only: no abstract, full text not readable',
     'it would be an attack on the edge d14-kellis, so JD-14 is missing one round of the exchange',
    ),
    (
     25635041, 2015, 'Graur D', 'Genome Biol Evol 7:642', 'not entered', 'none (found at review)', 'n/a',
     "'The second, more pernicious equivalency transmutes every biochemical activity into a function (e.g., ENCODE Project Consortium 2012; Sundaram et al. 2014; Kellis et al. 2014)'",
     'yes',
     'Europe PMC core record; abstract; quote read in the open full text (PMC5322545)',
     'shows how critics read Kellis 2014',
    ),
    (
     25599402, 2015, 'Gulko B', 'Nat Genet 47:276', 'not entered', 'none (found at review)', 'n/a',
     "'4.2-7.5% of nucleotides in the human genome have influenced fitness since the human-chimpanzee divergence'",
     'yes',
     'Europe PMC core record (title, first author, year, journal); direction read from the abstract',
     'one more estimate from selection, built on ENCODE data; its range starts below 5 percent',
    ),
    (
     28814299, 2017, 'Ponting CP', 'BMC Biol 15:71', 'not entered', "none (found at review; used to check the 'correct' column)", 'n/a',
     "abstract: 'despite being biochemically active, most twilight zone sequence is not functional'. Full text: '80% of the human genome has been annotated by experiment either as being bound by proteins or as being the substrate of enzymatic activity ... this is far more than the ~8% of the human genome that shows evolutionary evidence of constraint'",
     'yes', 'Europe PMC core record; abstract; open full text (PMC5558704)',
     'a review by an author of the conservation estimates; it would be a fourth item on Dinf from 2017',
    ),
    (
     32236092, 2020, 'Linquist S', 'PLoS Genet 16:e1008702', 'not entered', "none (found at review; used to check the 'correct' column)", 'n/a',
     '\'What that project failed to show was that fitness would be affected by deletion or inactivation of the vast majority of the "functional elements" or processes identified\'',
     'yes',
     'Europe PMC core record; no abstract there, read in the open full text (PMC7153884)',
     'authors are critics',
    ),
    (
     32728249, 2020, 'ENCODE Project Consortium', 'Nature 583:699', 'not entered', 'none (found at review)', 'n/a',
     "'a registry of 926,535 human and 339,815 mouse candidate cis-regulatory elements, covering 7.9 and 3.4% of their respective genomes'. The abstract does not repeat the 80 percent figure",
     'yes',
     'Europe PMC core record (title, first author, year, journal); direction read from the abstract',
     'ENCODE phase 3',
    ),
    (
     35535669, 2022, 'Fagundes NJR', 'Genome Biol Evol 14:evac055', 'not entered', "none (found at review; used to check the 'correct' column)", 'n/a',
     'the critiques of ENCODE ended by \'ultimately vindicating the validity of the "Junk DNA" concept\'',
     'yes',
     'Europe PMC core record; abstract; quote read in the open full text (PMC9086759)',
     'a review by a group that took no part in the 2013 exchange',
    ),
    (
     34159315, 2021, 'Ni P', 'NAR Genom Bioinform 3:lqab052', 'not entered', 'none (found at review, searching for the other side)', 'n/a',
     "'the human genome might encode about 1.47M CRMs and 68M TFBSs, comprising about 55% and 22% of the genome'",
     'yes',
     'Europe PMC core record (title, first author, year, journal); direction read from the abstract',
     'a later data paper for a large regulatory fraction',
    ),
    (
     33924668, 2021, 'Bernardi G', 'Life (Basel) 11:342', 'not entered', 'none (found at review, searching for the other side)', 'n/a',
     'chromatin structures are moulded \'by DNA sequences that pervade the genome and leave no room for "junk"\'',
     'yes',
     'Europe PMC core record (title, first author, year, journal); direction read from the abstract',
     'a later review against junk DNA',
    ),
]

# attack id, attacker statement, target, type, paper that makes the attack, quote, verified, note
ATTACKS = [
    (
     'infer', 'Dinf', 'item PMID 22955616 of F80', 'undercut', 'PMID 23431001 (Graur 2013); also 23479647, 23268340',
     "'chiefly by employing the seldom used causal role definition of biological function ... by committing a logical fallacy known as affirming the consequent'",
     'yes (abstract)',
     'an attack on an inference, from activity to function. The half of the same sentence that is about the definition has no target: JD-08',
    ),
    (
     'conserved', 'C15', 'statement F80', 'contradiction', 'PMID 23431001 (Graur 2013)',
     "'This claim flies in the face of current estimates according to which the fraction of the genome that is evolutionarily conserved through purifying selection is less than 10%'",
     'yes (abstract)',
     "the paper that draws the contradiction is not one of the attacker's own six papers, and none of their abstracts attacks ENCODE (the full text of Rands 2014 questions the 80 percent figure). Also drawn by Palazzo and Gregory 2014 (full text) and Galeota-Sprung 2020 (abstract). The edge counts from 2010, before the claim existed. Three of the six papers state only a lower bound and so do not conflict with 80 percent (JD-21)",
    ),
    (
     'load', 'L25', 'statement F80', 'contradiction', 'PMID 28854598 (Graur 2017)',
     "abstract: 'the functional fraction within the human genome cannot exceed 25%'; body: 'Let us now see what happens if we assume that 80% of the diploid human genome is functional, as was claimed by' ENCODE",
     'yes (abstract and open full text)', 'the corrected article says 15 percent, not 25 (JD-16)',
    ),
    (
     'md-conserved', 'MD', 'attack conserved', 'attack-on-attack', 'Mattick and Dinger 2013, HUGO J 7:2 (no PMID; PMC4685169)',
     "'articles have been published disputing the main finding of the ENCODE project ... based primarily on low sequence conservation ... Here we challenge these arguments, showing that conservation is a relative measure based on circular assumptions'",
     'yes (abstract)',
     "the paper names the argument it answers (full text: 'the substantive scientific argument of Graur et al. is based primarily on the apparent lack of sequence conservation'). As first submitted this note said no published answer had been found; Palazzo and Gregory 2014 and Palazzo and Lee 2015 answer the paper by name (edge pal-md)",
    ),
    (
     'md-infer', 'MD', 'statement Dinf', 'contradiction', 'Mattick and Dinger 2013, HUGO J 7:2 (no PMID; PMC4685169)',
     "'the extent of precise dynamic and differential cell- and tissue-specific transcription and splicing observed from the majority of the human genome is a more reliable indicator of genetic function than conservation'",
     'yes (abstract; the full text names Graur 2013, Doolittle 2013, Niu and Jiang 2013)',
     "the two claims ('most active DNA is functional', 'not every active DNA is functional') do not exclude each other: the aim rests on curation (JD17_contradictions_checked)",
    ),
    (
     'kellis', 'K14', 'attack conserved', 'attack-on-attack', 'PMID 24753594 (Kellis 2014)',
     "'we review the strengths and limitations of biochemical, evolutionary, and genetic approaches for defining functional DNA segments'",
     'yes (abstract), weak',
     "the abstract names limits of all three approaches and does not defend 80 percent; aimed at the conservation contradiction by curation. Doolittle 2014 calls it 'a response to previous critiques'. A published exchange followed (Brunet and Doolittle 2014; reply by Kellis et al. 2014); neither could be read",
    ),
    (
     'd14-kellis', 'D14', 'attack kellis', 'attack-on-attack', 'PMID 24814287 (Doolittle 2014)',
     "note added in proof: 'these authors ... avoid dealing with the central conceptual issue, which is the problematic nature of function itself'",
     'yes (open full text; not in the abstract)',
     'found while reading for JD-14, after the first run; the numbers without it are pinned in JD14_kellis',
    ),
    (
     'gs-load', 'GS', 'item PMID 28854598 of L25', 'undercut', 'PMID 32108234 (Galeota-Sprung 2020)',
     "'Our approach is different from previous work that compared mean fitness at mutation-selection equilibrium with the fitness of an individual who has no deleterious mutations; we show that such an individual is exceedingly unlikely to exist. We find that the functional fraction is not very likely to be limited substantially by mutational load'",
     'yes (abstract; the open full text names Graur (2017))', 'an attack on a method',
    ),
    (
     'ge-wk', 'GE', 'item PMID 22956687 of C15', 'undercut', 'PMID 23661742 (Green and Ewing 2013)',
     "'We find on closer inspection of their data that the polymorphism trends are primarily attributable to mutational variation and technical artifacts rather than selection'",
     'yes (abstract)', 'an attack on a method',
    ),
    (
     'wk-reply', 'WKR', 'attack ge-wk', 'attack-on-attack', 'PMID 23661743 (Ward and Kellis 2013)',
     "'Green and Ewing propose corrections to our methodology, which we incorporate and extend here. The improved methodology supports our initial conclusion'",
     'yes (abstract)', 'same authors as the paper defended',
    ),
    (
     'pal-md', 'PAL', "item 'Mattick JS, Dinger ME ... HUGO J 2013;7:2' of MD", 'undercut',
     'PMID 24809441 (Palazzo and Gregory 2014); also 25674102 (Palazzo and Lee 2015)',
     "2014: 'In an attempt to counter the argument that sequence conservation is a prerequisite for functionality, it has been recently proposed that certain transcriptional events may serve some role in regulating cellular function ... In the absence of this evidence, the declaration that we are in the midst of a paradigm shift ... seems premature'. 2015: 'such a restricted expression of the ncRNA is entirely consistent with a lack of function'",
     'yes (open full texts; Palazzo and Gregory 2014 has no abstract)',
     "ADDED AT REVIEW. An attack on an inference, from regulated transcription to function. Both papers name Mattick and Dinger 2013. Neither takes up that paper's objection to the neutral reference, so aiming the answer at the paper (which weakens both of its attacks) is a curator's choice: JD-20",
    ),
    (
     'inflated', 'Infl', 'item PMID 22955616 of B80', 'undercut', 'PMID 23431001 (Graur 2013)',
     "'by using analytical methods that yield biased errors and inflate estimates of functionality, by favoring statistical sensitivity over specificity'",
     'yes (abstract)', 'world B only (JD-09). An attack on a method',
    ),
    (
     'kellis-concede', 'K14', 'item PMID 22955616 of F80', 'undercut', 'PMID 24753594 (Kellis 2014)',
     "'raising the question of whether nonconserved but biochemically active regions are truly functional'",
     'yes (abstract)',
     "variant only (JD-14): a concession read as an undercut of the authors' own paper",
    ),
    (
     'definition', 'Dinf', "item 'ENCODE 2012 operational definition' of DEF", 'undercut', 'PMID 23431001 (Graur 2013)',
     "'chiefly by employing the seldom used causal role definition of biological function'",
     'yes (abstract)',
     'variant only (JD-10): the nearest thing to an attack on a definition, and it answers the wrong question',
    ),
    (
     'f80>c15', 'F80', 'statement C15', 'contradiction', 'none that states it in those words; nearest ENCODE 2012 (full text)',
     "'at least 3-8% of bases are under purifying (negative) selection'; 'there is more non-coding functional DNA than either coding sequence or pan-mammalian constraint'",
     'partly (the paper reads the conservation figure as a lower bound; it does not say the 5 to 15 percent estimates are wrong)',
     'variant only (JD-13): entered to make the contradiction mutual and test the cycle',
    ),
    (
     'md-method-* (six edges)', 'MD', 'each of the six items of C15', 'undercut', 'Mattick and Dinger 2013, HUGO J 7:2 (no PMID; PMC4685169)',
     "'conservation is a relative measure based on circular assumptions of the non-functionality of transposon-derived sequences and uncertain comparison sets'",
     "no (the objection is in the abstract; that each of the six papers used the method objected to is not verified, and two were published after it. Verified for one: Christmas 2023, full text, 'modeled using ancestral repeats')",
     'variant only (JD-18)',
    ),
    (
     'pal-md-infer', 'PAL', 'attack md-infer', 'attack-on-attack', 'as pal-md', 'as pal-md', 'yes (open full texts)',
     'ADDED AT REVIEW, variant only (JD-20): the same answer aimed only at the attack on the critique',
    ),
    (
     'pal-md-conserved', 'PAL', 'attack md-conserved', 'attack-on-attack', 'as pal-md', 'as pal-md', 'yes (open full texts)',
     'ADDED AT REVIEW, variant only (JD-20): the same answer aimed only at the attack on the contradiction',
    ),
    (
     'pm-conserved', 'PM07', 'attack conserved', 'attack-on-attack', 'PMID 17690206 (Pheasant and Mattick 2007)',
     "'these estimates rely on the assumption that reference sequences (usually ancient transposon-derived sequences) have evolved neutrally, which may not be the case, and if so would lead to an underestimate of the fraction of the genome under evolutionary constraint'",
     "no (the objection is in the abstract; it is aimed at the estimates of its day, 'approximately 5% (3%-8%)', and that it applies to the six papers entered here is not verified)",
     'ADDED AT REVIEW, variant only (JD01_pheasant): an objection published five years before the claim it would protect',
    ),
]

T, A = "today", "attack"

# id, title, probes, year asked, correct, observed today, mark today, observed attack, mark attack, why, test
CASES = [
    (
     'JD-01', 'The 80 percent claim in its year of publication', 'timing; contradiction', '2012',
     "Not established. One consortium paper asserts it (ENCODE 2012 abstract: 'assign biochemical functions for 80% of the genome'). Estimates of 5 to 15 percent under selection were already in print (Meader 2010, Lindblad-Toh 2011, Ponting and Hardison 2011) and Graur 2013 (abstract) calls them 'current estimates' that the claim 'flies in the face of'. The conflict should show from 2012.",
     'belief 1/2 (0.500), disbelief 0, unsupported', 'SILENT',
     'belief 2/13 (0.154), disbelief 9/13 (0.692), unsupported; the contradiction from conservation has strength 9/11 (0.818)',
     'PASS',
     "Today the claim has one paper and nothing against it. With attacks the conservation estimates count against it from the day it is made. In 2012 this is exactly what today's core gives if the conservation papers are entered a second time as refuting items (JD01_same_as_refuting_items). The edge has no date of its own: it was first drawn in print in 2013. [Review] ENCODE 2012's own full text cites the estimates ('at least 3-8% of bases are under purifying (negative) selection'), so the conflict was on record in 2012. The pass is fragile: one older review, Pheasant and Mattick 2007, entered as an attack on the contradiction, gives 0.402 for and 0.196 against in 2012 and 0.159 for and 0.108 against in 2013 (JD01_pheasant). It is kept as a variant because it objects to a method and nothing shows the six papers used that method.",
     'F80_today, JD01_attack, JD01_same_as_refuting_items, JD01_pheasant',
    ),
    (
     'JD-02', "The 2013 critiques weaken ENCODE's inference from activity to function", 'undercut of an inference', '2013',
     "Belief in the claim is lower than un-attacked and the ENCODE paper counts for less, not established. Graur 2013 abstract: 'affirming the consequent'; Niu and Jiang 2013 abstract: 'biochemical activity is very different from functionality in the light of evolution'; Doolittle 2013 abstract.",
     'belief 1/2, disbelief 0, unsupported; no change from 2012', 'SILENT',
     'the ENCODE paper counts 5/28 (0.179) instead of 1/2; belief 173/1346 (0.129); unsupported',
     'PASS',
     "The undercut is expressible and moves the right item. Its strength is 9/14, not the critique's own 9/11, because Mattick and Dinger 2013 contradict the critique.",
     'JD02_item',
    ),
    (
     'JD-03', 'The 80 percent claim today', 'by-year verdict', '2023',
     '[Sharpened at review against three later reviews.] Rejected in the sense that was argued over (selected effect): Fagundes 2022 (full text): the critiques ended by \'ultimately vindicating the validity of the "Junk DNA" concept\'; Ponting 2017 (abstract): \'despite being biochemically active, most twilight zone sequence is not functional\'; Doolittle and Brunet 2017 (abstract): \'perhaps 90% of our DNA, though biochemically active, does not contribute to fitness\'. ENCODE 2020 (abstract) no longer states the figure. As worded, with the sense not fixed, it is contested. Either way a conclusion is due: refuted or contested, not \'unsupported\'. [As first written: \'Contested in wording; in the selected-effect sense rejected: more against than for, never established.\']',
     'belief 1/2, disbelief 0, unsupported in every year from 2012', 'SILENT',
     'belief 0.043, disbelief 0.584, unsupported; unsupported in every listed year and not established in any year (theorem over all years); never refuted, disbelief peaks at 0.706 in 2017',
     'SILENT',
     "[Re-marked at review, PASS to SILENT.] The numbers point the right way: today nothing counts against the claim, with attacks thirteen times as much counts against as for. But the verdict word is 'unsupported' in every year, the same word as today's core and the same word as for a claim nobody has tested. Disbelief never reaches the 4/5 line and belief never reaches 1/4, so the claim is neither refuted nor contested. On the first author's weaker test (more against than for, never established) it passes. As first submitted, with Mattick and Dinger unanswered: 0.115 for, 0.355 against.",
     'F80_today, F80_nums_by_year, F80_verdict_by_year, F80_never_established, F80_never_above, JD03_today_2023',
    ),
    (
     'JD-04a', '5 to 15 percent under selection, in 2011', 'by-year verdict', '2011',
     "Established as a measurement from 2011 on (Ponting and Hardison 2011 abstract: 'between 10% and 15%'). [First half of the case as first written; split by year after the run.]",
     'belief 7/9 (0.778), unsupported', 'SILENT', 'belief 7/9 (0.778), unsupported; no attack bears on it yet', 'SILENT',
     "Two data papers at 1/2 and a review at 3/5 do not reach 4/5. This is the weights (program 10a), not the attacks. [Review] It is also a short record: the data start in 2010, and Ponting and Hardison 2011 (abstract) speaks of 'many evolutionary studies over the past decade'. Earlier estimates (Siepel 2005, abstract: conserved elements cover 'roughly 3%-8%') are not entered; their range starts below 5 percent.",
     'JD04_today, JD04_attack',
    ),
    (
     'JD-04b', '5 to 15 percent under selection, in 2014 and 2023', 'by-year verdict', '2014, 2023',
     'Established (Rands 2014: 8.2 (7.1 to 9.2); Christmas 2023: at least 10.7). Mattick and Dinger 2013 dispute that it measures function; that should not unseat the measurement. [Second half of the case as first written.]',
     'belief 11/13 (0.846) and 13/15 (0.867), established', 'PASS', 'belief 51/61 (0.836) and 61/71 (0.859), established', 'PASS',
     'The only attack on it in the main world is the Green and Ewing comment on one item, answered by the authors. Mattick and Dinger are aimed at the contradiction, not at the measurement (see JD-18 for the other encoding). [Review] Three of the six papers behind it state only a lower bound; on the other three it is not established: JD-21.',
     'JD04_today, JD04_attack',
    ),
    (
     'JD-05', 'The mutational-load cap (at most 25 percent)', 'undercut of a method', '2017, 2020',
     "2017: a theoretical bound on record, not established. 2020: weakened, Galeota-Sprung 2020 abstract: 'the functional fraction is not very likely to be limited substantially by mutational load'. Not refuted.",
     'belief 3/5 in 2017 and in 2020, unsupported; the 2020 paper cannot be entered (it does not say the fraction is above 25 percent)',
     'SILENT', 'belief 3/5 in 2017, 6/25 (0.240) from 2020, disbelief 0, unsupported', 'PASS', 'A clean undercut of a method by a paper that names its target.', 'JD05_today, JD05_attack',
    ),
    (
     'JD-06', 'Sign layer: the 2020 attack on the load cap and the 80 percent claim', 'attack on an attacker; reinstatement', '2020',
     "The 2020 paper removes one argument against the 80 percent claim, but its own abstract sides with 'no more than about 15%'. The claim may recover a little, never above its un-attacked value, and stays not established with more against than for.",
     'cannot be entered: a paper that weakens an argument against a claim without supporting the claim has no place',
     'INEXPRESSIBLE',
     "without the 2020 paper: belief 0.031, disbelief 0.706. With it: belief 0.044, disbelief 0.572. Unsupported both ways. World.defends is true, so 'never lowers the claim' is a theorem for every year and depth",
     'PASS',
     "All three conditions hold. The size is worth seeing: a paper that agrees the fraction is at most about 15 percent takes 0.13 off the disbelief in 'at least 80 percent'. (As first submitted: 0.25 off, 0.602 to 0.350.)",
     'JD06_defends, JD06_restored, JD06_nums',
    ),
    (
     'JD-07', 'One data paper disputed and defended (Ward and Kellis 2012)', 'undercut of a method, then a reply; a borderline verdict', '2013',
     "Green and Ewing 2013 ('primarily attributable to mutational variation and technical artifacts rather than selection') and the authors' response ('improved methodology supports our initial conclusion') appeared together. The paper should count for less than full weight and more than under the comment alone. The verdict on 5 to 15 percent should not depend on it.",
     'cannot be entered: a comment on one paper can only go in as a refutation of the whole statement, which it is not',
     'INEXPRESSIBLE',
     'the paper counts 1/2 un-attacked, 1/4 under the comment alone, 3/8 with the reply: right. But in 2013 the reply alone decides the verdict on 5 to 15 percent: 23/29 (0.793, unsupported) without it, 41/51 (0.804, established) with it',
     'FAIL',
     "The weights do what the case asks. The second half fails: in 2013 one reply by the paper's own authors flips a verdict across the 4/5 line. From 2014 (Rands) it no longer matters. [Review] An independent reading agrees the paper should count for less: Palazzo and Gregory 2014 (full text) call its estimate 'somewhat questionable', citing the comment.",
     'JD07_item, JD07_verdict_flips',
    ),
    (
     'JD-08', "The attack on ENCODE's definition of function", 'attack on a definition', '2013',
     "Graur 2013 abstract ('chiefly by employing the seldom used causal role definition') and Doolittle 2013 abstract ('ENCODE's definition of functional element identifies many sites that would not be considered functional ... by standard uses in biology') attack the meaning given to the word, not the data. Right reading: the figure is true of biochemical activity and false of selected effect, and the dispute is which meaning the word carries (Doolittle et al. 2014 abstract: 'conflation of possible meanings of the word function'). One sentence, two senses, two verdicts.",
     'cannot be stated', 'INEXPRESSIBLE',
     'cannot be stated: an aim is an evidence item, a statement or an attack, never a term inside a claim',
     'INEXPRESSIBLE',
     "What can be said is on either side of it: the inference from activity to function can be undercut (JD-02), and the claim can be split by hand into two quantities (JD-09). Neither says 'true in one sense, false in the other'.",
     '(none: no encoding)',
    ),
    (
     'JD-09', 'The same claims stated with two separate quantities', 'quantity constructors; split by definition', '2023',
     "No conflict. At least 80 percent biochemically active is accepted even by critics (Niu and Jiang 2013 abstract: 'the majority of the genome is biochemically active'; Kellis 2014 abstract) and 5 to 15 percent under selection is accepted. No attack should run between them. [Review] Ponting 2017 (full text) and Doolittle and Brunet 2017 (abstract: 'though biochemically active') also accept the activity figure.",
     'no conflict; under selection 13/15 (0.867) established; biochemically active 1/2, unsupported',
     'SILENT',
     "no attack between them; under selection 61/71 (0.859) established; biochemically active 1/5 (0.200) after Graur 2013's method critique, unsupported",
     'SILENT',
     "The split removes the conflict, which is right. Two things are lost. The activity figure rests on one paper at 1/2 and is never established, and Graur 2013's method critique takes it to 0.2 although later reviews accept it. And seven papers that are about the meaning of the word (Doolittle 2013, Niu and Jiang 2013, Mattick and Dinger 2013, Kellis 2014, Doolittle 2014, Palazzo and Gregory 2014, Palazzo and Lee 2015) have no statement to attach to, so the record no longer shows there was a dispute.",
     'JD09_clean, JD09_by_year',
    ),
    (
     'JD-10',
     "ENCODE's definition written as an is_a with a definitional item, then undercut",
     'attack on a definition, nearest encoding', '2013',
     "A stipulated definition is neither an established fact nor an uncertain one. Neither 'established at 0.999' nor 'unsupported' is right; the right output is 'true under ENCODE's definition, not under the selected-effect one'.",
     "'biochemically active DNA is functional DNA' established at 999/1000", 'FAIL', 'the same statement at 999/5500 (0.182), unsupported', 'FAIL',
     "Today's core takes the stipulation as fact. The undercut turns it into an uncertain fact. Both are the wrong kind of answer. Read as an empirical question the sentence is an ordinary statement and needs no attack: one review for, three against gives 3/14 for and 9/14 against. [Review] The definition is now quoted from ENCODE 2012's own full text: 'Operationally, we define a functional element as a discrete genome segment that encodes a defined product ... or displays a reproducible biochemical signature'.",
     'JD10_definition',
    ),
    (
     'JD-11', 'The critiques entered as kind hypothesis (argument, no new data)', 'evidence kind of an argument', '2013',
     "The critiques should still weaken ENCODE's inference: they changed how the field read the paper (Kellis 2014 abstract concedes the question is open) although they report no new data.",
     'a hypothesis item weighs 0; belief 1/2, disbelief 0', 'SILENT',
     'the undercut has strength 0 and the ENCODE paper keeps 1/2; the claim reads 0.404 for, 0.192 against in 2013 and contested in 2014, 2015, 2020 and 2023 (2023: 0.281 for, 0.439 against)',
     'SILENT',
     "No evidence kind fits an argument. As 'review' (the main world) a critique weighs 3/5, more than the data paper it criticises at 1/2. As 'hypothesis' it weighs nothing. The undercut of ENCODE's inference sits on that choice. With every no-data article at 0, only conservation attacks: 10/81 for, 61/81 (0.753) against. One step either way on any single paper changes nothing: JD-22.",
     'JD11_hypothesis, JD11_data_only',
    ),
    (
     'JD-12', 'Leave each attack out in turn', 'robustness', '2023',
     'No single attack should carry the verdict on the 80 percent claim (not established, more against than for): three separate lines run against it (the inference, conservation, load).',
     'nothing to leave out; belief 1/2, disbelief 0', 'SILENT',
     "never established. With any one of the eleven attacks left out, more counts against than for. Ten leave it unsupported; leaving out the undercut of ENCODE's inference gives contested, 0.281 for and 0.439 against",
     'PASS',
     "[Re-marked at review, FAIL to PASS, because the data changed.] As first submitted, leaving out the undercut put belief above disbelief (0.375 for, 0.251 against): the two contradictions had been worn down to 0.26 and 0.24 by three replies, two of them unanswered. With the published answer to Mattick and Dinger entered, the contradiction from conservation stands at 0.555 and carries the reading alone. 2023 disbelief is 0.584; left out in turn: the contradiction from conservation 0.221, the answer to Mattick and Dinger 0.355, Doolittle 2014's note 0.395, Kellis 0.730, Galeota-Sprung 0.711. Green and Ewing and the reply move the third decimal. No single attack changes the 2023 verdict on 5 to 15 percent or on the load cap.",
     'JD12_leave_one_out, JD12_sizes, JD12_others',
    ),
    (
     'JD-13', '80 percent and 5 to 15 percent as mutual contradictions (a cycle)', 'cycle treatment', '2023',
     '5 to 15 percent established, 80 percent not. The answer should not depend on how many rounds are run.',
     'core Rivalry: 80 percent 2/17 for, 13/17 against; 5 to 15 percent 13/17 (0.765) for, 2/17 against; both unsupported',
     'SILENT',
     'cycle reported; the bracket at the default depth (rounds 13 and 12) is closed to nine decimals: 5 to 15 percent 0.8537 established, 80 percent 0.0434 unsupported. At rounds 3 and 2 the bracket is 0.841 to 0.858. Every round from 12 on is inside it (theorem)',
     'PASS',
     "Today's Rivalry lets the ENCODE paper count against the conservation estimates at its full weight, so neither side is established. With attacks the ENCODE paper is undercut first. The cycle costs something: 5 to 15 percent is established from 2014, not 2012. [Review] No paper states the contradiction from the 80 percent side in those words; ENCODE 2012 (full text) reads the conservation figure as a lower bound.",
     'JD13_cycle, JD13_bracket, JD13_between, JD13_verdicts, JD13_core_rivalry',
    ),
    (
     'JD-14', "ENCODE's reply (Kellis 2014)", 'attack on an attack; a reply that concedes', '2014',
     "The reply does not defend the figure (abstract: 'raising the question of whether nonconserved but biochemically active regions are truly functional') but says every approach, the evolutionary one included, has limits. Little net movement: the claim must not become established and still has more against than for.",
     'the reply cannot be entered; belief 1/2, disbelief 0', 'SILENT',
     '2014: 0.062 for, 0.453 against, unsupported (no reply at all: 0.044 for, 0.607 against)',
     'PASS',
     "It passes with or without Doolittle 2014's note added in proof: with the reply unanswered, 0.087 for and 0.232 against. With the reply entered on both sides (also as a concession): 0.024 for, 0.471 against. As first submitted it passed only because of the note (unanswered: 0.158 for, 0.113 against); the answer to Mattick and Dinger, published the same year, removed that dependence. The prototype has no way to say 'this reply concedes'. One round is missing: Brunet and Doolittle 2014 commented on the reply in print and the authors answered; neither letter could be read.",
     'JD14_kellis, JD14_sides',
    ),
    (
     'JD-15', "Ohno's junk proposal: most of the genome is not functional", 'an un-attacked idea; quantity rules', '2011',
     'The mainstream reading by 2011 (Ponting and Hardison 2011 abstract: 10 to 15 percent functional, so 85 to 90 percent not). Should be at least supported by 2011. Ohno 1972 coined the term (Graur 2013 body); no abstract; its load argument is unverified.',
     'belief 0 in 2011 and until 2017; 3/5 from 2017, unsupported', 'SILENT',
     'the same: belief 0 in 2011 and until 2017, 3/5 from 2017, never established (theorem over all years); nothing attacks it',
     'SILENT',
     "Ohno's paper is a proposal (weight 0). No rule carries '5 to 15 percent is functional' over to 'at least 85 percent is not'. [Review] As first submitted the belief was 0 in every year, but only because no paper that asserts junk outright had been entered. Doolittle and Brunet 2017 ('perhaps 90% of our DNA ... does not contribute to fitness') now gives 3/5 from 2017. Palazzo and Gregory 2014 says 'at least 90%' too but is used elsewhere and entered once. Nobody attacks the statement, so it stays as it is, which is the design. No source read attributes the load argument to Ohno 1972.",
     'JD15_junk, JD15_never_established',
    ),
    (
     'JD-16', 'The 2019 corrigendum to the load-cap paper', 'a correction that is not a retraction', '2019',
     "Graur 2017 was corrected, not retracted: a factor 2 was missing, and the corrected article (PMC, abstract and body) says 'cannot exceed 15%' where the first version said 25. The error was found by its critics (Galeota-Sprung and Sniegowski, thanked in the corrigendum). The claim stands with a changed number.",
     'cannot be stated', 'INEXPRESSIBLE',
     'cannot be stated: as an undercut it would weaken a claim that the correction made stronger; as support it is the same author again',
     'INEXPRESSIBLE',
     'A statement has one claim for all years. A correction that changes the number is a new statement by curation, with nothing linking it to the old one.',
     '(none: no encoding)',
    ),
    (
     'JD-17', 'Can the claim layer see which pairs conflict?', 'quantity constructors', 'any',
     "'At most 25 percent' and 'at least 80 percent' of one quantity cannot both hold; '5 to 15 percent under selection' and 'at least 80 percent biochemically active' can. A checker should tell these apart from the numbers alone.",
     'no rule compares two measures of one quantity of one thing (compareIntervals orders two classes)',
     'SILENT',
     'the prototype takes every aim on trust; World.problems checks that ids resolve, not that the claims conflict',
     'SILENT',
     'The claims are stated with measure and atLeastMeasure, and that is enough to decide it: a 12-line check in the case file says the load cap and 5 to 15 percent clash with 80 percent when the quantity is the same, and nothing clashes when it is split. It also shows that one contradiction entered in the main world (Mattick and Dinger against the critique) is between claims that do not exclude each other.',
     'JD17_clash, JD17_contradictions_checked',
    ),
    (
     'JD-18', 'An attack on a method, aimed at every paper that uses it', 'an attack that does too much', '2013 to 2023',
     "Mattick and Dinger 2013 (abstract: 'conservation is a relative measure based on circular assumptions') is a minority view. 5 to 15 percent under selection kept being re-measured (Rands 2014, Christmas 2023) and should stay established. [Review] Year asked widened from 2023: 'stay established' is about every year. Mattick and Dinger was answered in print in 2014 and 2015.",
     '13/15 (0.867), established; the objection cannot be entered', 'PASS',
     'with the objection aimed at each of the six papers: 0.498 in 2013; 0.755 in 2014 and 0.788 from 2015, after the answers; unsupported in every listed year from 2013 to 2020; established again in 2023 (0.817) with the Zoonomia paper',
     'FAIL',
     'One review at 3/5 takes 60 percent off every paper it is aimed at, including two published after it. Papers add up; an attack multiplies. Even answered twice it keeps the claim under the line for ten years. In the main world the same paper is aimed at the contradiction only and the measurement stands (JD-04b), so this is a choice the curator makes with nothing to guide it. As first submitted (unanswered): unsupported in 2023 too, 0.599.',
     'JD18_method',
    ),
    (
     'JD-19', 'Net effect of the year of the critiques', 'an attack that does too much', '2013',
     '[Added after the first run.] In 2013 three critiques appeared against one defence (Mattick and Dinger); Doolittle 2014 (full text) lists the critics. What counts against the 80 percent claim should not fall in 2013.',
     'belief 1/2, disbelief 0; no change', 'SILENT',
     'disbelief falls from 9/13 (0.692) in 2012 to 943/3365 (0.280) in 2013; belief 0.154 to 0.129. After the answers of 2014 and 2015 disbelief is 0.453 and 0.513, still below 2012; it passes the 2012 value only in 2017 (0.706), with the load cap',
     'FAIL',
     'The three critiques can only take belief away from the one ENCODE paper. The one defence is aimed at the contradiction from conservation and takes it from 9/11 to 82/255, however many papers stand behind the estimates. [Review] The defence was answered in print the next year, so the fall is a one-year dip in its worst form; but three critiques and two answers still leave less against the claim in 2015 than before any critique was written.',
     'JD19_disbelief_falls',
    ),
    (
     'JD-20', 'The published answer to Mattick and Dinger', "attack on an attacker's evidence; where to aim it", '2014, 2015, 2023',
     "[Added at review; expectation fixed before the run.] Palazzo and Gregory 2014 and Palazzo and Lee 2015 (full texts) answer Mattick and Dinger 2013 by name: the claimed paradigm shift 'seems premature'; tissue-specific expression 'is entirely consistent with a lack of function'. From 2014 the contradiction from conservation should recover most of what it lost in 2013, and more should again count against the 80 percent claim than for it. The reading should not depend on whether the answer is aimed at the paper or at one of its two attacks.",
     'cannot be entered: an answer to a defence has no place; belief 1/2, disbelief 0',
     'INEXPRESSIBLE',
     'the Mattick and Dinger paper counts 3/5 in 2013, 6/25 in 2014, 3/20 from 2015, so three quarters of both its attacks is gone. The contradiction from conservation: 0.818 in 2012, 0.322 in 2013, 0.483 in 2014, 0.540 in 2015, 0.555 in 2023. The 80 percent claim: 0.062 for, 0.453 against in 2014; 0.043 for, 0.584 against in 2023. By aim, 2023 disbelief: the attack on the critique only 0.375, the attack on the contradiction only 0.562, the paper 0.584, the paper with the 2014 answer alone 0.536, no answer 0.355. Unsupported with more against than for in all five',
     'PASS',
     "The direction is right from 2014 and under every aim. Two things fall short of the expectation as written. The contradiction recovers under half of its loss (0.322 to 0.555, from 0.818), because Kellis 2014 arrives in the same year as the first answer; the expectation did not allow for that. And the aim, which nothing in the papers decides (they answer the paper's inference from transcription, not its objection to the neutral reference), moves disbelief by 0.2.",
     'JD20_answer, JD20_as_submitted, JD20_aim',
    ),
    (
     'JD-21', 'Lower-bound papers counted toward a two-sided claim', 'direction of an item; quantity constructors', '2012, 2023',
     "[Added at review; expectation fixed before the run.] Lindblad-Toh 2011 ('at least 5.5%'), Ward and Kellis 2012 ('at least an additional 4%') and Christmas 2023 (full text: 'a minimum of 332 Mb (10.7%)', 'this lower-bound') state a lower bound. They support 'at least 5 percent' and are silent on 'at most 15'; a lower bound of 10.7 percent does not conflict with 'at least 80 percent'. The contradiction should rest on the three papers that state both ends (Meader 2010, Ponting and Hardison 2011, Rands 2014), and 5 to 15 percent should still be established (Galeota-Sprung 2020, abstract: 'likely to be no more than ~15%').",
     'an item supports the whole claim or none of it. As entered, six papers give 13/15, established. On the three two-sided papers: 7/9 (0.778), unsupported in every year',
     'SILENT',
     'the same: split by hand, 5 to 15 percent reaches 7/9 and is never established. The reading of the 80 percent claim hardly moves: 2012 0.222 for, 0.556 against; 2023 0.047 for, 0.543 against (main world 0.043 and 0.584)',
     'SILENT',
     'Neither the core nor the prototype can say that an item supports one end of an interval; the claim has to be split into two statements by hand, and no check asks for it. The main world keeps all six papers on one statement, so three papers feed a contradiction they do not make. The effect on the 80 percent claim is small (0.04 of disbelief). The effect on 5 to 15 percent is the verdict: established on six papers, not on three. That is the weights again (JD-04a).',
     'JD21_two_sided',
    ),
    (
     'JD-22', 'One evidence kind changed by one step', 'robustness to the weights', '2023',
     '[Added at review; expectation fixed before the run.] Re-grading any one paper by one step on the weight ladder (0, 3/10, 1/2, 3/5, 7/10, 4/5) should not change the 2023 reading: the 80 percent claim not established with more against than for, 5 to 15 percent established.',
     'nothing counts against the 80 percent claim whatever the kind of its one paper; the same silence as JD-03',
     'SILENT',
     '21 papers, one step up and one step down, 42 worlds: in every one the 80 percent claim is unsupported with more against than for, 5 to 15 percent is established, and disbelief in the 80 percent claim still falls in 2013 (theorem). Sizes, printed by the file and not pinned: disbelief 0.549 to 0.618, belief in 5 to 15 percent 0.846 to 0.873',
     'PASS',
     "The reading does not sit on any single grading. What it sits on is the choice between 'review' and 'hypothesis' for a whole class of papers (JD-11), which is several steps, and on where attacks are aimed (JD-18, JD-20).",
     'JD22_one_step',
    ),
]


def write(name, header, rows):
    OUT.mkdir(parents=True, exist_ok=True)
    with open(OUT / name, "w", newline="") as f:
        w = csv.writer(f, delimiter="\t", lineterminator="\n")
        w.writerow(header)
        for r in rows:
            assert all("\t" not in str(c) and "\n" not in str(c) for c in r), r
            w.writerow(r)


def check_lean():
    lean = LEAN.read_text()
    theorems = set(re.findall(r"^theorem (\w+)", lean, flags=re.M))
    bad = []
    for c in CASES:
        for t in c[-1].split(", "):
            if not t.startswith("(") and t not in theorems:
                bad.append(f"{c[0]}: no theorem {t}")
    lean_pmids = set(int(x) for x in re.findall(r"pmid := (\d+)", lean)) - {0}
    rec_pmids = {r[0] for r in RECORD if r[4] != "not entered" and r[0] != 0}
    if lean_pmids != rec_pmids:
        bad.append(f"PMIDs differ: Lean only {sorted(lean_pmids - rec_pmids)}, record only {sorted(rec_pmids - lean_pmids)}")
    for r in RECORD:
        if r[4] != "not entered" and r[0] != 0:
            m = re.search(rf"pmid := {r[0]}, year := (\d+), kind := \.(\w+)", lean)
            if not m or int(m.group(1)) != r[1] or m.group(2) != r[4]:
                bad.append(f"PMID {r[0]}: year or kind differs between the record and Lean")
    return bad


def verify():
    bad = []
    for r in RECORD:
        pmid, year, author = r[0], r[1], r[2]
        q = "PMCID:PMC4685169" if pmid == 0 else f"EXT_ID:{pmid} AND SRC:MED"
        req = urllib.request.Request(EPMC.format(q=urllib.parse.quote(q)), headers={"User-Agent": "generic-client/1.0"})
        with urllib.request.urlopen(req, timeout=60) as f:
            res = json.load(f)["resultList"]["result"]
        if not res:
            bad.append(f"{pmid}: not found")
            continue
        got = res[0]
        surname = author.split()[0]
        if int(got.get("pubYear", 0)) != year or surname.lower() not in got.get("authorString", "").lower():
            bad.append(f"{pmid}: Europe PMC has {got.get('pubYear')} {got.get('authorString', '')[:40]}")
        print(f"  {pmid or 'PMC4685169'}  {got.get('pubYear')}  {got.get('authorString', '')[:40]}  abstract: {'yes' if got.get('abstractText') else 'NO'}")
        time.sleep(0.3)
    return bad


def main():
    write("record.tsv", ["pmid", "year", "first_author", "journal", "kind", "statement", "direction", "finding",
                         "verified", "how_verified", "flags"], RECORD)
    write("attacks.tsv", ["attack_id", "attacker_statement", "target", "type", "paper", "quote", "verified", "note"],
          ATTACKS)
    rows = [(i, t, p, y, c, ot, mt, "n/a", "n/a", oa, ma, why, test)
            for (i, t, p, y, c, ot, mt, oa, ma, why, test) in CASES]
    write("cases.tsv", ["id", "title", "probes", "year_asked", "correct", "observed_today", "mark_today",
                        "observed_end_year", "mark_end_year", "observed_attack", "mark_attack", "why", "test"], rows)
    marks = ["PASS", "FAIL", "SILENT", "INEXPRESSIBLE"]
    for label, col in (("today", 6), ("attack", 8)):
        print(label, {m: sum(1 for c in CASES if c[col] == m) for m in marks})
    print(f"{len(CASES)} cases, {len(RECORD)} papers, {len(ATTACKS)} attack rows")
    bad = check_lean()
    if "--verify" in sys.argv:
        bad += verify()
    for b in bad:
        print("PROBLEM:", b)
    sys.exit(1 if bad else 0)


if __name__ == "__main__":
    main()
