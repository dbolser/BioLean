"""Program 11b, case study "junkdna": the program 11 study re-run under four rule switches.

Program 11's record, attacks and cases are frozen (data/stress/11/junkdna/). This script writes
data/stress/11b/junkdna/ and nothing else. The Lean side is BioLean/Stress/Attack2/Junkdna.lean.

Two stages, kept apart on purpose:

  uv run python scripts/stress/attack2_junkdna.py pre    attack_kinds.tsv and predicted.tsv
  uv run python scripts/stress/attack2_junkdna.py post   grid.tsv, end_year_rows.tsv, dropped.tsv

`pre` is the pre-registration: the kind of every attack, judged from the attacking paper, and the
predicted mark of every case under each switch. It was written and saved before anything was
evaluated under a new rule. `post` never rewrites those two files; it reads predicted.tsv from
disk and compares. `pre` refuses to overwrite an existing predicted.tsv.

Every sentence quoted in attack_kinds.tsv was re-read on Europe PMC on 2026-11-14 (abstract through
the search call by PMID; full text through the fullTextXML call where the abstract is missing or
silent). Those calls send a PMID or PMCID and a generic client name, nothing else.

Re-check, 2026-11-19. The tables were found complete and were checked, not redone. KINDS, GENERAL and
PREDICTED (the pre-registration) are untouched and the two files they wrote are untouched. Changed in
the `post` part only: the JD-01 rows now give the Pheasant variant under each setting (a comment in the
Lean file had it wrong for "all on"); six rows cite the new size theorems; the ENCODE 2020 abstract in
dropped.tsv is now re-read and no longer marked unverified. No mark changed.
"""
import csv
import sys
from fractions import Fraction
from pathlib import Path

ROOT = Path(__file__).resolve().parents[2]
LEAN = ROOT / "BioLean/Stress/Attack2/Junkdna.lean"
P11 = ROOT / "data/stress/11/junkdna"
OUT = ROOT / "data/stress/11b/junkdna"

ON_A = ("wA (main) and the worlds built on it: wHypCrit, wDataOnly, wMutual, wNoKellis, wKellisOnly, wKellisBoth, "
        "wMethod, wNoPal, wPalInfer, wPalConserved, wPal14, wTwoSided, wPheasant, the 42 wKind worlds, "
        "the eleven leave-one-out worlds")

# attack id, world, kind, other kind considered, sentence, where the sentence was read, confidence,
# hard to call, note
KINDS = [
    ("infer", ON_A, "method", "reidentify",
     "Graur 2013: 'This absurd conclusion was reached through various means, chiefly by employing the seldom used \"causal role\" definition of biological function ... by committing a logical fallacy known as \"affirming the consequent,\" ... Here, we detail the many logical and methodological transgressions involved in assigning functionality to almost every nucleotide in the human genome.'",
     "abstract of PMID 23431001, Europe PMC, re-read 2026-11-14",
     "low", "yes",
     "HARD TO CALL. The paper's own words are 'logical and methodological transgressions', and it does not say the biochemical signal was an artefact: that is 'method'. But the other two papers on the attacking statement can be read as 're-identify': Niu and Jiang 2013 (abstract, PMID 23268340) 'The biochemical activity is very different from functionality in the light of evolution'; Doolittle 2013 (abstract, PMID 23479647) 'ENCODE's definition of functional element identifies many sites that would not be considered functional'. That is 'what was measured is real, and it is something other than what was claimed'. Entered as method. The other reading is registered as a sensitivity run (rows SENS-* of predicted.tsv), not as the result."),
    ("conserved", ON_A + " (in wTwoSided its statement holds three papers)", "contradiction", "",
     "Graur 2013: 'This claim flies in the face of current estimates according to which the fraction of the genome that is evolutionarily conserved through purifying selection is less than 10%.'",
     "abstract of PMID 23431001, Europe PMC, re-read 2026-11-14",
     "high", "no",
     "The aim (a whole statement) fixes the kind, and the sentence agrees: the claim is said to be false. The paper that draws the contradiction is not one of the attacking statement's own six papers (program 11's note)."),
    ("load", ON_A, "contradiction", "",
     "Graur 2017: 'Mutational load considerations lead to the conclusion that the functional fraction within the human genome cannot exceed 25%, and is probably considerably lower.'",
     "abstract of PMID 28854598, Europe PMC, re-read 2026-11-14 (Europe PMC lists an erratum, PMID 31697388)",
     "high", "no",
     "The aim fixes the kind; a cap of 25 percent on one quantity excludes 'at least 80 percent' of it."),
    ("md-conserved", ON_A, "reply", "method (if it were aimed at the six papers: that is md-method-*)",
     "Mattick and Dinger 2013: 'Recently articles have been published disputing the main finding of the ENCODE project ... based primarily on low sequence conservation ... Here we challenge these arguments, showing that conservation is a relative measure based on circular assumptions of the non-functionality of transposon-derived sequences and uncertain comparison sets'",
     "abstract of PMC4685169 (no PMID), Europe PMC, re-read 2026-11-14",
     "high", "no",
     "The aim (an attack) fixes the kind, and the sentence agrees: it answers the argument from conservation by name."),
    ("md-infer", ON_A, "contradiction", "reply",
     "Mattick and Dinger 2013: 'We argue that the extent of precise dynamic and differential cell- and tissue-specific transcription and splicing observed from the majority of the human genome is a more reliable indicator of genetic function than conservation'",
     "abstract of PMC4685169, Europe PMC, re-read 2026-11-14",
     "low", "yes",
     "HARD TO CALL. The aim (a whole statement) fixes the kind as contradiction. The sentence is an answer to the critique more than a denial of it, and the two claims do not exclude each other (program 11, JD17_contradictions_checked). As a reply it would have to be aimed at the attack 'infer'. Left as program 11 placed it: placement is frozen."),
    ("kellis", ON_A + " (not in wNoKellis)", "reply", "none fits well",
     "Kellis 2014: 'Here, we review the strengths and limitations of biochemical, evolutionary, and genetic approaches for defining functional DNA segments'",
     "abstract of PMID 24753594, Europe PMC, re-read 2026-11-14",
     "low", "yes",
     "HARD TO CALL. The aim fixes the kind as reply. The abstract does not answer the contradiction from conservation and does not defend 80 percent; it says every approach has limits. Aimed by curation in program 11 ('weak'). Placement is frozen."),
    ("d14-kellis", ON_A + " (not in wNoKellis, wKellisOnly)", "reply", "",
     "Doolittle et al. 2014, note added in proof: 'these authors focus on reconciling \"the strengths and limitations of biochemical, evolutionary, and genetic approaches for defining functional DNA segments\" but avoid dealing with the central conceptual issue, which is the problematic nature of \"function\" itself.'",
     "full text of PMC4041003 (PMID 24814287), Europe PMC fullTextXML, re-read 2026-11-14; not in the abstract",
     "high", "no",
     "The aim fixes the kind, and the sentence names the reply it answers (Kellis et al. 2014)."),
    ("gs-load", ON_A + "; also wB, aimed at the same paper on SL25", "method", "nonreplication",
     "Galeota-Sprung 2020: 'Our approach is different from previous work that compared mean fitness at mutation-selection equilibrium with the fitness of an individual who has no deleterious mutations; we show that such an individual is exceedingly unlikely to exist. We find that the functional fraction is not very likely to be limited substantially by mutational load'",
     "abstract of PMID 32108234, Europe PMC, re-read 2026-11-14",
     "high", "no",
     "It says the earlier calculation rested on a comparison that cannot occur: a weak method. It is a different calculation ('Our approach is different'), not a repeat that failed, and it reports no measurement of its own, so not nonreplication. The same abstract sides with 'no more than ~15%'."),
    ("ge-wk", ON_A + " (not in wTwoSided); also wB, aimed at the same paper on S15", "reidentify", "method",
     "Green and Ewing 2013: 'We find on closer inspection of their data that the polymorphism trends are primarily attributable to mutational variation and technical artifacts rather than selection.'",
     "abstract of PMID 23661742, Europe PMC (publication type Comment; 'Comment on' PMID 22956687), re-read 2026-11-14",
     "medium", "yes",
     "HARD TO CALL, and the one kind here that S2 acts on. The sentence says what the reported signal really is (mutation-rate variation and artefact, not selection): 'the result was really something else', on the authors' own data. Program 11 noted it as 'an attack on a method', and the authors' reply calls it 'corrections to our methodology'; a stricter reader could say method. Chosen from the comment's own sentence, which is about the result, not about what the method could see. Note what S2 will then do with it: the re-identified paper supports only the lower end of the claim it is entered on (5 to 15 percent), and Green and Ewing say nothing against 5 to 15 percent."),
    ("wk-reply", ON_A + " (not in wTwoSided); also wB", "reply", "",
     "Ward and Kellis 2013: 'Green and Ewing propose corrections to our methodology, which we incorporate and extend here. The improved methodology supports our initial conclusion of extensive lineage-specific constraint concentrated in ENCODE elements.'",
     "abstract of PMID 23661743, Europe PMC ('Comment on' PMID 23661742), re-read 2026-11-14",
     "high", "no",
     "The aim fixes the kind, and the sentence names the comment it answers. Same authors as the paper defended."),
    ("pal-md", ON_A + " (not in wNoPal, wPalInfer, wPalConserved; in wPal14 its statement holds the 2014 paper only)", "method", "",
     "Palazzo and Gregory 2014: 'it is imperative that those who claim that the vast majority of intergenic transcription is functional test their hypotheses. In the absence of this evidence, the declaration that we are in the midst of a paradigm shift with regards to eukaryotic genomes and gene expression [120] seems premature.' Palazzo and Lee 2015: 'Some researchers have tried to claim tissue-specific expression patterns provide some proof of functionality (... Mattick and Dinger, 2013); however, such a restricted expression of the ncRNA is entirely consistent with a lack of function.'",
     "full texts of PMC4014423 (PMID 24809441, no abstract; reference 120 is Mattick and Dinger 2013) and PMC4306305 (PMID 25674102), Europe PMC fullTextXML, re-read 2026-11-14",
     "high", "no",
     "Both say the evidence offered (regulated transcription) cannot show what is claimed: a weak method. The target is a review with no result of its own to re-identify or replicate."),
    ("inflated", "wB", "method", "",
     "Graur 2013: 'by using analytical methods that yield biased errors and inflate estimates of functionality, by favoring statistical sensitivity over specificity'",
     "abstract of PMID 23431001, Europe PMC, re-read 2026-11-14",
     "high", "no",
     "The sentence is about the analytical method."),
    ("kellis-concede", "wKellisBoth (variant, JD-14)", "method", "none fits",
     "Kellis 2014: 'the biochemically active regions cover a much larger fraction of the genome than do evolutionarily conserved regions, raising the question of whether nonconserved but biochemically active regions are truly functional.'",
     "abstract of PMID 24753594, Europe PMC, re-read 2026-11-14",
     "low", "yes",
     "HARD TO CALL. A concession by the authors of the attacked paper, read in program 11 as an undercut of their own inference. It raises a question about what the assay shows; nearest kind method. No kind says 'the authors concede'."),
    ("definition", "wDef (variant, JD-10)", "method", "none fits",
     "Graur 2013: 'chiefly by employing the seldom used \"causal role\" definition of biological function and then applying it inconsistently to different biochemical properties'",
     "abstract of PMID 23431001, Europe PMC, re-read 2026-11-14",
     "low", "yes",
     "HARD TO CALL. An attack on a definition. None of the six kinds is 'that word does not mean that'. Read as method (the default for an item attack): it removes support and adds nothing against, which is the less wrong of two wrong answers for a stipulation."),
    ("f80>c15", "wMutual (variant, JD-13)", "contradiction", "",
     "No paper states it. Nearest, ENCODE 2012 full text as program 11 quoted it: 'at least 3-8% of bases are under purifying (negative) selection'; 'there is more non-coding functional DNA than either coding sequence or pan-mammalian constraint'",
     "program 11's attacks.tsv; not re-read in this run (the Europe PMC abstract of PMID 22955616 was re-read and does not contain it)",
     "low", "no",
     "The aim fixes the kind. Entered in program 11 only to make the contradiction mutual and test the cycle. The quote is UNVERIFIED in this run."),
    ("md-method-20693480", "wMethod (variant, JD-18)", "method", "",
     "Mattick and Dinger 2013: 'conservation is a relative measure based on circular assumptions of the non-functionality of transposon-derived sequences and uncertain comparison sets'",
     "abstract of PMC4685169, Europe PMC, re-read 2026-11-14",
     "high", "no",
     "The sentence is about the method. That Meader 2010 used the method objected to is not verified (program 11)."),
    ("md-method-21993624", "wMethod", "method", "", "as md-method-20693480", "as md-method-20693480", "high", "no",
     "Aimed at Lindblad-Toh 2011; that it used the method objected to is not verified."),
    ("md-method-21875934", "wMethod", "method", "", "as md-method-20693480", "as md-method-20693480", "high", "no",
     "Aimed at Ponting and Hardison 2011; not verified."),
    ("md-method-22956687", "wMethod", "method", "", "as md-method-20693480", "as md-method-20693480", "high", "no",
     "Aimed at Ward and Kellis 2012; not verified."),
    ("md-method-25057982", "wMethod", "method", "", "as md-method-20693480", "as md-method-20693480", "high", "no",
     "Aimed at Rands 2014, published after the objection; not verified."),
    ("md-method-37104599", "wMethod", "method", "", "as md-method-20693480", "as md-method-20693480", "high", "no",
     "Aimed at Christmas 2023, published after the objection; program 11 verified this one from its full text ('modeled using ancestral repeats')."),
    ("pal-md-infer", "wPalInfer (variant, JD-20)", "reply", "", "as pal-md", "as pal-md", "high", "no",
     "The aim (the attack md-infer) fixes the kind. Same two papers as pal-md."),
    ("pal-md-conserved", "wPalConserved (variant, JD-20)", "reply", "", "as pal-md", "as pal-md", "medium", "no",
     "The aim (the attack md-conserved) fixes the kind. Neither paper takes up Mattick and Dinger's objection to the neutral reference (program 11), so this aim is the curator's."),
    ("pm-conserved", "wPheasant (variant, JD-01)", "reply", "method (it is an objection to how the estimates are made)",
     "Pheasant and Mattick 2007: 'these estimates rely on the assumption that reference sequences (usually ancient transposon-derived sequences) have evolved neutrally, which may not be the case, and if so would lead to an underestimate of the fraction of the genome under evolutionary constraint.'",
     "abstract of PMID 17690206, Europe PMC, re-read 2026-11-14",
     "medium", "no",
     "The aim fixes the kind. In content it is a method objection to the estimates of its day, published five years before the edge it is aimed at."),
]

GENERAL = (
    "Read off the entry before any run. S3: no attack in any world of this study is a retraction (the 2019 corrigendum, "
    "JD-16, is not an attack in any world), so S3 must equal the baseline on every case (Rules.s3_inert). S2: one attack "
    "is a re-identification, ge-wk; it acts on 5 to 15 percent only (C15, S15), and through that on the strength of the "
    "contradiction 'conserved'. No refuting item is on record anywhere, so the S2 guard cannot fire. S1: four replies in "
    "the main world (md-conserved, kellis, d14-kellis, wk-reply). S4: one attacker has disbelief with the baseline reply "
    "rule (Dinf, contradicted by md-infer); with S1 on, every answered attack has. Hand arithmetic on the count scale "
    "(count = w / (1 - w); belief = own counts / (1 + all counts)).")

# id, program 11 mark, S1, S2, S3, S4, all, how the mark is read, reasoning
PREDICTED = [
    ("JD-01", "PASS", "PASS", "PASS", "PASS", "PASS", "PASS",
     "PASS if 2012 is not established and something counts against",
     "In 2012 only the contradiction from conservation has strength; no reply, comment or critique is published. Nothing counts against C15, so S4 reads it as before. Every setting: 2/13 for, 9/13 against."),
    ("JD-02", "PASS", "PASS", "PASS", "PASS", "PASS", "PASS",
     "PASS if in 2013 the ENCODE paper weighs less than 1/2 and belief is below 1/2",
     "S1: nothing is aimed at 'infer' (md-infer is a contradiction of Dinf, not a reply), so the paper stays at 5/28. S2: 'infer' is method. S4 and all: Dinf is 9/14 for, 3/14 against, so its strength falls to 3/7 and the paper weighs 2/7 (0.286), still below 1/2."),
    ("JD-03", "SILENT", "SILENT", "SILENT", "SILENT", "SILENT", "PASS",
     "PASS if 2023 reads refuted or contested; SILENT if unsupported",
     "S1: replies take less off the contradiction (about 0.77 in place of 0.555), so 2023 disbelief rises to about 0.77: short of 4/5, unsupported. Peak about 0.795 in 2017, still short. S2: 5 to 15 percent loses a little, so slightly less against than baseline. S4: only Dinf changes (0.76 for 0.79). ALL: S1 with S4 cancels the Kellis reply outright (3/8 for, 3/8 against, net 0) and the comment on Ward and Kellis (1/3, 1/3, net 0), so the contradiction is about 0.82 and 2023 reads about 0.022 for, 0.815 against: refuted, by 0.015. Low confidence on that margin."),
    ("JD-04a", "SILENT", "SILENT", "SILENT", "SILENT", "SILENT", "SILENT",
     "PASS if 2011 is established",
     "No attack bears on C15 in 2011. 7/9 under every setting."),
    ("JD-04b", "PASS", "PASS", "SILENT", "PASS", "PASS", "PASS",
     "PASS if established in 2014 and in 2023; SILENT if unsupported in either",
     "S2: Green and Ewing count once against 5 to 15 percent at strength 1/4 (count 1/3). 2014: 153/193 = 0.793, unsupported; 2023: 183/223 = 0.821, established. A PASS lost. S1: the comment is at 1/3 not 1/4, the paper weighs 1/3: 5/6 and 6/7, established. S4: nothing counts against GE under the baseline reply rule, same as baseline. ALL: reply and comment cancel (net 0), so 11/13 and 13/15, and S2 has nothing to add."),
    ("JD-05", "PASS", "PASS", "PASS", "PASS", "PASS", "PASS",
     "PASS if L25 is 3/5 in 2017, lower in 2020, not refuted",
     "gs-load is method, has no reply, and nothing counts against GS. 3/5 then 6/25 under every setting."),
    ("JD-06", "PASS", "PASS", "PASS", "PASS", "PASS", "PASS",
     "PASS if adding gs-load raises belief in F80 a little, never above 1/2, and F80 stays not established with more against than for",
     "World.defends is a graph check and does not read the rules; Rules.reinstate_of_defends holds for every setting. Numbers move, direction does not. Under ALL the 2020 paper may take the claim from refuted (2017) back to unsupported; the case allows that."),
    ("JD-07", "FAIL", "FAIL", "FAIL", "FAIL", "FAIL", "FAIL",
     "PASS if the paper weighs between 1/4 and 1/2 with the reply, and the 2013 verdict on C15 is the same with no exchange, with the comment alone, and with comment and reply",
     "S1: comment at 1/3, paper at 1/3; C15 in 2013 is 23/29 without the reply and exactly 4/5 with it: the reply still decides. S2: paper at 3/8 as baseline, but the comment now also counts against: 23/35 = 0.657 without the reply, about 0.755 with it, 9/11 with no exchange. The reply no longer decides; the comment does, and the reply cannot restore the verdict. S4: as baseline. ALL: the reply cancels the comment outright, so the paper is back at 1/2 (not 'less than full weight') and the reply alone moves C15 from about 0.657 to 9/11."),
    ("JD-08", "INEXPRESSIBLE", "INEXPRESSIBLE", "INEXPRESSIBLE", "INEXPRESSIBLE", "INEXPRESSIBLE", "INEXPRESSIBLE",
     "no encoding",
     "No switch adds an aim at a term inside a claim."),
    ("JD-09", "SILENT", "SILENT", "SILENT", "SILENT", "SILENT", "SILENT",
     "PASS if in 2023 both B80 and S15 are established and no attack runs between them",
     "B80 has one paper at 1/2 under a method critique with no reply: 1/5 under every setting. S15 in 2023: established under every setting (S2: 183/223)."),
    ("JD-10", "FAIL", "FAIL", "FAIL", "FAIL", "FAIL", "FAIL",
     "FAIL while the answer is 'an uncertain fact'",
     "One method attack, no reply, nothing against Dinf in wDef: 999/5500 under every setting."),
    ("JD-11", "SILENT", "SILENT", "SILENT", "SILENT", "SILENT", "SILENT",
     "PASS if in 2013 the critiques weaken the ENCODE paper",
     "A hypothesis item weighs 0, so the undercut has strength 0 under every rule and the paper keeps 1/2. The claim's verdict word may change with S1 (2013 perhaps contested), but the case is about the paper's weight."),
    ("JD-12", "PASS", "PASS", "PASS", "PASS", "PASS", "PASS",
     "PASS if, with each attack left out in turn, F80 in 2023 is not established and more counts against than for (program 11's test; the verdict word may differ)",
     "Three lines run against the claim under every setting; with the contradiction from conservation out, the undercut and the load cap still leave about 0.08 for, 0.22 against. Under ALL the main-world word is 'refuted' and several single attacks take it back to 'unsupported'; that is recorded, not marked."),
    ("JD-13", "PASS", "PASS", "PASS", "PASS", "PASS", "PASS",
     "PASS if in 2023 C15 is established, F80 is not, and no verdict changes with one more round (flipsAt empty)",
     "F80 as an attacker is weak (belief about 0.04). S2: C15 about 0.816, still established. S4 and ALL: more counts against F80 than for it, so its net strength is 0 from round 3 on and the cycle is dead: the rounds settle."),
    ("JD-14", "PASS", "PASS", "PASS", "PASS", "PASS", "PASS",
     "PASS if in 2014 F80 is not established and more counts against than for",
     "S1 by hand: about 0.03 for, 0.70 against. Under ALL the note added in proof cancels the reply outright."),
    ("JD-15", "SILENT", "SILENT", "SILENT", "SILENT", "SILENT", "SILENT",
     "PASS if JUNK is supported by 2011",
     "Nothing attacks JUNK; no rule carries C15 over to it. 0 in 2011 under every setting."),
    ("JD-16", "INEXPRESSIBLE", "INEXPRESSIBLE", "INEXPRESSIBLE", "INEXPRESSIBLE", "INEXPRESSIBLE", "INEXPRESSIBLE",
     "no encoding",
     "A corrigendum is not a retraction; S3 has no notice to read and a statement still has one claim for all years."),
    ("JD-17", "SILENT", "SILENT", "SILENT", "SILENT", "SILENT", "SILENT",
     "PASS if a checker tells which claims conflict",
     "The kind checker asks that a kind fits its aim, not that two claims conflict."),
    ("JD-18", "FAIL", "FAIL", "FAIL", "FAIL", "FAIL", "FAIL",
     "PASS if C15 is established in every listed year from 2013 to 2023 in wMethod",
     "The six method undercuts have no reply aimed at them, so S1 does not reach them. 2013 about 0.5 under every setting. ALL, 2015 to 2020: about 0.7999, a hair under."),
    ("JD-19", "FAIL", "FAIL", "FAIL", "FAIL", "FAIL", "FAIL",
     "PASS if disbelief in F80 does not fall from 2012 to 2013",
     "S1: one review now divides the contradiction's count by 1 + 3/2 in place of taking 60 percent: 2013 disbelief about 0.57 against 0.692 in 2012. It still falls, by less (baseline 0.280). S2: slightly worse than baseline. S4: as baseline. ALL: the reply is subtracted a second time (belief minus disbelief), about 0.35."),
    ("JD-20", "PASS", "PASS", "PASS", "PASS", "PASS", "FAIL",
     "PASS if in 2023 more counts against F80 than for it in all five worlds AND the verdict word is the same whether the answer is aimed at the paper, at md-infer or at md-conserved",
     "S1, S2, S4: unsupported with more against than for under every aim (S1 by hand: 0.77 paper, 0.67 md-infer, 0.73 md-conserved). ALL: aimed at the paper or at md-conserved the claim reads refuted (about 0.815, 0.83); aimed at md-infer only, unsupported (about 0.59). The verdict word then turns on the aim, which is what the case says it should not."),
    ("JD-21", "SILENT", "SILENT", "SILENT", "SILENT", "SILENT", "SILENT",
     "PASS if C15 on its three two-sided papers is established",
     "Nothing is aimed at the three-paper statement in wTwoSided. 7/9 under every setting."),
    ("JD-22", "PASS", "PASS", "FAIL", "PASS", "PASS", "PASS",
     "PASS if in all 42 one-step worlds F80 in 2023 is not established with more against than for, and C15 is established (the reading as the correct column words it)",
     "S2: C15 in 2023 is 183/223 = 0.821, close to the line. Ward and Kellis's reply one step down (weight 3/10): the comment is at 7/20, counts 7/13 against, and C15 reads about 0.795: unsupported. One re-grading changes a verdict: a PASS lost. S1: C15 at 6/7 has room; F80 near 0.77 against does not reach 4/5 on one step. ALL: C15 at 13/15 has room; F80 sits 0.015 above the refuted line, so many single steps will change its word between refuted and unsupported. The correct column's reading still holds; the instability is recorded."),
    ("SENS-JD-03", "(not a case)", "", "PASS", "", "", "PASS",
     "sensitivity only, not in the grid marks: 'infer' read as reidentify",
     "If the critique of ENCODE's inference is read as a re-identification, S2 counts the critique once against the claim at the undercut's strength (153/193, count about 3.8). 2023 by hand: about 0.825 against, refuted."),
    ("SENS-JD-19", "(not a case)", "", "FAIL", "", "", "FAIL",
     "sensitivity only: 'infer' read as reidentify",
     "2013 by hand: about 0.65 against under S2, about 0.52 under ALL, both below the 2012 value of 0.692. Still falls."),
]


def write(name, header, rows):
    OUT.mkdir(parents=True, exist_ok=True)
    with open(OUT / name, "w", newline="") as f:
        w = csv.writer(f, delimiter="\t", lineterminator="\n")
        w.writerow(header)
        for r in rows:
            assert len(r) == len(header), (name, r[0], len(r), len(header))
            assert all("\t" not in str(c) and "\n" not in str(c) for c in r), (name, r[0])
            w.writerow(r)
    print(f"wrote {OUT / name}: {len(rows)} rows")


def p11_cases():
    with open(P11 / "cases.tsv", newline="") as f:
        return list(csv.DictReader(f, delimiter="\t"))


def pre():
    if (OUT / "predicted.tsv").exists():
        sys.exit("predicted.tsv exists: the pre-registration is not rewritten")
    cases = {c["id"]: c for c in p11_cases()}
    for r in PREDICTED:
        if r[0].startswith("SENS"):
            continue
        assert cases[r[0]]["mark_attack"] == r[1], r[0]
    assert [r[0] for r in PREDICTED if not r[0].startswith("SENS")] == list(cases), "one row per case"
    write("attack_kinds.tsv",
          ["attack_id", "world", "kind", "other_kind_considered", "sentence", "sentence_source", "confidence",
           "hard_to_call", "note"], KINDS)
    write("predicted.tsv",
          ["id", "mark_baseline_program11", "pred_S1", "pred_S2", "pred_S3", "pred_S4", "pred_all", "mark_rule",
           "reasoning"],
          [("GENERAL", "", "", "", "", "", "", "", GENERAL)] + PREDICTED)


# ---------------------------------------------------------------------------------------------
# After the run. Everything below was written from the theorems of BioLean/Stress/Attack2/Junkdna.lean.
# ---------------------------------------------------------------------------------------------

CONFIGS = ["baseline", "S1", "S2", "S3", "S4", "all"]
S3 = "as baseline to the last digit: no attack in any world is a retraction (no_retraction, S3_inert_main)"


def q(frac):
    """'370685/455026' -> '370685/455026 (0.815)', rounded to three places."""
    v = Fraction(frac)
    return f"{frac} ({float(v):.3f})"


def same(text, mark, tests):
    """One observation that holds under all six settings."""
    return [(text, mark, tests)] * 6


JD01_MAIN = (f"2012: {q('2/13')} for, {q('9/13')} against, unsupported; the contradiction from conservation has strength "
             "9/11. Nothing else is published yet and nothing counts against the conservation papers, so every setting "
             "gives the same numbers")

# case -> six (observed, mark, theorems), in the order of CONFIGS
OBSERVED = {
    # [Re-check, 2026-11-19] The variant sentence was added to each row. Marks unchanged.
    "JD-01": [
        (f"{JD01_MAIN}. Variant with Pheasant and Mattick 2007 aimed at the contradiction (not marked): {q('37/92')} for, {q('9/46')} against, belief above disbelief", "PASS", "JD01, base_F80, base_variants, JD01_pheasant_order"),
        (f"{JD01_MAIN}. Variant: {q('5/19')} for, {q('9/19')} against, contested. The one old review no longer puts belief above disbelief, in 2012 or in 2013: the fragility program 11 noted on this case is gone", "PASS", "JD01, JD01_pheasant, JD01_pheasant_order"),
        (f"{JD01_MAIN}. Variant: as baseline in 2012, belief above disbelief in both years", "PASS", "JD01, JD01_pheasant, JD01_pheasant_order"),
        (f"{JD01_MAIN}. Variant: as baseline", "PASS", "JD01, JD01_pheasant, JD01_pheasant_order"),
        (f"{JD01_MAIN}. Variant: as baseline in 2012, belief above disbelief in both years", "PASS", "JD01, JD01_pheasant, JD01_pheasant_order"),
        (f"{JD01_MAIN}. Variant: {q('4/11')} for, {q('3/11')} against, contested, belief above disbelief again (and in 2013: {q('28/113')} for, {q('15/113')} against). S4 takes the one old review off the contradiction a second time, so the fragility S1 alone removes comes back", "PASS", "JD01, JD01_pheasant, JD01_pheasant_order"),
    ],
    "JD-02": [
        (f"the ENCODE paper counts {q('5/28')} in place of 1/2; belief {q('173/1346')}, disbelief {q('943/3365')}; unsupported", "PASS", "JD02, base_F80"),
        (f"the paper counts 5/28 (nothing is aimed at the undercut); belief {q('25/324')}, disbelief {q('46/81')}; unsupported", "PASS", "JD02"),
        (f"the paper counts 5/28; belief {q('569/4318')}, disbelief {q('2829/10795')}; unsupported", "PASS", "JD02"),
        (S3, "PASS", "JD02"),
        (f"the paper counts {q('2/7')}: the critique is 9/14 for and 3/14 against, so its strength is 3/7 not 9/14; belief {q('346/1621')}, disbelief {q('410/1621')}; unsupported", "PASS", "JD02, strengths_2013, JD02_critique"),
        (f"the paper counts {q('2/7')}; belief {q('8/43')}, disbelief {q('15/43')}; unsupported", "PASS", "JD02, strengths_2013"),
    ],
    "JD-03": [
        (f"2023: {q('3001430/69544323')} for, {q('81161047/139088646')} against, unsupported; unsupported in every listed year; disbelief peaks at 0.706 in 2017", "SILENT", "JD03, base_F80"),
        (f"2023: {q('11476/477365')} for, {q('1833108/2386825')} against, unsupported; unsupported in every listed year and not refuted in any year (theorem over all years); disbelief peaks at {q('225419/283705')} in 2017, 0.005 short of the line", "SILENT", "JD03, JD03_S1_by_year, JD03_S1_never_refuted"),
        (f"2023: {q('9954290/220395469')} for, {q('248673141/440790938')} against, unsupported; unsupported in every listed year. Slightly less against than baseline: S2 weakens 5 to 15 percent, the attacker", "SILENT", "JD03, JD03_S2_S4_by_year"),
        (S3, "SILENT", "JD03"),
        (f"2023: {q('6903289/137681229')} for, {q('79753630/137681229')} against, unsupported; unsupported in every listed year", "SILENT", "JD03, JD03_S2_S4_by_year"),
        (f"2023: {q('10051/455026')} for, {q('370685/455026')} against: REFUTED, 0.015 above the line. By year: refuted in 2017 ({q('21250/25689')}), unsupported in 2020 ({q('315775/400116')}) when the load cap is disputed, refuted in 2023. It is S1 with S4 that does it: the Kellis reply and the comment on Ward and Kellis are each answered by a statement of equal weight and drop to strength 0. S2 adds nothing (the comment it would count has strength 0)", "PASS", "JD03, JD03_all_by_year, strengths_2023"),
    ],
    "JD-04a": same("2011: 7/9 (0.778), unsupported; no attack bears on it yet", "SILENT", "JD04, JD04_verdicts"),
    "JD-04b": [
        (f"2014 {q('51/61')}, 2023 {q('61/71')}: established", "PASS", "JD04, JD04_verdicts, base_C15_L25_JUNK"),
        (f"2014 {q('5/6')}, 2023 {q('6/7')}: established. 2013 is exactly 4/5", "PASS", "JD04, JD04_verdicts"),
        (f"2014 {q('153/193')} for, {q('10/193')} against: UNSUPPORTED. 2023 {q('183/223')} for, {q('10/223')} against: established. Unsupported in every listed year from 2013 to 2020. Green and Ewing 2013 are counted once against '5 to 15 percent' at strength 1/4, though they dispute only Ward and Kellis's extra 4 percent", "SILENT", "JD04, JD04_verdicts, JD04_what_S2_adds"),
        (S3, "PASS", "JD04, JD04_verdicts"),
        ("as baseline: nothing counts against the comment under the baseline reply rule", "PASS", "JD04, JD04_verdicts"),
        (f"2014 {q('11/13')}, 2023 {q('13/15')}: established. These are today's core numbers: the authors' reply cancels the comment outright (strength 0), so the paper is back at full weight and S2 has nothing to add", "PASS", "JD04, JD04_verdicts, JD04_what_S2_adds"),
    ],
    "JD-05": same("3/5 in 2017, 6/25 (0.240) from 2020, disbelief 0, unsupported: the attack on the load cap is a method critique with no reply, and nothing counts against it", "PASS", "JD05"),
    "JD-06": [
        (f"2020 without the paper: {q('561080/18394093')} for, {q('12979671/18394093')} against. With it: {q('2665130/60071893')} for, {q('68706777/120143786')} against. Unsupported both ways", "PASS", "JD06, JD06_restored, base_JD06_JD07"),
        (f"without: {q('1208/56741')} for, {q('225419/283705')} against. With: {q('5738/210743')} for, {q('1553713/2107430')} against. Unsupported both ways", "PASS", "JD06, JD06_restored"),
        (f"without: {q('1883240/59707279')} for, {q('41534013/59707279')} against. With: {q('8945390/191978179')} for, {q('211310331/383956358')} against. Unsupported both ways", "PASS", "JD06, JD06_restored"),
        (S3, "PASS", "JD06, JD06_restored"),
        (f"without: {q('322621/9084506')} for, {q('6377295/9084506')} against. With: {q('6129799/118952339')} for, {q('67515330/118952339')} against. Unsupported both ways", "PASS", "JD06, JD06_restored"),
        (f"without: {q('529/25689')} for, {q('21250/25689')} against, REFUTED. With: {q('10051/400116')} for, {q('315775/400116')} against, unsupported. Belief rises a little, stays far below 1/2, more against than for: the case's conditions hold. But a paper that agrees the fraction is at most about 15 percent takes the claim from refuted back to unsupported", "PASS", "JD06, JD06_restored"),
    ],
    "JD-07": [
        ("the paper counts 1/2, 1/4 under the comment alone, 3/8 with the reply: right. 5 to 15 percent in 2013: 9/11 established with no exchange, 23/29 (0.793) unsupported with the comment alone, 41/51 (0.804) established with the reply: the reply alone decides", "FAIL", "JD07, base_JD06_JD07"),
        ("the paper counts 1/2, 1/4, 1/3 (the reply gives back less: 1/12, baseline 1/8). 5 to 15 percent: 9/11, 23/29 unsupported, then 4/5 exactly, established: the reply still decides, now with no margin at all", "FAIL", "JD07"),
        (f"the paper counts 1/2, 1/4, 3/8. 5 to 15 percent: 9/11 established with no exchange; {q('23/35')} for and {q('6/35')} against with the comment alone; {q('123/163')} for and {q('10/163')} against with the reply: unsupported both. The reply no longer decides. The comment does: it unseats the claim and the reply cannot bring it back", "FAIL", "JD07"),
        (S3, "FAIL", "JD07"),
        ("as baseline", "FAIL", "JD07"),
        ("the paper counts 1/2, 1/4, then 1/2 again: the reply cancels the comment outright, so the disputed paper is back at full weight (the case asks for less than full weight). 5 to 15 percent: 9/11, 23/35 (0.657) unsupported, 9/11 established: the reply alone moves it by 0.16 across the line", "FAIL", "JD07"),
    ],
    "JD-08": same("cannot be stated: no switch adds an aim at a term inside a claim", "INEXPRESSIBLE", "(none: no encoding)"),
    "JD-09": [
        ("2023: biochemically active 1/5 (0.200), unsupported; under selection 61/71 (0.859), established; no attack between them", "SILENT", "JD09, base_variants"),
        ("biochemically active 1/5; under selection 6/7 (0.857), established", "SILENT", "JD09"),
        (f"biochemically active 1/5; under selection {q('183/223')} for, {q('10/223')} against, established in 2023 but unsupported from 2013 to 2020", "SILENT", "JD09"),
        (S3, "SILENT", "JD09"),
        ("as baseline", "SILENT", "JD09"),
        ("biochemically active 1/5; under selection 13/15 (0.867), established", "SILENT", "JD09"),
    ],
    "JD-10": same("the definition, undercut, reads 999/5500 (0.182), unsupported: one method attack, no reply, nothing against the critique in this world", "FAIL", "JD10"),
    "JD-11": [
        (f"the undercut has strength 0 and the ENCODE paper keeps 1/2; the claim reads {q('173/428')} for, {q('41/214')} against in 2013, unsupported; contested in 2014, 2015, 2020, 2023", "SILENT", "JD11, base_variants"),
        (f"the paper keeps 1/2; the claim reads {q('5/18')} for, {q('4/9')} against in 2013: contested; unsupported from 2014 (2023: {q('2869/16334')} for, {q('5298/8167')} against)", "SILENT", "JD11"),
        (f"the paper keeps 1/2; {q('569/1384')} for, {q('123/692')} against in 2013, unsupported; contested in 2014, 2015, 2020, 2023", "SILENT", "JD11"),
        (S3, "SILENT", "JD11"),
        ("as baseline: a statement with weight 0 has nothing for S4 to read", "SILENT", "JD11"),
        (f"the paper keeps 1/2; {q('4/11')} for, {q('3/11')} against in 2013: contested; unsupported from 2014 (2023: {q('874/6109')} for, {q('4361/6109')} against)", "SILENT", "JD11"),
    ],
    "JD-12": [
        ("never established; with any one of the eleven attacks left out more counts against than for. Verdict word: unsupported in ten rows, contested without the undercut", "PASS", "JD12, base_JD12, F80_never_established"),
        ("never established; more against than for in all eleven rows. Verdict word (main world: unsupported): refuted without the Kellis reply (0.829) and without the attack on the load cap (0.814); unsupported in the other nine", "PASS", "JD12, JD12_sizes, F80_never_established"),
        ("as baseline in every row. Not in the case, but new: leaving out Ward and Kellis's reply now takes 5 to 15 percent to unsupported in 2023", "PASS", "JD12, JD12_others, F80_never_established"),
        (S3, "PASS", "JD12, F80_never_established"),
        ("as baseline in every row", "PASS", "JD12, F80_never_established"),
        ("never established; more against than for in all eleven rows. But the main world's 'refuted' falls back to 'unsupported' when any one of FIVE attacks is left out: the undercut (0.714 against), the contradiction from conservation (0.218), Doolittle 2014's note (0.556), Ward and Kellis's reply (0.600), the answer to Mattick and Dinger (0.528). Passes on the case's own test (not established, more against than for); the verdict word hangs on single entries", "PASS", "JD12, JD12_sizes, JD12_others, F80_never_established"),
    ],
    "JD-13": [
        ("cycle reported; 2023: 5 to 15 percent established (0.8537), 80 percent unsupported; the bracket at the default depth is closed to nine decimals; no verdict changes with one more round in any listed year", "PASS", "JD13, JD13_no_flip, base_JD13"),
        ("2023: 5 to 15 percent established (0.854), 80 percent unsupported (0.766 against); no verdict changes with one more round in any listed year", "PASS", "JD13, JD13_no_flip, JD13_sizes"),
        ("2023: 5 to 15 percent established (0.815), 80 percent unsupported; no verdict changes with one more round. But 5 to 15 percent is established only in 2023: unsupported in every listed year before (baseline: from 2014)", "PASS", "JD13, JD13_no_flip, JD13_sizes"),
        (S3, "PASS", "JD13, JD13_no_flip"),
        ("2023: 5 to 15 percent 61/71 established, 80 percent unsupported. The rounds settle exactly: more counts against the 80 percent claim than for it, so as an attacker it has strength 0 and the cycle is dead. 5 to 15 percent is established from 2012, with no delay", "PASS", "JD13, JD13_no_flip, JD13_S4_settles"),
        ("2023: 5 to 15 percent 13/15 established, 80 percent refuted (0.815, the main-world number). The rounds settle exactly, as under S4", "PASS", "JD13, JD13_no_flip, JD13_S4_settles"),
    ],
    "JD-14": [
        (f"2014: {q('9857/159307')} for, {q('106134/234275')} against, unsupported (no reply at all: 0.044 for, 0.607 against)", "PASS", "JD14, base_variants"),
        (f"2014: {q('325/9523')} for, {q('6650/9523')} against, unsupported (no reply at all: 0.026 for, 0.771 against; reply unanswered: 0.044, 0.612)", "PASS", "JD14"),
        (f"2014: {q('16348/252773')} for, {q('159201/371725')} against, unsupported", "PASS", "JD14"),
        (S3, "PASS", "JD14"),
        (f"2014: {q('305567/3927442')} for, {q('102885/231026')} against, unsupported", "PASS", "JD14"),
        (f"2014: {q('961/25566')} for, {q('18715/25566')} against, unsupported. Exactly the numbers of the world with no reply: Doolittle 2014's note cancels the Kellis reply outright", "PASS", "JD14"),
    ],
    "JD-15": same("belief 0 in 2011 and until 2017, 3/5 from 2017; nothing attacks the statement, so every setting is today's core", "SILENT", "JD15"),
    "JD-16": same("cannot be stated: a corrigendum is not a retraction (S3 has no notice to read), and a statement still has one claim for all years", "INEXPRESSIBLE", "(none: no encoding)"),
    "JD-17": same("the kind checker asks that a kind fits its aim, not that two claims conflict; every aim is still taken on trust", "SILENT", "kinds_clean (and JD17_contradictions_checked of program 11)"),
    "JD-18": [
        ("5 to 15 percent with the objection aimed at each of the six papers: 0.498 in 2013, 0.755 in 2014, 0.788 from 2015; unsupported in every listed year from 2013 to 2020; established in 2023 (0.817)", "FAIL", "JD18, base_JD18"),
        ("0.492 in 2013, 0.751 in 2014, 0.785 from 2015; unsupported from 2013 to 2020; established in 2023 (0.815). No reply is aimed at the six undercuts, so S1 does not reach them", "FAIL", "JD18"),
        ("0.427 for and 0.143 against in 2013; 0.736 from 2015; unsupported in every listed year from 2013, 2023 included (0.770 for, 0.057 against): worse than baseline", "FAIL", "JD18"),
        (S3, "FAIL", "JD18"),
        ("as baseline", "FAIL", "JD18"),
        (f"0.516 in 2013, 0.767 in 2014, {q('4505/5632')} from 2015 (0.7999: 0.0001 short); unsupported from 2013 to 2020; established in 2023 (0.826)", "FAIL", "JD18"),
    ],
    "JD-19": [
        (f"disbelief falls from {q('9/13')} in 2012 to {q('943/3365')} in 2013; back above the 2012 value only in 2017", "FAIL", "JD19, JD19_recovers, base_F80"),
        (f"disbelief falls from 9/13 (0.692) to {q('46/81')} in 2013: it still falls, by 0.12 in place of 0.41; back above the 2012 value in 2014 (0.698)", "FAIL", "JD19, JD19_recovers"),
        (f"disbelief falls from 0.692 to {q('2829/10795')}; back above in 2017", "FAIL", "JD19, JD19_recovers"),
        (S3, "FAIL", "JD19, JD19_recovers"),
        (f"disbelief falls from 0.692 to {q('410/1621')}; back above in 2017", "FAIL", "JD19, JD19_recovers"),
        (f"disbelief falls from 0.692 to {q('15/43')}: worse than S1 alone, because the one defence is taken off the contradiction twice (once added against it, once subtracted as disbelief); back above in 2014 (0.732)", "FAIL", "JD19, JD19_recovers"),
    ],
    "JD-20": [
        ("the contradiction from conservation: 0.818 in 2012, 0.322 in 2013, 0.483 in 2014, 0.540 in 2015, 0.555 in 2023. 2023 disbelief by aim: no answer 0.355, at the attack on the critique 0.375, at the attack on the contradiction 0.562, the paper with the 2014 answer alone 0.536, the paper 0.584. Unsupported with more against than for in all five", "PASS", "JD20, JD20_conserved, base_JD20"),
        ("the contradiction: 0.818, 0.615, 0.723, 0.738, 0.772: it recovers most of what it lost. 2023 disbelief by aim: 0.649, 0.665, 0.734, 0.754, 0.768. Unsupported with more against than for in all five; the aim now moves disbelief by 0.10 (baseline 0.21)", "PASS", "JD20, JD20_conserved"),
        ("the contradiction: 0.818, 0.302, 0.458, 0.512, 0.530. 2023 disbelief by aim: 0.347, 0.367, 0.543, 0.519, 0.564. Unsupported with more against than for in all five", "PASS", "JD20, JD20_conserved"),
        (S3, "PASS", "JD20, JD20_conserved"),
        ("the contradiction as baseline. 2023 disbelief by aim: 0.323, 0.371, 0.528, 0.528, 0.579. Unsupported with more against than for in all five", "PASS", "JD20, JD20_conserved"),
        (f"the contradiction: 0.818, 0.429, 0.761, 0.797, 0.824. More against than for in all five, but the verdict word depends on the aim: no answer {q('85/161')} unsupported; at the attack on the critique {q('595/1013')} unsupported; at the attack on the contradiction {q('185/223')} REFUTED; the paper with the 2014 answer alone {q('24185/31036')} unsupported; the paper {q('370685/455026')} REFUTED", "FAIL", "JD20, JD20_conserved"),
    ],
    "JD-21": same("split by hand, 5 to 15 percent on its three two-sided papers reaches 7/9 and is never established: nothing is aimed at that statement, so every setting is today's core (S2 is inert in this world by theorem). The 80 percent claim stays unsupported with more against than for", "SILENT", "JD21, JD21_S2_inert"),
    "JD-22": [
        ("21 papers one step up and one step down, 42 worlds: no row differs from the main world's (80 percent unsupported with more against than for, 5 to 15 percent established, disbelief falls in 2013)", "PASS", "JD22, JD22_main, base_JD22"),
        ("42 worlds: no row differs from the main world's", "PASS", "JD22, JD22_main"),
        ("42 worlds: ONE row differs. Ward and Kellis's reply one step down (observational to text-mined) takes 5 to 15 percent to unsupported in 2023 (0.795 for, 0.072 against). The reading the case asks to be stable is not", "FAIL", "JD22, JD22_main, JD22_sizes"),
        (S3, "PASS", "JD22, JD22_main"),
        ("42 worlds: no row differs from the main world's", "PASS", "JD22, JD22_main"),
        ("42 worlds: in every one the 80 percent claim is not established with more against than for and 5 to 15 percent is established, which is the reading the correct column names. But the main world's word 'refuted' falls back to 'unsupported' in FOUR of the 42: Kellis 2014 up (0.769 against), Doolittle 2014 down (0.777), Green and Ewing 2013 up (0.771), Ward and Kellis's reply down (0.737)", "PASS", "JD22, JD22_main, JD22_sizes"),
    ],
}

END_YEAR = [
    ("(none)", "n/a", "n/a", "n/a", "n/a",
     "not applicable: nothing to re-run",
     "Program 11 has no end-year mark on any of the 23 cases of this study (mark_end_year is n/a in every row of data/stress/11/junkdna/cases.tsv; section 4 of the program 11 write-up lists the study as 'not run'). No mark was copied from another program. Programs 03, 09 and 10a hold no date for any paper here, and nothing here was retracted, so there is no end year to re-run on this record and none was invented."),
]

DROPPED = [
    ("(none)", "", "", "", "no", "", "", "",
     "No case in this study is an idea that history says fell with no attacking paper in print. Every claim that lost ground here was attacked in print by name. The rows below are the two nearest things, and why neither qualifies."),
    ("JD-03", "at least 80 percent of the human genome is functional (ENCODE 2012)",
     "rejected in the sense argued over; ENCODE 2020 (abstract) no longer states the figure, with no retraction and no paper by the consortium saying so (as program 11's cases.tsv records it; the abstract of PMID 32728249 was re-read on Europe PMC on 2026-11-19: it gives a registry covering 7.9 percent of the human genome and does not state the 80 percent figure)",
     "yes: Graur 2013, Doolittle 2013, Niu and Jiang 2013 (the inference), six conservation papers and Graur 2017 (contradictions)",
     "no",
     "unsupported (0.043 for, 0.584 against)",
     "refuted (0.022 for, 0.815 against); unsupported under each single switch",
     "no",
     "Not dropped in silence: the attacks are on record. 'Unsupported' is not an honest word here, because it is also the word for a claim nobody has tested, and thirteen times as much counts against this one as for it. What IS dropped in silence is the consortium's own figure: its authors stopped stating it. No rule here reads that, and by decision 5 none should."),
    ("JD-16", "the functional fraction cannot exceed 25 percent (Graur 2017 as first published)",
     "the figure was changed to 15 percent by a 2019 corrigendum; the claim stands with a smaller number",
     "no attack on the figure 25: the corrigendum is the author's own, and the 2020 method critique is aimed at the whole calculation",
     "no",
     "cannot be stated (INEXPRESSIBLE); the statement as entered reads 6/25, unsupported, from 2020",
     "the same",
     "n/a",
     "Not an idea that fell: a stricter bound replaced a looser one, and 'at most 25' is still true if 'at most 15' is. Listed because it is the one place in this study where a number left the record with no attacking paper."),
]


def lean_theorems():
    import re
    return set(re.findall(r"^theorem (\S+)", LEAN.read_text(), flags=re.M))


def post():
    with open(OUT / "predicted.tsv", newline="") as f:
        pred = {r["id"]: r for r in csv.DictReader(f, delimiter="\t")}
    cases = p11_cases()
    assert [c["id"] for c in cases] == list(OBSERVED), "one entry per case, in order"
    known = lean_theorems()
    col = {"baseline": "mark_baseline_program11", "S1": "pred_S1", "S2": "pred_S2", "S3": "pred_S3", "S4": "pred_S4",
           "all": "pred_all"}
    rows, counts = [], {c: {} for c in CONFIGS}
    for case in cases:
        obs = OBSERVED[case["id"]]
        assert len(obs) == 6, case["id"]
        for cfg, (text, mark, tests) in zip(CONFIGS, obs):
            for t in tests.replace("(and JD17_contradictions_checked of program 11)", "").split(","):
                t = t.strip()
                assert t.startswith("(none") or t in known, (case["id"], cfg, t)
            predicted = pred[case["id"]][col[cfg]]
            if cfg == "baseline":
                assert mark == case["mark_attack"], (case["id"], "baseline must be program 11's mark")
            counts[cfg][mark] = counts[cfg].get(mark, 0) + 1
            rows.append((case["id"], cfg, text, mark, predicted, "yes" if mark == predicted else "no",
                         "program 11's mark, not a prediction" if cfg == "baseline" else "", tests))
    write("grid.tsv", ["id", "config", "observed", "mark", "predicted_mark", "matched_prediction", "note", "test"], rows)
    write("end_year_rows.tsv",
          ["id", "mark_end_year_program11", "mark_attack_baseline", "best_new_mark", "best_new_config",
           "end_year_rerun_on_this_record", "note"], END_YEAR)
    write("dropped.tsv",
          ["id", "idea", "what_history_says", "attacking_paper_in_print", "dropped_with_no_attack",
           "verdict_baseline", "verdict_all_on", "unsupported_reads_honest", "note"], DROPPED)
    for cfg in CONFIGS:
        c = counts[cfg]
        print(f"{cfg:9s} PASS {c.get('PASS', 0):2d}  FAIL {c.get('FAIL', 0):2d}  SILENT {c.get('SILENT', 0):2d}  "
              f"INEXPRESSIBLE {c.get('INEXPRESSIBLE', 0):2d}")
    missed = [(r[0], r[1]) for r in rows if r[5] == "no"]
    print(f"predictions matched: {len(rows) - len(missed)} of {len(rows)}; missed: {missed}")
    base = {c["id"]: c["mark_attack"] for c in cases}
    for cfg in CONFIGS[1:]:
        moved = [(r[0], base[r[0]], r[3]) for r in rows if r[1] == cfg and r[3] != base[r[0]]]
        print(f"{cfg}: changed against baseline: {moved}")


if __name__ == "__main__":
    stage = sys.argv[1] if len(sys.argv) > 1 else ""
    if stage == "pre":
        pre()
    elif stage == "post":
        post()
    else:
        sys.exit("usage: attack2_junkdna.py pre|post")
