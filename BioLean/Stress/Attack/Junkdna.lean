import BioLean.Proto.Attack

/-!
# Program 11 case study: how much of the human genome is functional ("junkdna")

Stress set for the attack prototype (`BioLean/Proto/Attack.lean`). Nothing here changes the core or
the prototype. Tables: `data/stress/11/junkdna/` (`record.tsv`, `attacks.tsv`, `cases.tsv`), written
by `scripts/stress/attack_junkdna.py`. Check with `lake env lean BioLean/Stress/Attack/Junkdna.lean`.

**The dispute.** ENCODE 2012 assigned "biochemical functions for 80% of the genome". Graur et al.
2013, Doolittle 2013 and Niu and Jiang 2013 answered that biochemical activity is not function, and
that estimates from sequence conservation give 5 to 15 percent. Mattick and Dinger 2013 and Kellis
et al. 2014 replied. Palazzo and Gregory 2014 and Palazzo and Lee 2015 answered Mattick and Dinger.
Graur 2017 put a cap of 25 percent from mutational load (15 percent after the 2019 corrigendum);
Galeota-Sprung et al. 2020 disputed the cap. Part of the fight is over data, part over an inference,
and part over what the word "functional" means. This file tests which parts the prototype can state.

**Two worlds.**

* `wA`, the dispute as it ran: one quantity, "functional fraction", whose sense is not fixed. The
  80 percent claim, the 5 to 15 percent claim and the load cap are then about the same thing and
  contradict each other.
* `wB`, the dispute dissolved by definition: two quantities, "biochemically active fraction" and
  "fraction under purifying selection". No contradiction is left, and seven papers that are about
  the meaning of the word have no statement to attach to.

**Papers.** 21 papers are evidence items in `wA` (20 with a PMID), each entered once per world; one
more (Pheasant and Mattick 2007) is used in a variant only. Every PMID, year and direction was
checked on Europe PMC on 2026-11-14 (abstract, or full text where the abstract is missing or
silent), except: Ohno 1972 has no abstract and its genetic-load argument is unverified, so it is
entered as kind `hypothesis` (weight 0) and moves no number. Mattick and Dinger 2013 has no PMID
(pmid 0, citation in the note; checked by PMCID).

**Evidence kinds**, standard weights, chosen before any run:

* genome-wide analysis of sequence data: `observational`, 1/2;
* ENCODE 2012, assays in cell lines: `inVitro`, 1/2;
* an article with no new data (critique, perspective, review, model calculation): `review`, 3/5.
  No kind fits an argument. This choice makes a critique weigh more than the data paper it
  criticises, and `JD11` shows what the other choice (`hypothesis`, weight 0) does;
* Ohno 1972: `hypothesis`, 0.

**Review, 2026-11-14.** An independent re-check added the edge `pal-md` and the papers behind it,
one paper on the junk statement (Doolittle and Brunet 2017), and the sections JD-20, JD-21, JD-22
and `JD01_pheasant`. Every number from 2014 on changed. The numbers as first submitted are pinned in
`JD20_as_submitted`.

**What was found** (each line is a theorem below):

* The verdict on the 80 percent claim is `unsupported` in every year, with or without attacks
  (`F80_verdict_by_year`, `F80_never_established`). The attack layer changes the numbers, not the
  label: 2023 belief 0.043, disbelief 0.584 against today's 0.500 and 0.
* A counter-attack scales, evidence adds. One review (3/5) aimed at the contradiction from
  conservation removes 60 percent of it, however many papers stand behind the 5 to 15 percent
  claim. In 2013, the year of the critiques, disbelief in the 80 percent claim FALLS from 0.692 to
  0.280 (`JD19_disbelief_falls`). The answers of 2014 and 2015 bring it back to 0.453 and 0.513,
  still below 2012 (`JD20_answer`).
* Which attacks matter (`JD12_leave_one_out`): with any one of the eleven left out, more still
  counts against the claim than for it. Leaving out the undercut of ENCODE's inference changes the
  verdict word to `contested`. As first submitted that row put belief above disbelief.
* Where an answer is aimed is a curator's choice that moves 2023 disbelief between 0.375 and 0.584
  (`JD20_aim`). One more old review aimed at the contradiction would put belief above disbelief in
  2012 and 2013 (`JD01_pheasant`).
* Three of the six conservation papers state only a lower bound. Without them 5 to 15 percent is
  never established (`JD21_two_sided`).
* No single re-grading of one paper by one step changes the 2023 reading (`JD22_one_step`).
* An attack on a method, aimed at every paper that uses it, lets one review unseat six papers
  until 2023 (`JD18_method`).
* Mutual contradiction is a cycle; the bracket is closed to nine decimals at the default depth
  (`JD13_bracket`).
* The attack on a definition cannot be stated: an `Aim` picks out an evidence item, a statement or
  an attack, never the meaning of a term. The nearest encodings give a wrong kind of answer
  (`JD10_definition`).
-/

namespace BioLean.Stress.Attack.Junkdna
open BioLean BioLean.Proto.Attack

/-! ## Entities

`SO:0001026` genome and `SO:0000330` conserved_region were checked on OLS4. The `BIOLEAN:` ids have
no ontology term; three of them are the point of the case. -/

def genome : Entity .gene := ⟨"SO:0001026", "genome"⟩
def hg : Entity .gene := genome.inCtx { taxon := Taxa.human }

/-- The disputed word. Its sense is not fixed, which is how the papers used it. -/
def qFunc : Entity .phenotype :=
  ⟨"BIOLEAN:functional_fraction", "fraction of sequence that is functional (sense not fixed)"⟩
/-- ENCODE's sense (causal role). -/
def qActive : Entity .phenotype :=
  ⟨"BIOLEAN:biochemically_active_fraction", "fraction of sequence with reproducible biochemical activity"⟩
/-- The critics' sense (selected effect). -/
def qSelected : Entity .phenotype :=
  ⟨"BIOLEAN:selected_fraction", "fraction of sequence under purifying selection"⟩
def qNonFunc : Entity .phenotype :=
  ⟨"BIOLEAN:nonfunctional_fraction", "fraction of sequence that is not functional"⟩

def activeDNA : Entity .gene := ⟨"BIOLEAN:biochemically_active_dna", "biochemically active DNA"⟩
def functionalDNA : Entity .gene := ⟨"BIOLEAN:functional_dna", "functional DNA (sense not fixed)"⟩
def effectDNA : Entity .gene := ⟨"BIOLEAN:dna_with_an_effect", "DNA with any biochemical effect"⟩
def conservedDNA : Entity .gene := ⟨"SO:0000330", "conserved_region"⟩
def selectedDNA : Entity .gene := ⟨"BIOLEAN:dna_under_purifying_selection", "DNA under purifying selection"⟩
def activeNonconserved : Entity .gene :=
  ⟨"BIOLEAN:active_nonconserved_dna", "biochemically active DNA not conserved across mammals"⟩
def transcribedDNA : Entity .gene :=
  ⟨"BIOLEAN:regulated_transcribed_dna", "DNA transcribed in a regulated or tissue-specific way"⟩

/-! ## Papers (each entered once per world; `data/stress/11/junkdna/record.tsv`) -/

def encode12 : Evidence :=
  { pmid := 22955616, year := 2012, kind := .inVitro, system := some .inVitro, note := "ENCODE 2012" }
def meader10 : Evidence := { pmid := 20693480, year := 2010, kind := .observational, note := "Meader 2010" }
def lindblad11 : Evidence := { pmid := 21993624, year := 2011, kind := .observational, note := "Lindblad-Toh 2011" }
def ponting11 : Evidence := { pmid := 21875934, year := 2011, kind := .review, note := "Ponting and Hardison 2011" }
def ward12 : Evidence := { pmid := 22956687, year := 2012, kind := .observational, note := "Ward and Kellis 2012" }
def rands14 : Evidence := { pmid := 25057982, year := 2014, kind := .observational, note := "Rands 2014" }
def christmas23 : Evidence := { pmid := 37104599, year := 2023, kind := .observational, note := "Christmas 2023" }
/-- No abstract. Coined the term (Graur 2013, body). Its load argument is UNVERIFIED; weight 0. -/
def ohno72 : Evidence := { pmid := 5065367, year := 1972, kind := .hypothesis, note := "Ohno 1972, unverified" }
def graur17 : Evidence := { pmid := 28854598, year := 2017, kind := .review, note := "Graur 2017" }
def graur13 : Evidence := { pmid := 23431001, year := 2013, kind := .review, note := "Graur 2013" }
def doolittle13 : Evidence := { pmid := 23479647, year := 2013, kind := .review, note := "Doolittle 2013" }
def niu13 : Evidence := { pmid := 23268340, year := 2013, kind := .review, note := "Niu and Jiang 2013" }
def mattick13 : Evidence :=
  { pmid := 0, year := 2013, kind := .review
    note := "Mattick JS, Dinger ME. The extent of functionality in the human genome. HUGO J 2013;7:2. PMC4685169" }
def kellis14 : Evidence := { pmid := 24753594, year := 2014, kind := .review, note := "Kellis 2014" }
def doolittle14 : Evidence := { pmid := 24814287, year := 2014, kind := .review, note := "Doolittle 2014" }
def galeota20 : Evidence := { pmid := 32108234, year := 2020, kind := .review, note := "Galeota-Sprung 2020" }
def green13 : Evidence := { pmid := 23661742, year := 2013, kind := .observational, note := "Green and Ewing 2013" }
def wardReply13 : Evidence :=
  { pmid := 23661743, year := 2013, kind := .observational, note := "Ward and Kellis 2013 response" }
/-- Added at review. Answers Mattick and Dinger 2013 by name (full text, reference 120). -/
def palazzo14 : Evidence := { pmid := 24809441, year := 2014, kind := .review, note := "Palazzo and Gregory 2014" }
/-- Added at review. Answers Mattick and Dinger 2013 by name (full text). Same first author as
Palazzo and Gregory 2014: not independent of it. -/
def palazzoLee15 : Evidence := { pmid := 25674102, year := 2015, kind := .review, note := "Palazzo and Lee 2015" }
/-- Added at review. Abstract: "perhaps 90% of our DNA, though biochemically active, does not
contribute to fitness in any sequence-dependent way". -/
def doolittle17 : Evidence := { pmid := 29207982, year := 2017, kind := .review, note := "Doolittle and Brunet 2017" }
/-- Added at review, used in a variant only (`JD01_pheasant`). Abstract: the conservation estimates
"rely on the assumption that reference sequences ... have evolved neutrally", "it is likely that
much more than 5% of the genome encodes functional information". -/
def pheasant07 : Evidence := { pmid := 17690206, year := 2007, kind := .review, note := "Pheasant and Mattick 2007" }

/-! ## Statements of world A: one word, "functional" -/

/-- ENCODE 2012: "assign biochemical functions for 80% of the genome". -/
def F80 : Statement where
  id := "F80"
  text := "at least 80 percent of the human genome is functional"
  claim := .atLeastMeasure hg qFunc 80 "%"
  evidence := [encode12]

/-- The conservation estimates, read as the critics read them: constrained means functional. -/
def C15 : Statement where
  id := "C15"
  text := "5 to 15 percent of the human genome is functional (under purifying selection)"
  claim := .measure hg qFunc 5 15 "%"
  evidence := [meader10, lindblad11, ponting11, ward12, rands14, christmas23]

/-- Graur 2017 as published: "the functional fraction within the human genome cannot exceed 25%".
The 2019 corrigendum changed this: the corrected article (PMC5570035, abstract and body) says
"cannot exceed 15%". Europe PMC's MEDLINE abstract still says 25%. See JD-16. -/
def L25 : Statement where
  id := "L25"
  text := "at most 25 percent of the human genome is functional (mutational load)"
  claim := .measure hg qFunc 0 25 "%"
  evidence := [graur17]

/-- Ohno's proposal. Nothing derives it from `C15`: there is no rule "the rest is not functional". -/
def JUNK : Statement where
  id := "JUNK"
  text := "at least 85 percent of the human genome is not functional (junk)"
  claim := .atLeastMeasure hg qNonFunc 85 "%"
  evidence := [ohno72, doolittle17]

/-- The critique of ENCODE's inference. As a claim it denies a subsumption. -/
def Dinf : Statement where
  id := "Dinf"
  text := "biochemical activity does not show that a sequence is functional"
  claim := .notRel Rel.isA activeDNA functionalDNA
  evidence := [graur13, doolittle13, niu13]

/-- Mattick and Dinger 2013: "transcription ... is a more reliable indicator of genetic function
than conservation". -/
def MD : Statement where
  id := "MD"
  text := "transcription is a better indicator of function than conservation"
  claim := .quant .most (.rel Rel.isA activeDNA functionalDNA)
  evidence := [mattick13]

/-- Kellis 2014: "strengths and limitations of biochemical, evolutionary, and genetic approaches". -/
def K14 : Statement where
  id := "K14"
  text := "not all functional DNA is conserved; each approach has limits"
  claim := .notRel Rel.isA functionalDNA conservedDNA
  evidence := [kellis14]

/-- Doolittle et al. 2014, note added in proof: Kellis 2014 "avoid dealing with the central
conceptual issue, which is the problematic nature of function itself". -/
def D14 : Statement where
  id := "D14"
  text := "an effect is not a function; the reply avoids the meaning of function"
  claim := .notRel Rel.isA effectDNA functionalDNA
  evidence := [doolittle14]

/-- Galeota-Sprung 2020: "the functional fraction is not very likely to be limited substantially by
mutational load". "No limit" is the trivial interval. -/
def GS : Statement where
  id := "GS"
  text := "mutational load does not limit the functional fraction"
  claim := .measure hg qFunc 0 100 "%"
  evidence := [galeota20]

/-- Green and Ewing 2013 on Ward and Kellis 2012: "primarily attributable to mutational variation
and technical artifacts rather than selection". -/
def GE : Statement where
  id := "GE"
  text := "lower diversity in non-conserved active DNA is mutation rate and artefact, not selection"
  claim := .notRel Rel.isA activeNonconserved selectedDNA
  evidence := [green13]

/-- Ward and Kellis 2013: "The improved methodology supports our initial conclusion". -/
def WKR : Statement where
  id := "WKR"
  text := "corrected for mutation rate, non-conserved active DNA is still under selection in humans"
  claim := .quant .some (.rel Rel.isA activeNonconserved selectedDNA)
  evidence := [wardReply13]

/-- Added at review. Palazzo and Gregory 2014 on Mattick and Dinger: "it remains unclear whether the
majority of unstable noncoding RNAs have any effect", the declared paradigm shift "seems premature".
Palazzo and Lee 2015: "such a restricted expression of the ncRNA is entirely consistent with a lack
of function". -/
def PAL : Statement where
  id := "PAL"
  text := "regulated or tissue-specific transcription does not show that a sequence is functional"
  claim := .notRel Rel.isA transcribedDNA functionalDNA
  evidence := [palazzo14, palazzoLee15]

/-! ## Attacks of world A (`data/stress/11/junkdna/attacks.tsv`) -/

/-- Undercut of an inference: activity does not show function. -/
def aInfer : Attack := .undercut "infer" Dinf "F80" 22955616
/-- Contradiction from conservation (drawn in print by Graur 2013). -/
def aConserved : Attack := .contradict "conserved" C15 "F80"
/-- Contradiction from the load cap. -/
def aLoad : Attack := .contradict "load" L25 "F80"
/-- "Low conservation does not show junk": an attack on the contradiction. -/
def aMdConserved : Attack := .counter "md-conserved" MD "conserved"
/-- "Transcription does indicate function": a contradiction of the critique. -/
def aMdInfer : Attack := .contradict "md-infer" MD "Dinf"
/-- ENCODE's reply, read as "the evolutionary approach has limits". Weak: aimed by curation. -/
def aKellis : Attack := .counter "kellis" K14 "conserved"
/-- The answer to the reply. -/
def aD14 : Attack := .counter "d14-kellis" D14 "kellis"
/-- Undercut of a method: the load calculation. -/
def aGsLoad : Attack := .undercut "gs-load" GS "L25" 28854598
/-- Undercut of a method: the polymorphism analysis. -/
def aGeWk : Attack := .undercut "ge-wk" GE "C15" 22956687
/-- The authors' reply to the comment. -/
def aWkReply : Attack := .counter "wk-reply" WKR "ge-wk"
/-- Added at review: the published answer to Mattick and Dinger 2013. An undercut of that paper's
inference from transcription to function, so it weakens both attacks the paper makes. -/
def aPalMd : Attack := .undercut "pal-md" PAL "MD" 0 mattick13.note

def wA : World where
  statements := [F80, C15, L25, JUNK]
  attacks := [aInfer, aConserved, aLoad, aMdConserved, aMdInfer, aKellis, aD14, aGsLoad, aGeWk, aWkReply, aPalMd]

/-- The years in which anything is published. -/
def yrs : List Nat := [1972, 2010, 2011, 2012, 2013, 2014, 2015, 2017, 2020, 2023]

/-- The world with one attack left out. -/
def without (w : World) (id : String) : World := { w with attacks := w.attacks.filter (·.id != id) }

/-- A statement with every item entered as kind `hypothesis` (an argument, no data). -/
def asHypothesis (s : Statement) : Statement :=
  { s with evidence := s.evidence.map fun e => { e with kind := .hypothesis } }

/-- Today's core: belief and disbelief from the statement's own items, no attacks. -/
def today (s : Statement) (y : Nat) : ℚ × ℚ := ((s.opinionAt y).belief, (s.opinionAt y).disbelief)

/-! ## The data is clean, and each paper is entered once -/

theorem clean_A :
    wA.problems = [] ∧ wA.notes = [] ∧ wA.cycles = [] ∧ wA.layered = true
      ∧ wA.sidesOK F80 = true ∧ wA.spares F80 = true ∧ wA.sparesAttackers = true := by
  decide +kernel

theorem papers_once : ((wA.all.flatMap (·.pmids)).filter (· != 0)).Nodup := by decide +kernel

theorem years_A : wA.years = yrs := by decide +kernel

/-- Which side of the 80 percent claim each attack is on: true works against it. -/
theorem sides_A :
    wA.sideTable F80 = [("infer", true), ("conserved", true), ("load", true), ("md-conserved", false),
      ("md-infer", false), ("kellis", false), ("gs-load", false), ("ge-wk", false),
      ("d14-kellis", true), ("wk-reply", true), ("pal-md", true)] := by
  decide +kernel

/-! ## JD-01 to JD-03, JD-19: the 80 percent claim, by year -/

/-- Today's core: one paper, belief 1/2, nothing against, in every year from 2012. -/
theorem F80_today :
    yrs.map (today F80) =
        [(0, 0), (0, 0), (0, 0), (1/2, 0), (1/2, 0), (1/2, 0), (1/2, 0), (1/2, 0), (1/2, 0), (1/2, 0)]
      ∧ yrs.map (fun y => (F80.opinionAt y).verdict) = List.replicate 10 .unsupported := by
  decide +kernel

/-- With attacks: belief and disbelief by year. -/
theorem F80_nums_by_year :
    yrs.map (fun y => wA.numsAt y F80) =
      [(0, 0), (0, 1/2), (0, 7/9), (2/13, 9/13), (173/1346, 943/3365), (9857/159307, 106134/234275),
        (14027/277852, 2849829/5557040), (561080/18394093, 12979671/18394093),
        (2665130/60071893, 68706777/120143786), (3001430/69544323, 81161047/139088646)] := by
  decide +kernel

/-- With attacks: the verdict is `unsupported` in every listed year. It is never `refuted` either:
disbelief peaks at 0.706 in 2017. -/
theorem F80_verdict_by_year : wA.timeline F80 yrs = yrs.map fun y => (y, .unsupported) := by
  decide +kernel

/-- In every year whatever, the 80 percent claim is not established. -/
theorem F80_never_established (year : Nat) : (wA.opinionAt year F80).verdict ≠ .established :=
  World.forall_opinionAt wA (P := fun o => o.verdict ≠ .established) (by decide +kernel) year

/-- No chain of counter-attacks lifts the claim above what its own paper gives. -/
theorem F80_never_above (y : Nat) : (wA.opinionAt y F80).belief ≤ (F80.opinionAt y).belief :=
  World.opinionAt_belief_le wA y F80 (by decide +kernel)

/-- JD-01. 2012, before any critique: the conservation estimates already count against the claim. -/
theorem JD01_attack : wA.numsAt 2012 F80 = (2/13, 9/13) ∧ wA.strengths 2012 =
    [("infer", 0), ("conserved", 9/11), ("load", 0), ("md-conserved", 0), ("md-infer", 0),
      ("kellis", 0), ("d14-kellis", 0), ("gs-load", 0), ("ge-wk", 0), ("wk-reply", 0), ("pal-md", 0)] := by
  decide +kernel

/-- The 80 percent claim in today's core with the conservation papers entered on it as refuting
items (which enters each of them twice). -/
def F80r : Statement :=
  { F80 with evidence := F80.evidence ++ C15.evidence.map fun e => { e with polarity := .refutes } }

/-- JD-01. In 2012 the contradiction says exactly what refuting items say today
(`neg_against_of_supports`). By 2023 they differ: today's core cannot hear the replies. -/
theorem JD01_same_as_refuting_items :
    today F80r 2012 = wA.numsAt 2012 F80 ∧ today F80r 2023 = (2/17, 13/17) := by
  decide +kernel

/-- JD-02. 2013: the undercut takes the ENCODE paper from 1/2 to 5/28 (0.179). The undercut's
strength is 9/14, not 9/11, because Mattick and Dinger contradict the critique. -/
theorem JD02_item :
    wA.itemTable 2013 F80 = [(22955616, 1/2, 5/28, ["infer"])]
      ∧ (wA.numsAt 2013 F80).1 = 173/1346 ∧ (wA.numsAt 2013 F80).1 < (F80.opinionAt 2013).belief := by
  decide +kernel

/-- JD-19. The year of the critiques lowers DISBELIEF in the claim, 9/13 (0.692) to 943/3365
(0.280): one review aimed at the contradiction takes it from 9/11 to 82/255. The answers of 2014
and 2015 bring disbelief back to 0.453 and 0.513, still below 2012. Only with the load cap (2017)
does it pass the 2012 value (0.706). -/
theorem JD19_disbelief_falls :
    (wA.numsAt 2012 F80).2 = 9/13 ∧ (wA.numsAt 2013 F80).2 = 943/3365
      ∧ wA.strengths 2013 = [("infer", 9/14), ("conserved", 82/255), ("load", 0), ("md-conserved", 3/5),
        ("md-infer", 3/5), ("kellis", 0), ("d14-kellis", 0), ("gs-load", 0), ("ge-wk", 1/4),
        ("wk-reply", 1/2), ("pal-md", 0)]
      ∧ (wA.numsAt 2014 F80).2 = 106134/234275 ∧ (wA.numsAt 2015 F80).2 = 2849829/5557040
      ∧ (wA.numsAt 2015 F80).2 < (wA.numsAt 2012 F80).2 ∧ (wA.numsAt 2012 F80).2 < (wA.numsAt 2017 F80).2 := by
  decide +kernel

/-- JD-03. 2023: belief 0.043, disbelief 0.584, more against than for, and not refuted. -/
theorem JD03_today_2023 :
    wA.numsAt 2023 F80 = (3001430/69544323, 81161047/139088646)
      ∧ (wA.numsAt 2023 F80).1 < (wA.numsAt 2023 F80).2
      ∧ wA.strengths 2023 = [("infer", 153/193), ("conserved", 19703/35500), ("load", 6/25),
        ("md-conserved", 3/20), ("md-infer", 3/20), ("kellis", 6/25), ("d14-kellis", 3/5),
        ("gs-load", 3/5), ("ge-wk", 1/4), ("wk-reply", 1/2), ("pal-md", 3/4)] := by
  decide +kernel

/-! ## JD-04: 5 to 15 percent under selection -/

/-- Today's core: 0.778 in 2011 (not established), established from 2012. -/
theorem JD04_today :
    yrs.map (fun y => (C15.opinionAt y).belief) = [0, 1/2, 7/9, 9/11, 9/11, 11/13, 11/13, 11/13, 11/13, 13/15]
      ∧ yrs.map (fun y => (C15.opinionAt y).verdict) =
        [.unsupported, .unsupported, .unsupported, .established, .established, .established,
          .established, .established, .established, .established] := by
  decide +kernel

/-- With attacks: the same verdicts, a little lower from 2013 (the disputed Ward and Kellis item). -/
theorem JD04_attack :
    yrs.map (fun y => wA.numsAt y C15) =
        [(0, 0), (1/2, 0), (7/9, 0), (9/11, 0), (41/51, 0), (51/61, 0), (51/61, 0), (51/61, 0), (51/61, 0),
          (61/71, 0)]
      ∧ wA.timeline C15 yrs = [(1972, .unsupported), (2010, .unsupported), (2011, .unsupported),
        (2012, .established), (2013, .established), (2014, .established), (2015, .established),
        (2017, .established), (2020, .established), (2023, .established)] := by
  decide +kernel

/-! ## JD-05, JD-06: the load cap and the attack on it -/

/-- Today's core: 3/5 from 2017, and the 2020 paper cannot be entered. -/
theorem JD05_today : today L25 2017 = (3/5, 0) ∧ today L25 2020 = (3/5, 0) := by decide +kernel

/-- With attacks: 3/5 in 2017, 6/25 from 2020. Weakened, not refuted. -/
theorem JD05_attack :
    wA.numsAt 2017 L25 = (3/5, 0) ∧ wA.numsAt 2020 L25 = (6/25, 0)
      ∧ wA.itemTable 2020 L25 = [(28854598, 3/5, 6/25, ["gs-load"])]
      ∧ wA.verdictAt 2020 L25 = .unsupported := by
  decide +kernel

/-- JD-06. The attack on the load cap is on the 80 percent claim's side, by the decidable check. -/
theorem JD06_defends : (without wA "gs-load").defends aGsLoad F80 = true := by decide +kernel

/-- JD-06. So adding it never lowers the claim, at any depth, in any year. -/
theorem JD06_restored (n y : Nat) :
    ((without wA "gs-load").opinionAtN n y F80).belief
      ≤ (((without wA "gs-load").add aGsLoad).opinionAtN n y F80).belief :=
  World.reinstate_of_defends _ aGsLoad F80 (by decide +kernel) n y

/-- JD-06. 2020 without and with it: belief 0.031 to 0.044, disbelief 0.706 to 0.572. A paper whose
abstract sides with "no more than about 15%" takes 0.13 off the disbelief in "at least 80%". -/
theorem JD06_nums :
    (without wA "gs-load").numsAt 2020 F80 = (561080/18394093, 12979671/18394093)
      ∧ wA.numsAt 2020 F80 = (2665130/60071893, 68706777/120143786) := by
  decide +kernel

/-! ## JD-07: one data paper disputed and defended -/

/-- The Ward and Kellis 2012 item in 2013: 1/2 un-attacked, 1/4 under the comment alone, 3/8 with
the reply. -/
theorem JD07_item :
    (without wA "wk-reply").itemTable 2013 C15 =
        [(20693480, 1/2, 1/2, []), (21993624, 1/2, 1/2, []), (21875934, 3/5, 3/5, []),
          (22956687, 1/2, 1/4, ["ge-wk"])]
      ∧ wA.itemTable 2013 C15 =
        [(20693480, 1/2, 1/2, []), (21993624, 1/2, 1/2, []), (21875934, 3/5, 3/5, []),
          (22956687, 1/2, 3/8, ["ge-wk"])] := by
  decide +kernel

/-- In 2013 the reply alone decides the verdict on 5 to 15 percent: 23/29 (0.793, unsupported)
without it, 41/51 (0.804, established) with it. From 2014 it no longer matters. -/
theorem JD07_verdict_flips :
    (without wA "wk-reply").numsAt 2013 C15 = (23/29, 0)
      ∧ (without wA "wk-reply").verdictAt 2013 C15 = .unsupported
      ∧ wA.numsAt 2013 C15 = (41/51, 0) ∧ wA.verdictAt 2013 C15 = .established
      ∧ (without wA "wk-reply").verdictAt 2014 C15 = .established := by
  decide +kernel

/-! ## JD-12: leave each attack out in turn -/

/-- One attack left out: the 2023 verdict on the 80 percent claim, and whether disbelief still
exceeds belief. -/
def looRow (id : String) : String × Derivation.Verdict × Bool :=
  let n := (without wA id).numsAt 2023 F80
  (id, (without wA id).verdictAt 2023 F80, decide (n.1 < n.2))

/-- With any one of the eleven attacks left out, more still counts against the claim than for it.
Only the undercut of ENCODE's inference changes the verdict word: without it the claim is
`contested` (0.281 for, 0.439 against). As first submitted (ten attacks, no answer to Mattick and
Dinger) that row read 0.375 for and 0.251 against: see `JD20_as_submitted`. -/
theorem JD12_leave_one_out :
    wA.attacks.map (fun a => looRow a.id) =
      [("infer", .contested, true), ("conserved", .unsupported, true), ("load", .unsupported, true),
        ("md-conserved", .unsupported, true), ("md-infer", .unsupported, true),
        ("kellis", .unsupported, true), ("d14-kellis", .unsupported, true),
        ("gs-load", .unsupported, true), ("ge-wk", .unsupported, true),
        ("wk-reply", .unsupported, true), ("pal-md", .unsupported, true)] := by
  decide +kernel

/-- The sizes: 2023 disbelief (0.584 in the main world) with each attack that moves it most left
out. Without the contradiction from conservation 0.221; without the answer to Mattick and Dinger
0.355; without Doolittle 2014's note 0.395; without Kellis 0.730; without Galeota-Sprung 0.711. -/
theorem JD12_sizes :
    (without wA "infer").numsAt 2023 F80 = (300143/1069425, 469139/1069425)
      ∧ (without wA "pal-md").numsAt 2023 F80 = (622915/5406156, 68494/193077)
      ∧ decide (((without wA "conserved").numsAt 2023 F80).2 < 23/100) = true
      ∧ decide (((without wA "d14-kellis").numsAt 2023 F80).2 < 40/100) = true
      ∧ decide (73/100 ≤ ((without wA "kellis").numsAt 2023 F80).2) = true
      ∧ decide (71/100 < ((without wA "gs-load").numsAt 2023 F80).2) = true := by
  decide +kernel

/-- No single attack changes the 2023 verdict on 5 to 15 percent or on the load cap. -/
theorem JD12_others :
    wA.attacks.all (fun a => (without wA a.id).verdictAt 2023 C15 == .established
      && (without wA a.id).verdictAt 2023 L25 == .unsupported) = true := by
  decide +kernel

/-! ## JD-11: the critiques entered as arguments with no data -/

/-- The three critiques as kind `hypothesis`. -/
def wHypCrit : World :=
  { wA with attacks := wA.attacks.map fun a => if a.stmt.id == "Dinf" then { a with stmt := asHypothesis Dinf } else a }

def L25h : Statement := asHypothesis L25

/-- Every article with no new data as kind `hypothesis`: only data papers attack. -/
def wDataOnly : World where
  statements := [F80, C15, L25h, JUNK]
  attacks := wA.attacks.map fun a =>
    if ["Dinf", "MD", "K14", "GS", "D14", "L25", "PAL"].contains a.stmt.id then { a with stmt := asHypothesis a.stmt } else a

/-- As `hypothesis` the critiques do nothing: the ENCODE paper keeps its full weight and the claim
reads `contested` in 2014, 2015, 2020 and 2023 (2023: 0.281 for, 0.439 against). -/
theorem JD11_hypothesis :
    wHypCrit.problems = [] ∧ wHypCrit.itemTable 2013 F80 = [(22955616, 1/2, 1/2, ["infer"])]
      ∧ wHypCrit.numsAt 2013 F80 = (173/428, 41/214)
      ∧ wHypCrit.numsAt 2023 F80 = (300143/1069425, 469139/1069425)
      ∧ wHypCrit.timeline F80 [2012, 2013, 2014, 2015, 2017, 2020, 2023] =
        [(2012, .unsupported), (2013, .unsupported), (2014, .contested), (2015, .contested),
          (2017, .unsupported), (2020, .contested), (2023, .contested)] := by
  decide +kernel

/-- With only data papers attacking, the conservation contradiction is unopposed: 2023 belief
10/81, disbelief 61/81 (0.753). -/
theorem JD11_data_only :
    wDataOnly.problems = [] ∧ wDataOnly.numsAt 2023 F80 = (10/81, 61/81)
      ∧ wDataOnly.verdictAt 2023 F80 = .unsupported := by
  decide +kernel

/-! ## JD-13: mutual contradiction is a cycle -/

/-- The 80 percent claim also contradicts the 5 to 15 percent claim. No paper states it in those
words. The nearest is ENCODE 2012 itself (full text): "at least 3-8% of bases are under purifying
(negative) selection", "there is more non-coding functional DNA than either coding sequence or
pan-mammalian constraint": it reads the conservation figure as a lower bound. -/
def wMutual : World := wA.add (.contradict "f80>c15" F80 "C15")

theorem JD13_cycle :
    wMutual.problems = [] ∧ wMutual.cycles = [["conserved", "f80>c15"]] ∧ wMutual.layered = false
      ∧ wMutual.settledAt 2023 = false ∧ wMutual.depth = 13
      ∧ wMutual.sparesAttackers = true ∧ wMutual.spares C15 = true ∧ wMutual.spares F80 = true := by
  decide +kernel

/-- Do both ends of a bracket lie strictly between `lo` and `hi`, lower end first? -/
def within (lo hi : ℚ) (b : ℚ × ℚ) : Bool := decide (lo < b.1 ∧ b.1 ≤ b.2 ∧ b.2 < hi)

/-- The bracket at the default depth (rounds 13 and 12) is closed to nine decimals, for both
statements. At rounds 3 and 2 the 5 to 15 percent claim lies between 0.841 and 0.858. -/
theorem JD13_bracket :
    within (853693883/1000000000) (853693884/1000000000) (wMutual.bracketAt 2023 C15) = true
      ∧ within (43445208/1000000000) (43445209/1000000000) (wMutual.bracketAt 2023 F80) = true
      ∧ within (841/1000) (858/1000) (wMutual.bracketAt 2023 C15 1) = true := by
  decide +kernel

/-- Every round from 12 on lies inside that bracket. -/
theorem JD13_between (m : Nat) (hm : 12 ≤ m) :
    (wMutual.opinionAtN 13 2023 C15).belief ≤ (wMutual.opinionAtN m 2023 C15).belief
      ∧ (wMutual.opinionAtN m 2023 C15).belief ≤ (wMutual.opinionAtN 12 2023 C15).belief :=
  World.opinionAtN_between wMutual (by decide +kernel) 2023 (s := C15) (by decide +kernel) 6 m hm

/-- 5 to 15 percent is established from 2014 (two years later than without the cycle); the 80
percent claim never. -/
theorem JD13_verdicts :
    wMutual.timeline C15 yrs = [(1972, .unsupported), (2010, .unsupported), (2011, .unsupported),
        (2012, .unsupported), (2013, .unsupported), (2014, .established), (2015, .established),
        (2017, .established), (2020, .established), (2023, .established)]
      ∧ wMutual.timeline F80 yrs = yrs.map fun y => (y, .unsupported) := by
  decide +kernel

/-- Today's core `Rivalry` on the same two statements, 2023: neither is established, because the
ENCODE paper counts against the conservation estimates at its full, un-undercut weight. -/
theorem JD13_core_rivalry :
    ((⟨[F80, C15], by decide⟩ : Rivalry).opinionsAt 2023).map (fun p => (p.1.id, p.2.belief, p.2.disbelief, p.2.verdict))
      = [("F80", 2/17, 13/17, .unsupported), ("C15", 13/17, 2/17, .unsupported)] := by
  decide +kernel

/-! ## JD-14: ENCODE's reply -/

def wNoKellis : World := without (without wA "kellis") "d14-kellis"
def wKellisOnly : World := without wA "d14-kellis"
/-- The reply read also as a concession: it undercuts ENCODE's own inference. -/
def aKellisConcede : Attack := .undercut "kellis-concede" K14 "F80" 22955616
def wKellisBoth : World := wA.add aKellisConcede

/-- The 80 percent claim in 2014, four ways. No reply: 0.044 for, 0.607 against. The reply
unanswered: 0.087 for, 0.232 against. The reply answered by Doolittle et al. 2014 (the main world):
0.062 for, 0.453 against. The reply entered on both sides: 0.024 for, 0.471 against. In all four
more counts against than for. (As first submitted, with Mattick and Dinger unanswered, the
unanswered reply gave 0.158 for and 0.113 against.) -/
theorem JD14_kellis :
    wNoKellis.numsAt 2014 F80 = (139/3128, 2793/4600)
      ∧ wKellisOnly.numsAt 2014 F80 = (5687/65467, 22344/96275)
      ∧ wA.numsAt 2014 F80 = (9857/159307, 106134/234275)
      ∧ wKellisBoth.numsAt 2014 F80 = (39428/1648303, 228513/484795)
      ∧ (without wKellisOnly "pal-md").numsAt 2014 F80 = (1321/8336, 1173/10420) := by
  decide +kernel

/-- The decidable check sees which additions are on the claim's side. -/
theorem JD14_sides :
    wNoKellis.defends aKellis F80 = true ∧ wKellisOnly.defends aD14 F80 = false
      ∧ wA.defends aKellisConcede F80 = false
      ∧ wKellisBoth.problems = [] ∧ wKellisBoth.notes = [] ∧ wKellisBoth.sidesOK F80 = true := by
  decide +kernel

/-! ## JD-15: the junk proposal -/

/-- Belief in "at least 85 percent is not functional" is 0 until 2017 and 3/5 after: Ohno's paper
is a proposal (weight 0), nothing carries the conservation estimates over to it, and the first
entered paper that asserts it outright is Doolittle and Brunet 2017. Nothing attacks it. -/
theorem JD15_junk :
    yrs.map (fun y => wA.numsAt y JUNK) =
        [(0, 0), (0, 0), (0, 0), (0, 0), (0, 0), (0, 0), (0, 0), (3/5, 0), (3/5, 0), (3/5, 0)]
      ∧ yrs.map (fun y => today JUNK y) = yrs.map (fun y => wA.numsAt y JUNK) := by
  decide +kernel

/-- In every year whatever, the junk claim is not established. -/
theorem JD15_never_established (year : Nat) : (wA.opinionAt year JUNK).verdict ≠ .established :=
  World.forall_opinionAt wA (P := fun o => o.verdict ≠ .established) (by decide +kernel) year

/-! ## JD-18: an attack on a method, aimed at every paper that uses it -/

/-- Mattick and Dinger's objection to conservation as a measure, aimed at each of the six items. -/
def aMethod : List Attack := C15.evidence.map fun e => .undercut s!"md-method-{e.pmid}" MD "C15" e.pmid
def wMethod : World := { wA with attacks := wA.attacks ++ aMethod }

/-- One review then unseats the papers: 5 to 15 percent is `unsupported` from 2013 to 2020 (0.498
in 2013; 0.755, 0.788 once the review has been answered) and `established` again only with the 2023
paper (0.817). -/
theorem JD18_method :
    wMethod.problems = [] ∧ wMethod.notes = [] ∧ wMethod.layered = true
      ∧ yrs.map (fun y => wMethod.numsAt y C15) =
        [(0, 0), (1/2, 0), (7/9, 0), (9/11, 0), (641/1287, 0), (927105/1228549, 0), (457725/580568, 0),
          (457725/580568, 0), (457725/580568, 0), (548522/671365, 0)]
      ∧ wMethod.timeline C15 [2012, 2013, 2014, 2015, 2017, 2020, 2023] =
        [(2012, .established), (2013, .unsupported), (2014, .unsupported), (2015, .unsupported),
          (2017, .unsupported), (2020, .unsupported), (2023, .established)]
      ∧ wMethod.itemTable 2023 C15 =
        [(20693480, 1/2, 17/40, ["md-method-20693480"]), (21993624, 1/2, 17/40, ["md-method-21993624"]),
          (21875934, 3/5, 51/100, ["md-method-21875934"]),
          (22956687, 1/2, 51/160, ["ge-wk", "md-method-22956687"]),
          (25057982, 1/2, 17/40, ["md-method-25057982"]), (37104599, 1/2, 17/40, ["md-method-37104599"])] := by
  decide +kernel

/-! ## World B: two quantities, no shared word (JD-09) -/

def B80 : Statement where
  id := "B80"
  text := "at least 80 percent of the human genome has reproducible biochemical activity"
  claim := .atLeastMeasure hg qActive 80 "%"
  evidence := [encode12]

def S15 : Statement :=
  { C15 with id := "S15", text := "5 to 15 percent of the human genome is under purifying selection", claim := .measure hg qSelected 5 15 "%" }

def SL25 : Statement :=
  { L25 with id := "SL25", text := "at most 25 percent of the human genome is under purifying selection (mutational load)", claim := .measure hg qSelected 0 25 "%" }

/-- Graur 2013 on method: "analytical methods that yield biased errors and inflate estimates of
functionality", "favoring statistical sensitivity over specificity". -/
def Infl : Statement where
  id := "Infl"
  text := "ENCODE's methods inflate the 80 percent figure"
  claim := .measure hg qActive 0 80 "%"
  evidence := [graur13]

def wB : World where
  statements := [B80, S15, SL25, JUNK]
  attacks := [.undercut "inflated" Infl "B80" 22955616, .undercut "gs-load" GS "SL25" 28854598, .undercut "ge-wk" GE "S15" 22956687, aWkReply]

/-- No attack runs between the two quantities. Seven papers of world A have no place here:
Doolittle 2013, Niu and Jiang 2013, Mattick and Dinger 2013, Kellis 2014, Doolittle 2014, Palazzo
and Gregory 2014, Palazzo and Lee 2015. -/
theorem JD09_clean :
    wB.problems = [] ∧ wB.notes = [] ∧ wB.layered = true
      ∧ (wB.attacks.filter fun a => a.aimsAt B80 && a.stmt.id == "S15" || a.aimsAt S15 && a.stmt.id == "B80") = []
      ∧ (wB.all.flatMap (·.pmids)) =
        [22955616, 20693480, 21993624, 21875934, 22956687, 25057982, 37104599, 28854598, 5065367,
          29207982, 23431001, 32108234, 23661742, 23661743] := by
  decide +kernel

/-- Biochemical activity: today 1/2, with Graur's method critique 1/5; never established on one
paper. Selection: established from 2012 either way. -/
theorem JD09_by_year :
    today B80 2023 = (1/2, 0) ∧ today S15 2023 = (13/15, 0)
      ∧ yrs.map (fun y => wB.numsAt y B80) =
        [(0, 0), (0, 0), (0, 0), (1/2, 0), (1/5, 0), (1/5, 0), (1/5, 0), (1/5, 0), (1/5, 0), (1/5, 0)]
      ∧ wB.numsAt 2023 S15 = (61/71, 0) ∧ wB.numsAt 2023 SL25 = (6/25, 0)
      ∧ wB.timeline B80 yrs = yrs.map (fun y => (y, .unsupported))
      ∧ wB.timeline S15 [2011, 2012, 2023] = [(2011, .unsupported), (2012, .established), (2023, .established)] := by
  decide +kernel

/-! ## JD-08, JD-10: the attack on a definition

Graur 2013 and Doolittle 2013 attack the meaning ENCODE gave to "functional". An `Aim` is an item, a
statement or an attack; a term inside a claim is none of these. Two encodings come close and both
answer the wrong question. -/

/-- ENCODE's definition as a subsumption, held by a `definitional` item. ENCODE 2012 (full text,
author manuscript PMC3439153): "Operationally, we define a functional element as a discrete genome
segment that encodes a defined product (e.g., protein or non-coding RNA) or displays a reproducible
biochemical signature (e.g., protein-binding, or a specific chromatin structure)". -/
def DEF : Statement where
  id := "DEF"
  text := "biochemically active DNA is functional DNA (ENCODE's definition)"
  claim := .rel Rel.isA activeDNA functionalDNA
  evidence := [{ pmid := 0, year := 2012, kind := .definitional, note := "ENCODE 2012 operational definition" }]

def wDef : World where
  statements := [DEF]
  attacks := [.undercut "definition" Dinf "DEF" 0 "ENCODE 2012 operational definition"]

/-- The same sentence as an empirical question, in today's core with no attack: one review for,
three against. This part of the dispute needs no new machinery. -/
def EMP : Statement where
  id := "EMP"
  text := "biochemically active DNA is functional DNA (as a matter of fact)"
  claim := .rel Rel.isA activeDNA functionalDNA
  evidence := [mattick13, { graur13 with polarity := .refutes }, { doolittle13 with polarity := .refutes },
    { niu13 with polarity := .refutes }]

/-- Today's core calls the definition established (0.999). Undercut by the critique it becomes
`unsupported` (999/5500, 0.182): an uncertain fact, where the truth is "true in one sense". The
empirical reading gives 3/14 for and 9/14 against. -/
theorem JD10_definition :
    wDef.problems = [] ∧ wDef.notes = []
      ∧ today DEF 2013 = (999/1000, 0) ∧ (DEF.opinionAt 2013).verdict = .established
      ∧ wDef.numsAt 2013 DEF = (999/5500, 0) ∧ wDef.verdictAt 2013 DEF = .unsupported
      ∧ wDef.itemTable 2013 DEF = [(0, 999/1000, 999/5500, ["definition"])]
      ∧ today EMP 2013 = (3/14, 9/14) ∧ (EMP.opinionAt 2013).verdict = .unsupported := by
  decide +kernel

/-! ## JD-17: which pairs of claims conflict

Not core and not the prototype: a check written here to show that the quantity constructors carry
enough to decide it. The core has no rule for it and the prototype takes every aim on trust. -/

/-- Two claims about the same quantity of the same thing, in the same unit, with disjoint ranges. -/
def clash : Claim → Claim → Bool
  | .measure x q _ hi u, .atLeastMeasure x' q' lo' u' =>
    x.curie == x'.curie && q.curie == q'.curie && u == u' && decide (hi < lo')
  | .atLeastMeasure x q lo u, .measure x' q' _ hi' u' =>
    x.curie == x'.curie && q.curie == q'.curie && u == u' && decide (hi' < lo)
  | .measure x q lo hi u, .measure x' q' lo' hi' u' =>
    x.curie == x'.curie && q.curie == q'.curie && u == u' && (decide (hi < lo') || decide (hi' < lo))
  | _, _ => false

/-- With one word, the 80 percent claim clashes with the load cap and with 5 to 15 percent. With two
quantities nothing clashes. The attack on the load cap ("0 to 100 percent") clashes with nothing. -/
theorem JD17_clash :
    clash L25.claim F80.claim = true ∧ clash C15.claim F80.claim = true
      ∧ clash C15.claim L25.claim = false ∧ clash GS.claim L25.claim = false
      ∧ clash S15.claim B80.claim = false ∧ clash SL25.claim B80.claim = false := by
  decide +kernel

/-- Is the attack a contradiction of a whole statement? -/
def isContradiction (a : Attack) : Bool :=
  match a.target with
  | .statement _ => true
  | _ => false

/-- The three contradictions entered in world A, each with whether the two claims clash. The two
between quantity claims do. The third (Mattick and Dinger against the critique) is between a
"most A are B" and a "not every A is B", which do not exclude each other: that aim rests on
curation alone. -/
theorem JD17_contradictions_checked :
    (wA.attacks.filter isContradiction).map
        (fun a => (a.id, (wA.all.filter a.aimsAt).all fun t => clash a.stmt.claim t.claim))
      = [("conserved", true), ("load", true), ("md-infer", false)] := by
  decide +kernel

/-! ## JD-20: the published answer to Mattick and Dinger (added at review)

The case as first submitted said no published answer to Mattick and Dinger 2013 had been found.
Palazzo and Gregory 2014 (full text, section "An alternative view of transcription and
conservation?", reference 120) and Palazzo and Lee 2015 (full text) answer it by name. Both answer
the paper's inference from regulated transcription to function. Neither takes up its objection to
the neutral reference used by conservation methods. -/

/-- The main world as first submitted: ten attacks, no answer to Mattick and Dinger. -/
def wNoPal : World := without wA "pal-md"
/-- The answer aimed at one of the paper's two attacks only. -/
def wPalInfer : World := wNoPal.add (.counter "pal-md-infer" PAL "md-infer")
def wPalConserved : World := wNoPal.add (.counter "pal-md-conserved" PAL "md-conserved")
/-- The answer with the 2014 paper only (the 2015 paper has the same first author). -/
def wPal14 : World := wNoPal.add (.undercut "pal-md" { PAL with evidence := [palazzo14] } "MD" 0 mattick13.note)

/-- The Mattick and Dinger paper counts 3/5 in 2013, 6/25 in 2014 and 3/20 from 2015, and so do
both attacks it makes. The contradiction from conservation: 9/11 (0.818) in 2012, 0.322 in 2013,
0.483 in 2014, 0.540 in 2015, 0.555 in 2023. It does not return to 0.818 because Kellis 2014
arrives in the same year as the first answer. -/
theorem JD20_answer :
    wA.itemTable 2014 MD = [(0, 3/5, 6/25, ["pal-md"])] ∧ wA.itemTable 2015 MD = [(0, 3/5, 3/20, ["pal-md"])]
      ∧ [2012, 2013, 2014, 2015, 2023].map
          (fun y => ((wA.strengths y).filter (·.1 == "conserved")).map (·.2))
        = [[9/11], [82/255], [18411/38125], [16473/30500], [19703/35500]]
      ∧ wNoPal.defends aPalMd F80 = false := by
  decide +kernel

/-- The 80 percent claim by year as first submitted. 2023: 0.115 for, 0.355 against. -/
theorem JD20_as_submitted :
    yrs.map (fun y => wNoPal.numsAt y F80) =
      [(0, 0), (0, 1/2), (0, 7/9), (2/13, 9/13), (173/1346, 943/3365), (5687/40762, 22287/101905),
        (5687/40762, 22287/101905), (56870/800023, 68793/114289), (540265/4657196, 407928/1164299),
        (622915/5406156, 68494/193077)]
      ∧ (without wNoPal "infer").numsAt 2023 F80 = (124583/332550, 41692/166275)
      ∧ (without wNoPal "infer").verdictAt 2023 F80 = .contested := by
  decide +kernel

/-- Where the answer is aimed moves 2023 disbelief in the 80 percent claim between 0.375 and 0.584:
at the attack on the critique only 0.375, at the attack on the contradiction only 0.562, at the
paper (the main world) 0.584, at the paper with the 2014 answer alone 0.536. In all of them, and
with no answer at all (0.355), the verdict is `unsupported` with more against than for. -/
theorem JD20_aim :
    wPalInfer.problems = [] ∧ wPalConserved.problems = [] ∧ wPal14.problems = []
      ∧ wPalInfer.numsAt 2023 F80 = (2491660/38469951, 14425432/38469951)
      ∧ wPalConserved.numsAt 2023 F80 = (1500715/19194201, 10790197/19194201)
      ∧ wPal14.numsAt 2023 F80 = (5309075/101079477, 54147254/101079477)
      ∧ [wNoPal, wPalInfer, wPalConserved, wPal14, wA].all (fun w => w.verdictAt 2023 F80 == .unsupported
          && decide ((w.numsAt 2023 F80).1 < (w.numsAt 2023 F80).2)) = true := by
  decide +kernel

/-! ## JD-21: lower bounds counted toward a two-sided claim (added at review)

Three of the six conservation papers state a lower bound only: Lindblad-Toh 2011 "at least 5.5%",
Ward and Kellis 2012 "at least an additional 4%", Christmas 2023 "a minimum of 332 Mb (10.7%)",
"this lower-bound" (full text). A lower bound of 10.7 percent does not conflict with "at least 80
percent". An item supports the whole claim or none of it, so the only way to say this is to split
the claim by hand. -/

/-- 5 to 15 percent, held only by the three papers that state an upper end. -/
def C15two : Statement := { C15 with evidence := [meader10, ponting11, rands14] }

/-- World A with the contradiction resting on those three papers. The comment on Ward and Kellis
and the reply to it then have no target and are left out. -/
def wTwoSided : World where
  statements := [F80, C15two, L25, JUNK]
  attacks := (wA.attacks.filter fun a => a.id != "ge-wk" && a.id != "wk-reply").map fun a =>
    if a.id == "conserved" then { a with stmt := C15two } else a

/-- On three papers the two-sided claim reaches 7/9 (0.778) and is never established, in today's
core or with attacks. The reading of the 80 percent claim hardly moves: 2012 0.222 for, 0.556
against; 2023 0.047 for, 0.543 against (main world 0.043 and 0.584). -/
theorem JD21_two_sided :
    wTwoSided.problems = [] ∧ wTwoSided.notes = [] ∧ wTwoSided.layered = true
      ∧ yrs.map (fun y => (C15two.opinionAt y).belief) = [0, 1/2, 5/7, 5/7, 5/7, 7/9, 7/9, 7/9, 7/9, 7/9]
      ∧ yrs.map (fun y => wTwoSided.numsAt y C15two) = yrs.map (today C15two)
      ∧ wTwoSided.timeline C15two [2011, 2014, 2023] =
        [(2011, .unsupported), (2014, .unsupported), (2023, .unsupported)]
      ∧ wTwoSided.numsAt 2012 F80 = (2/9, 5/9)
      ∧ wTwoSided.numsAt 2023 F80 = (425410/8983201, 9755989/17966402)
      ∧ wTwoSided.timeline F80 yrs = yrs.map fun y => (y, .unsupported) := by
  decide +kernel

/-! ## JD-01 variant: an objection published before the claim it protects (added at review)

Pheasant and Mattick 2007 (abstract) objected to the conservation estimates of its day ("only
approximately 5% (3%-8%)"): they "rely on the assumption that reference sequences (usually ancient
transposon-derived sequences) have evolved neutrally" and "do not detect functional sequences that
are evolving rapidly". Entered as an attack on the contradiction from conservation it counts from
2007, five years before the 80 percent claim. It is a variant, not the main world: the paper is
aimed at a method, and whether each of the six papers entered here (2010 on, four of them built to
allow for turnover) used that method is not verified. Same difficulty as `JD18_method`. -/

def PM07 : Statement where
  id := "PM07"
  text := "conservation estimates are a lower bound on the functional fraction"
  claim := .atLeastMeasure hg qFunc 5 "%"
  evidence := [pheasant07]

def wPheasant : World := wA.add (.counter "pm-conserved" PM07 "conserved")

/-- With that one review entered, belief in the 80 percent claim exceeds disbelief in its year of
publication and the year after: 2012 0.402 for, 0.196 against; 2013 0.159 for, 0.108 against. From
2014 the order is restored (0.093 for, 0.175 against; 2023 0.067 for, 0.350 against). -/
theorem JD01_pheasant :
    wPheasant.problems = [] ∧ wPheasant.notes = [] ∧ wPheasant.layered = true
      ∧ wPheasant.numsAt 2012 F80 = (37/92, 9/46) ∧ wPheasant.numsAt 2013 F80 = (1111/6976, 943/8720)
      ∧ wPheasant.numsAt 2014 F80 = (153803/1648303, 424536/2423975)
      ∧ wPheasant.numsAt 2023 F80 = (6559465/97407474, 136434547/389629896)
      ∧ wPheasant.timeline F80 yrs = yrs.map fun y => (y, .unsupported) := by
  decide +kernel

/-! ## JD-22: one evidence kind changed by one step (added at review) -/

/-- One step on the weight ladder 0, 3/10, 1/2, 3/5, 7/10, 4/5. -/
def bump (up : Bool) : EvidenceKind → EvidenceKind
  | .hypothesis => if up then .textMined else .hypothesis
  | .textMined => if up then .observational else .hypothesis
  | .observational => if up then .review else .textMined
  | .inVitro => if up then .review else .textMined
  | .review => if up then .mechanistic else .observational
  | .mechanistic => if up then .curatedDb else .review
  | k => k

/-- The paper with this note re-graded by one step. -/
def rekind (note : String) (up : Bool) (s : Statement) : Statement :=
  { s with evidence := s.evidence.map fun e => if e.note == note then { e with kind := bump up e.kind } else e }

/-- World A with one paper re-graded. -/
def wKind (note : String) (up : Bool) : World :=
  { wA with statements := wA.statements.map (rekind note up)
            attacks := wA.attacks.map fun a => { a with stmt := rekind note up a.stmt } }

/-- For one re-grading: the 2023 verdict on the 80 percent claim, whether more counts against it
than for it, the 2023 verdict on 5 to 15 percent, and whether disbelief in the 80 percent claim
falls in 2013. -/
def kindRow (note : String) (up : Bool) : Derivation.Verdict × Bool × Derivation.Verdict × Bool :=
  let w := wKind note up
  let f := rekind note up F80
  let o := w.opinionAt 2023 f
  (o.verdict, decide (o.belief < o.disbelief), (w.opinionAt 2023 (rekind note up C15)).verdict,
    decide ((w.opinionAt 2013 f).disbelief < (w.opinionAt 2012 f).disbelief))

/-- The notes of the 21 papers entered in world A. Each is different. -/
def notesA : List String := wA.all.flatMap fun s => s.evidence.map (·.note)

/-- Each of the 21 papers moved one step up and one step down (42 worlds): the 2023 reading never
changes. The 80 percent claim stays `unsupported` with more against than for, 5 to 15 percent stays
`established`, and disbelief in the 80 percent claim still falls in 2013. -/
theorem JD22_one_step :
    notesA.length = 21 ∧ notesA.Nodup
      ∧ (notesA.all fun n => [true, false].all fun up =>
          kindRow n up == (.unsupported, true, .established, true)) = true := by
  decide +kernel

/-! ## Tables: per item, original weight against effective weight -/

/-- One line per published item: pmid, year, original weight, effective weight, attackers. -/
def itemLines (w : World) (y : Nat) (s : Statement) : List String :=
  (w.itemTable y s).map fun (pmid, o, e, by_) =>
    s!"  {y}  {s.id}  pmid {pmid}  {o.toDecimal} -> {e.toDecimal}  {by_}"

#eval IO.println ("\n".intercalate
  ([2012, 2013, 2014, 2015, 2017, 2020, 2023].flatMap fun y =>
    itemLines wA y F80 ++ itemLines wA y C15 ++ itemLines wA y L25))

#eval IO.println ("\n".intercalate (yrs.map fun y =>
  s!"  {y}  F80 today {(today F80 y).1.toDecimal}/{(today F80 y).2.toDecimal}" ++
  s!"  attacks {(wA.numsAt y F80).1.toDecimal}/{(wA.numsAt y F80).2.toDecimal}" ++
  s!"  C15 today {(today C15 y).1.toDecimal}  attacks {(wA.numsAt y C15).1.toDecimal}" ++
  s!"  L25 today {(today L25 y).1.toDecimal}  attacks {(wA.numsAt y L25).1.toDecimal}"))

#eval IO.println (wA.report 2012 F80)
#eval IO.println (wA.report 2013 F80)
#eval IO.println (wA.report 2014 F80)
#eval IO.println (wA.report 2023 F80)
#eval IO.println (wA.report 2013 C15)
#eval IO.println (wA.report 2023 C15)
#eval IO.println (wA.report 2020 L25)
#eval IO.println (wB.report 2023 B80)
#eval IO.println (wMethod.report 2023 C15)
#eval IO.println (wA.report 2023 MD)

/-- JD-22, the sizes behind `JD22_one_step` (printed, not pinned): each paper one step up and one
step down, with the 2023 numbers for the 80 percent claim and the belief in 5 to 15 percent. -/
def kindLine (n : String) (up : Bool) : String :=
  let w := wKind n up
  let f := w.numsAt 2023 (rekind n up F80)
  s!"  {if up then "up  " else "down"}  F80 {f.1.toDecimal}/{f.2.toDecimal}" ++
  s!"  C15 {(w.numsAt 2023 (rekind n up C15)).1.toDecimal}  {n}"

#eval IO.println ("\n".intercalate (notesA.flatMap fun n => [kindLine n true, kindLine n false]))

end BioLean.Stress.Attack.Junkdna
