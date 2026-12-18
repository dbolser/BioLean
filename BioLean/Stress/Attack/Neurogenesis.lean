import BioLean.Proto.Attack
import BioLean.Tactic.DecideEach

/-!
# Program 11, case study "neurogenesis": adult hippocampal neurogenesis, a debate still running

PROTOTYPE STRESS CASE. Written by hand, then re-checked paper by paper by a second agent on
2026-11-14; what the review changed is listed at the end of this note. It imports
`BioLean.Proto.Attack` and changes nothing. A root of `BioLeanLib`; check it alone with
`lake env lean BioLean/Stress/Attack/Neurogenesis.lean` (several minutes; the cyclic world `wB` and
the leave-one-out theorems are the slow part). Data: `data/stress/11/neurogenesis/` (`record.tsv`
every paper, `attacks.tsv` every attack edge, `cases.tsv` 18 cases), written by
`scripts/stress/attack_neurogenesis.py`, which also rechecks every PMID and quote.

**The record.** Rat: Altman 1965, Kaplan 1977, Kuhn 1996. Macaque: Rakic 1985 and Eckenhoff 1988
(no new neurons after puberty) against eight positive studies from Gould 1999 to Wang 2022. Human:
fourteen positive studies from Eriksson 1998 to Peng 2026 against four negative ones (Dennis 2016,
Sorrells 2018, Cipriani 2018, Franjic 2022), and fourteen further papers (reviews, letters,
comments, replies, a protocol, one primary study) that attack a named study or answer such an
attack. Two human studies that report a low level (Seki 2019, Simard 2024) are on neither side.
Every PMID, year and direction was checked against the Europe PMC record and, where the argument
is not in the abstract, against the full text; `record.tsv` says how, and what is only partly checked.

**Rules used.** Taxon and life stage are in the claim, so rat, macaque and human evidence never
fuse. Kinds: a labelling experiment in an animal is `mechanistic`; a study of human tissue, and a
single-nucleus RNA study, is `observational` (as programs 03 and 10a entered them); a review,
commentary, letter or reply is `review`, and so is an argument made in the text of a primary paper
(Gould 1999 on the thymidine studies). Standard weights, unchanged. A review or commentary is
never an item on the claim itself: it enters only as an attacking statement, and only where its
text names its target. A paper that makes several attacks is on several attacking statements
(Paredes 2018 on four; Tartt 2018 and Sorrells 2021 on three each). A paper that reports on two
taxa is entered on each (Franjic 2022: macaque for, human against; Wang 2022: both for).

**Three ways to enter the two camps** (the papers and the undercuts are the same in each):

* `wA`, ONE CLAIM: "occurs", with the negative studies as refuting items (program 03's rule for P
  against not-P). An undercut of a negative study then hits a refuting item.
* `wB` and `wBm`, TWO STATEMENTS THAT CONTRADICT EACH OTHER as attacks: "occurs" and "none", each
  with its own supporting papers. This makes a cycle.
* `wC`, TWO STATEMENTS IN A `Rivalry`, read once over effective opinions (`World.rivalOpinionsAt`).
  No contradiction attacks, so no cycle.

**What it shows** (each pinned below).

1. THE MACAQUE LIMIT FALLS, on real sources. Gould 1999 and Kornack and Rakic 1999 both say why the
   thymidine studies of 1985 and 1988 could have missed new neurons. Entered as an undercut, that
   takes each of the two studies from weight 7/10 to 7/40. The macaque claim has no verdict in 1999
   (0.766 for, 0.070 against) and is established from 2001. Today's core says contested from 1999 to
   2021 and is never established (`A_macaque`, `A_macaque_probes`, `today_macaque`).
2. THE HUMAN CLAIM IS CONTESTED FROM 2018 TO 2025 AND HAS NO VERDICT IN 2026, with or without the
   attacks (`A_human`, `today_human`). 2026: 0.727 for, 0.200 against. Three positive studies appear
   in 2026 and no negative one since 2022, so disbelief falls under the 1/4 that `contested` needs. No
   winner is declared in any year (`A_no_winner`). The verdict follows the number of papers: on the
   first version's smaller sample 2026 is contested; with the two 'low level' studies counted as
   negative it is contested (`A_record`, `today_record`).
3. `wA` and `wC` give the same numbers (`C_equals_A`). Every attack moves belief in the direction its
   paper argues (`A_directions_2018`, `A_directions_2021`, `A_comment_and_response`, `A_both_camps`),
   and a thread four attacks deep goes down, up, down, up, never above the start (`A_four_deep`).
4. `wB` DECLARES A WINNER: the human claim is established in 2025 and 2026, and with the two
   contradictions alone from 2021, while both camps were in print against each other; in 2025 the
   verdict changes with the number of rounds (`B_human`, `B_contradictions_only`, `B_rounds`).
5. FRAGILE IN 2025. Five single attacks of twenty, left out, lose `contested`; so do five single
   papers; so does one step down in the kind of any of three negative studies. In 2022 and in 2026
   nothing single changes the verdict (`A_leave_one_out`, `A_kinds`).
6. An undercut is aimed at one item. "DCX is not specific" aimed at all five studies that count DCX
   cells takes 2024 belief from 0.55 to 0.37; "long fixation hides the markers" aimed at all three
   negative staining studies takes it to 0.71 and makes 2026 established. Both are inferences, not
   on the record (`A_broad`).
7. Rakic's 1985 sentence about humans is a conjecture (`hypothesis`, weight 0) and changes nothing
   (`A_conjecture_idle`). The rat claim is never touched (`rat_untouched`).
8. In `wA` belief can rise above the claim's own evidence, because negative studies are undercut
   (`A_above_own`); in `wC` it cannot (`C_never_above`), and the reinstatement guarantee holds there
   and not in `wA` (`C_reinstated`, `A_no_guarantee`).

**Changed at review.**

* Macaque: the first version found no paper that says why the 1985 and 1988 studies were wrong and
  entered a hypothetical one. Both 1999 papers say it in the full text; the hypothetical attack is
  gone and `x1`, `x2` are real. Four more macaque studies entered (2001, 2006, 2011, 2022).
* Tosoni 2023 was aimed at Zhou 2022 from its abstract. Its full text confirms Zhou 2022, faults
  Franjic 2022 and has a reservation about Wang 2022; `u2b` now aims at Wang 2022.
* The human half of Wang 2022 was left out although both halves of Franjic 2022 were in; it is now
  a positive human study and an attacker of Franjic 2022 (`u7`). Marquez-Valadez 2025, held out as a
  probe, and two 2026 studies are in the record.
* The two 2018 letters answer each other twice more (`k4`, `k6`). Lucassen 2020 is read and entered.
  Sorrells 2021 names Eriksson 1998, Spalding 2013 and Moreno-Jimenez 2019 in the full text. The
  birth-dating attack has an answer on the record (`k5`).
* The human and macaque cycles are in two worlds, and every probe on a cyclic world fixes the
  number of rounds, because the default number counts every attack in the world.
-/

namespace BioLean.Stress.Attack.Neurogenesis
open BioLean BioLean.Proto.Attack

/-! ## 1. Entities and claims -/

def neurogenesis : Entity .process := ⟨"GO:0022008", "neurogenesis"⟩
def dentateGyrus : Entity .anatomy := ⟨"UBERON:0001885", "dentate gyrus of hippocampal formation"⟩
def adultStage : Entity .anatomy := ⟨"UBERON:0000113", "post-juvenile adult stage"⟩
/-- The genus: Gould 1999 and Kornack 1999 used more than one macaque species. Not in the imported
NCBITaxon closure (`Taxa.known macaque = false`). -/
def macaque : Entity .taxon := ⟨"NCBITaxon:9539", "Macaca"⟩

/-- Adult neurogenesis in taxon `t`: taxon and life stage are part of the subject. -/
def adultNeurogenesisIn (t : Entity .taxon) : Entity .process :=
  neurogenesis.inCtx { taxon := some t, lifeStage := some adultStage }

def occursClaim (t : Entity .taxon) : Claim := .rel Rel.occursIn (adultNeurogenesisIn t) dentateGyrus
def absentClaim (t : Entity .taxon) : Claim := .notRel Rel.occursIn (adultNeurogenesisIn t) dentateGyrus

/-- An attacking statement says "that result is an artefact" or "those cells are something else".
`Claim` has no shape for that, so each carries an `is_a` between two labels made up here. -/
def finding (slug label : String) : Entity .phenotype := ⟨s!"BLN:{slug}", label⟩
def critique (slug label slug' label' : String) : Claim :=
  .rel Rel.isA (finding slug label) (finding slug' label')

/-- One paper on a claim about taxon `t`. -/
def ev (t : Entity .taxon) (pmid year : Nat) (kind : EvidenceKind) (note : String) : Evidence :=
  { pmid := pmid, year := year, kind := kind, note := note, taxon := some t }

/-- One paper on an attacking statement. -/
def cite (pmid year : Nat) (kind : EvidenceKind) (note : String) : Evidence :=
  { pmid := pmid, year := year, kind := kind, note := note }

/-! ## 2. The statements about neurogenesis -/

def rat : Statement where
  id := "rat"
  text := "neurogenesis occurs in the dentate gyrus of the adult rat"
  claim := occursClaim Taxa.rat
  evidence := [
    ev Taxa.rat 5861717 1965 .mechanistic "Altman 1965: thymidine autoradiography (title only: 'postnatal')",
    ev Taxa.rat 887941 1977 .mechanistic "Kaplan 1977: labelled granule cells in 3-month-old rats are neurons by EM",
    ev Taxa.rat 8604047 1996 .mechanistic "Kuhn 1996: BrdU with NeuN and calbindin in adult rats"]

def mac : Statement where
  id := "macaque"
  text := "neurogenesis occurs in the dentate gyrus of the adult macaque"
  claim := occursClaim macaque
  evidence := [
    ev macaque 10220454 1999 .mechanistic "Gould 1999: BrdU with neuronal markers, monkeys 5 to 23 years",
    ev macaque 10318959 1999 .mechanistic "Kornack 1999: BrdU with cell-type markers",
    ev macaque 11526209 2001 .mechanistic "Gould 2001: BrdU with TuJ1 and NeuN in twelve adult macaques",
    ev macaque 16856135 2006 .mechanistic "Ngwenya 2006: BrdU with TUC-4 and electron microscopy, young adult rhesus",
    ev macaque 21646517 2011 .mechanistic "Kohler 2011: BrdU, new granule cells take over six months to mature",
    ev macaque 34798047 2022 .observational "Franjic 2022: neurogenic signature in the adult macaque (the macaque half)",
    ev macaque 35637371 2022 .observational "Hao 2022: all neurogenic precursor populations by single-cell RNA",
    ev macaque 35750757 2022 .observational "Wang 2022: neurogenic lineage in macaques across the lifespan (the macaque half)"]

def noMac : Statement where
  id := "none in macaque"
  text := "no new neurons are made in the dentate gyrus of the adult macaque"
  claim := absentClaim macaque
  evidence := [
    ev macaque 3975601 1985 .mechanistic "Rakic 1985: thymidine, no labelled neurons in postpubertal rhesus",
    ev macaque 3411351 1988 .mechanistic "Eckenhoff 1988: labelled dentate cells after puberty are glia"]

def hum : Statement where
  id := "human"
  text := "neurogenesis occurs in the dentate gyrus of the adult human"
  claim := occursClaim Taxa.human
  evidence := [
    ev Taxa.human 9809557 1998 .observational "Eriksson 1998: BrdU with neuronal markers in patients",
    ev Taxa.human 20126454 2010 .observational "Knoth 2010: DCX cells from birth to 100 years",
    ev Taxa.human 23746839 2013 .observational "Spalding 2013: carbon-14, 700 new neurons a day",
    ev Taxa.human 29625071 2018 .observational "Boldrini 2018: thousands of immature neurons, 14 to 79 years",
    ev Taxa.human 30911133 2019 .observational "Moreno-Jimenez 2019: thousands of immature neurons to the ninth decade",
    ev Taxa.human 31130513 2019 .observational "Tobin 2019: DCX and PCNA cells, mean age 90.6",
    ev Taxa.human 34672693 2021 .observational "Terreros-Roncal 2021: adult-born granule cells in neurodegenerative disease",
    ev Taxa.human 35794479 2022 .observational "Zhou 2022: immature granule cells by single-nucleus RNA",
    ev Taxa.human 35750757 2022 .observational "Wang 2022: stem cells and immature neurons in aged humans (the human half)",
    ev Taxa.human 40608919 2025 .observational "Dumitru 2025: proliferating neural progenitors in adults",
    ev Taxa.human 40957417 2025 .observational "Marquez-Valadez 2025: stages of neurogenesis in patients and healthy controls",
    ev Taxa.human 41741649 2026 .observational "Disouky 2026: stem cells, neuroblasts and immature granule neurons by multiome",
    ev Taxa.human 42034060 2026 .observational "Tosoni 2026: immature neurons persist in aged donors, single-nucleus RNA",
    ev Taxa.human 42629468 2026 .observational "Peng 2026: a neurogenic lineage in the adult subgranular zone"]

def noHum : Statement where
  id := "none in human"
  text := "no new neurons are made in the dentate gyrus of the adult human"
  claim := absentClaim Taxa.human
  evidence := [
    ev Taxa.human 27424496 2016 .observational "Dennis 2016: after 3 years only microglia proliferate",
    ev Taxa.human 29513649 2018 .observational "Sorrells 2018: young neurons not detected in adults",
    ev Taxa.human 29722804 2018 .observational "Cipriani 2018: neurogenic potential negligible in the adult",
    ev Taxa.human 34798047 2022 .observational "Franjic 2022: no neurogenic signature in adult humans (the human half)"]

/-- The items of `s` entered as refutations of the opposite claim. -/
def refuting (s : Statement) : List Evidence := s.evidence.map fun e => { e with polarity := .refutes }

/-- Encoding A: one human claim, the negative studies as refuting items. Also today's core. -/
def hum1 : Statement where
  id := "human, one claim"
  text := hum.text
  claim := hum.claim
  evidence := hum.evidence ++ refuting noHum

def mac1 : Statement where
  id := "macaque, one claim"
  text := mac.text
  claim := mac.claim
  evidence := mac.evidence ++ refuting noMac

/-! ## 3. The attacking statements -/

/-- Rakic 1985, last sentence: "A stable population of neurons in primates, including humans, may
be important ...". The data are rhesus monkeys; for humans the paper proposes, so the kind is
`hypothesis` and the weight is 0. -/
def rakicConjecture : Statement where
  id := "conjecture"
  text := "a stable population of neurons in primates, including humans (Rakic 1985: 'may be')"
  claim := absentClaim Taxa.human
  evidence := [cite 3975601 1985 .hypothesis "Rakic 1985: the sentence about humans is a conjecture"]

/-- Gould 1999, Discussion: "There may be several reasons these studies did not detect neuron
production in the adult monkey brain. The most compelling is that the post-3H-thymidine-injection
survival times were, for the most part, very long" (its references 12 and 13 are Rakic 1985 and
Eckenhoff 1988). Kornack and Rakic 1999, Introduction: "a low level of neurogenesis might persist into
adulthood, which went undetected by the methods then available". Both are arguments in the text of
a primary paper, so the kind is `review`, as for every other commentary here. -/
def thymidineMissed : Statement where
  id := "thymidine missed"
  text := "the 1985 and 1988 thymidine studies could have missed new neurons (long survival times, methods then available)"
  claim := critique "thymidine-negative" "no labelled neurons in the adult macaque (1985, 1988)"
    "insensitive-method" "a false negative of the method"
  evidence := [
    cite 10220454 1999 .review "Gould 1999 (Discussion: survival times were very long)",
    cite 10318959 1999 .review "Kornack and Rakic 1999 (Introduction: undetected by the methods then available)"]

def pmdFix : Statement where
  id := "delay and fixation"
  text := "Sorrells 2018 missed young neurons because of long post-mortem delay and fixation"
  claim := critique "sorrells-2018-negative" "no DCX cells in the adult dentate gyrus (Sorrells 2018)"
    "tissue-processing-artefact" "an artefact of post-mortem delay and fixation"
  evidence := [
    cite 29681514 2018 .review "Kempermann 2018 (review)",
    cite 30526880 2018 .review "Tartt 2018 (letter)",
    cite 30617274 2020 .review "Lucassen 2020 (letter; online January 2019)",
    cite 31915385 2020 .observational "Flor-Garcia 2020 (protocol)",
    cite 33762406 2021 .review "Moreno-Jimenez 2021 (dual perspectives)"]

def positiveControls : Statement where
  id := "positive controls"
  text := "the absence in the adult dentate gyrus is not poor preservation: the same tissue stains elsewhere"
  claim := critique "sorrells-2018-negative" "no DCX cells in the adult dentate gyrus (Sorrells 2018)"
    "true-negative" "a true negative, shown by positive controls"
  evidence := [
    cite 30526879 2018 .review "Paredes 2018 (letter)",
    cite 33762407 2021 .review "Sorrells 2021 (dual perspectives)"]

def misId : Statement where
  id := "misidentified"
  text := "the DCX cells Boldrini 2018 counted are not young neurons"
  claim := critique "boldrini-2018-cells" "DCX and PSA-NCAM cells counted by Boldrini 2018"
    "not-young-neurons" "cells that are not young neurons"
  evidence := [cite 30526879 2018 .review "Paredes 2018 (letter)"]

def tarttReply : Statement where
  id := "Boldrini reply"
  text := "the Boldrini 2018 cells are neuronal and migrating (neurofilament double label)"
  claim := critique "boldrini-2018-cells" "DCX and PSA-NCAM cells counted by Boldrini 2018"
    "young-neurons" "young neurons"
  evidence := [cite 30526880 2018 .review "Tartt 2018 (letter)"]

/-- Paredes 2018 answers the reply printed beside it: "In the companion letter (Tartt et al., 2018),
additional examples of these complex cells are shown with neurofilament co-expression, consistent
with mature neuronal identity." An attack on an attack on an attack. -/
def nfMature : Statement where
  id := "neurofilament is mature"
  text := "neurofilament co-expression fits mature neurons, so the reply does not rescue the Boldrini cells"
  claim := critique "boldrini-2018-nf-cells" "DCX cells with neurofilament shown by Tartt 2018"
    "mature-neurons" "mature neurons"
  evidence := [cite 30526879 2018 .review "Paredes 2018 (letter)"]

/-- Tartt 2018 has the answer to that in turn: "The NF antibody we used ... is specific for the 200 kDa,
high-molecular-weight neurofilament not expressed by mature GNs". The two letters were printed side
by side and each answers the other, so the thread is four deep on two papers. -/
def nfNotMature : Statement where
  id := "neurofilament is not mature"
  text := "the neurofilament detected is the heavy form, which mature granule neurons do not express"
  claim := critique "boldrini-2018-nf-cells" "DCX cells with neurofilament shown by Tartt 2018"
    "not-mature-granule-neurons" "cells that are not mature granule neurons"
  evidence := [cite 30526880 2018 .review "Tartt 2018 (letter)"]

def falsePositives : Statement where
  id := "birth-dating false positives"
  text := "BrdU and carbon-14 birth-dating are open to false positives"
  claim := critique "birth-dating-signal" "BrdU or carbon-14 signal in adult human dentate neurons"
    "false-positive" "a false positive or processing effect"
  evidence := [
    cite 30526879 2018 .review "Paredes 2018 (letter)",
    cite 33762407 2021 .review "Sorrells 2021 (dual perspectives; names Eriksson 1998 and Spalding 2013)"]

/-- Mhatre and Moore 2026, table 1: "14C integration by DNA damage and repair is several magnitudes
below mitotic cells. Neurons of non-neurogenic regions such as cortex, cerebellum, or olfactory bulb
do not show elevated 14C levels." -/
def c14Defence : Statement where
  id := "carbon-14 defence"
  text := "carbon-14 from DNA repair is orders of magnitude below that from cell division"
  claim := critique "birth-dating-signal-c14" "carbon-14 signal in adult human dentate neurons"
    "cell-division" "a signal of cell division"
  evidence := [cite 42172195 2026 .review "Mhatre and Moore 2026 (perspective)"]

def dcxNotSpecific : Statement where
  id := "DCX not specific"
  text := "DCX cells found with dual antigen retrieval are not newly born neurons"
  claim := critique "dcx-cells-adult-dg" "DCX cells in the adult human dentate gyrus"
    "not-newborn" "cells not born in adulthood"
  evidence := [
    cite 33762407 2021 .review "Sorrells 2021 (dual perspectives; names Moreno-Jimenez 2019)",
    cite 39414359 2024 .observational "Simard 2024: about half of DCX cells express GAD1 (names no target study)"]

def commentAB : Statement where
  id := "comment AB"
  text := "Terreros-Roncal 2021 gives no evidence that its cells are adult-born (Alvarez-Buylla and others)"
  claim := critique "terreros-roncal-2021-cells" "cells counted by Terreros-Roncal 2021"
    "not-shown-adult-born" "cells not shown to be adult-born"
  evidence := [cite 35420933 2022 .review "Alvarez-Buylla 2022 (comment)"]

def commentADR : Statement where
  id := "comment ADR"
  text := "the markers in Terreros-Roncal 2021 do not show neurogenesis (Arellano, Duque, Rakic)"
  claim := critique "terreros-roncal-2021-markers" "markers used by Terreros-Roncal 2021"
    "not-neurogenesis-markers" "not markers of adult neurogenesis"
  evidence := [cite 35420939 2022 .review "Arellano 2022 (comment; no abstract, read through the response)"]

def responseAB : Statement where
  id := "response AB"
  text := "the markers are validated: answer to Alvarez-Buylla and others"
  claim := critique "terreros-roncal-2021-cells" "cells counted by Terreros-Roncal 2021"
    "adult-born" "adult-born granule cells"
  evidence := [cite 35420954 2022 .review "Terreros-Roncal 2022 (response)"]

def responseADR : Statement where
  id := "response ADR"
  text := "the markers are validated: answer to Arellano, Duque and Rakic"
  claim := critique "terreros-roncal-2021-markers" "markers used by Terreros-Roncal 2021"
    "neurogenesis-markers" "validated markers of adult neurogenesis"
  evidence := [cite 35504021 2022 .review "Terreros-Roncal 2022 (response)"]

/-- Tosoni 2023, full text. On Franjic 2022: "those calculations did not account for sc/snRNA-seq
technology constraints ... thereby overestimating the theoretically expected numbers of neurogenic
populations in their dataset". On Wang 2022, a reservation: "Whether the cellular populations
identified by Wang et al. represent bona fide adult RGLs and ImNs ... would require further analysis".
On Zhou 2022 it is not an attack: "Our re-analysis confirmed the machine learning-based observation
by Zhou et al." -/
def snConfound : Statement where
  id := "single-nucleus confounds"
  text := "single-nucleus calls on adult human neurogenesis are confounded (power, depth, markers)"
  claim := critique "sn-rna-ahn-call" "a single-nucleus RNA call on adult human neurogenesis"
    "confounded" "a confounded result"
  evidence := [cite 37015226 2023 .review "Tosoni 2023 (re-analysis)"]

/-- Wang 2022, Results: "the inflammation score, were significantly higher in astrocytes in Franjic's
dataset than in those in the present dataset, which implied that the severe proinflammatory state of
the samples might hinder hippocampal neurogenesis." -/
def inflamed : Statement where
  id := "inflamed samples"
  text := "the human samples of Franjic 2022 were in a pro-inflammatory state that may hinder neurogenesis"
  claim := critique "franjic-2022-human-negative" "no neurogenic signature in adult humans (Franjic 2022)"
    "sample-state" "a consequence of the state of the samples"
  evidence := [cite 35750757 2022 .observational "Wang 2022 (re-analysis of the Franjic data set)"]

/-! ## 4. The attacks and the three worlds -/

/-- The attacks of the human debate. `pos` is the id of the statement that holds the positive
studies, `neg` of the one that holds the negative studies (the same id in encoding A). -/
def humanAttacks (pos neg : String) : List Attack := [
  .contradict "h0" rakicConjecture pos,
  .undercut "u1" pmdFix neg 29513649,
  .counter "k2" positiveControls "u1",
  .undercut "u3" misId pos 29625071,
  .counter "k3" tarttReply "u3",
  .counter "k4" nfMature "k3",
  .counter "k6" nfNotMature "k4",
  .undercut "u4a" falsePositives pos 9809557,
  .undercut "u4b" falsePositives pos 23746839,
  .counter "k5" c14Defence "u4b",
  .undercut "u5" dcxNotSpecific pos 30911133,
  .undercut "u6a" commentAB pos 34672693,
  .undercut "u6b" commentADR pos 34672693,
  .counter "k1a" responseAB "u6a",
  .counter "k1b" responseADR "u6b",
  .undercut "u2a" snConfound neg 34798047,
  .undercut "u2b" snConfound pos 35750757,
  .undercut "u7" inflamed neg 34798047]

/-- The undercuts of the two thymidine studies. `neg` is the id of the statement that holds them. -/
def macAttacks (neg : String) : List Attack := [
  .undercut "x1" thymidineMissed neg 3975601,
  .undercut "x2" thymidineMissed neg 3411351]

def riv : Rivalry := ⟨[hum, noHum], by decide⟩
def rivMac : Rivalry := ⟨[mac, noMac], by decide⟩

/-- Encoding A: one claim per taxon. -/
def wA : World where
  statements := [rat, mac1, hum1]
  attacks := humanAttacks "human, one claim" "human, one claim" ++ macAttacks "macaque, one claim"

/-- Encoding B, human: two statements that contradict each other as attacks. -/
def wB : World where
  statements := [rat, hum, noHum]
  attacks := [.contradict "c1" noHum "human", .contradict "c2" hum "none in human"] ++
    humanAttacks "human" "none in human"

/-- Encoding B, macaque. Kept apart from the human world: the default number of rounds counts every
attack in a world (`B_depth_leak`). -/
def wBm : World where
  statements := [mac, noMac]
  attacks := [.contradict "m1" noMac "macaque", .contradict "m2" mac "none in macaque"] ++
    macAttacks "none in macaque"

/-- Encoding C: two statements per taxon in a `Rivalry`; only the undercuts are attacks. -/
def wC : World where
  statements := [rat, mac, noMac, hum, noHum]
  attacks := humanAttacks "human" "none in human" ++ macAttacks "none in macaque"
  rivalries := [riv, rivMac]

/-- The world without the attacks with these ids. -/
def without (w : World) (ids : List String) : World :=
  { w with attacks := w.attacks.filter fun a => !ids.contains a.id }

/-- The world with only the attacks with these ids. -/
def only (w : World) (ids : List String) : World :=
  { w with attacks := w.attacks.filter fun a => ids.contains a.id }

/-- Every year in which a paper of the record appeared. -/
def ys : List Nat :=
  [1965, 1977, 1985, 1988, 1996, 1998, 1999, 2001, 2006, 2010, 2011, 2013, 2016, 2018, 2019, 2020, 2021, 2022,
    2023, 2024, 2025, 2026]

/-- Belief and disbelief of a rival under a stored rivalry, attacks counted. -/
def rivalNums (w : World) (y : Nat) (r : Rivalry) : List (String × ℚ × ℚ) :=
  (w.rivalOpinionsAt y r).map fun p => (p.1.id, p.2.belief, p.2.disbelief)

/-- Belief and disbelief from a statement's own evidence: today's core. -/
def ownNums (s : Statement) (y : Nat) : ℚ × ℚ := ((s.opinionAt y).belief, (s.opinionAt y).disbelief)

def ownTimeline (s : Statement) (l : List Nat) : List (Nat × Derivation.Verdict) :=
  l.map fun y => (y, (s.opinionAt y).verdict)

/-- The effective weight of the item `pmid` of `s` in `y` (empty if it is not yet published). -/
def itemWeight (w : World) (y : Nat) (s : Statement) (pmid : Nat) : List ℚ :=
  ((w.itemTable y s).filter (·.1 == pmid)).map (·.2.2.1)

/-- Belief and disbelief after exactly `n` rounds. -/
def numsAtN (w : World) (n y : Nat) (s : Statement) : ℚ × ℚ :=
  ((w.opinionAtN n y s).belief, (w.opinionAtN n y s).disbelief)

/-! ### Variants used by the probes -/

/-- Every evidence item of a statement, or of a world and of its attacking statements, rewritten. -/
def mapS (f : Evidence → Evidence) (s : Statement) : Statement := { s with evidence := s.evidence.map f }
def mapW (f : Evidence → Evidence) (w : World) : World where
  statements := w.statements.map (mapS f)
  attacks := w.attacks.map fun a => { a with stmt := mapS f a.stmt }
  rivalries := w.rivalries

/-- The papers `pmids` left out, wherever they are used: each becomes a `hypothesis`, weight 0. Every
aim still picks out an item, so `problems` stays empty. -/
def mute (pmids : List Nat) (e : Evidence) : Evidence :=
  if pmids.contains e.pmid then { e with kind := .hypothesis } else e

/-- The four positive human studies that the first version of this case left out: the human half of
Wang 2022, Marquez-Valadez 2025, Tosoni 2026, Peng 2026. -/
def late : List Nat := [35750757, 40957417, 42034060, 42629468]

/-- The four macaque studies that the first version left out. -/
def lateMac : List Nat := [11526209, 16856135, 21646517, 35637371]

/-- TWO PAPERS ON NEITHER SIDE. Seki 2019 ("the level of hippocampal neuronal production in adult
humans is low") and Simard 2024 ("very low levels of hippocampal neurogenesis throughout life") are
about how much, not whether. Entered as negative studies they give this variant. -/
def lowLevel : List Evidence := [
  { ev Taxa.human 31796832 2019 .observational "Seki 2019: neuronal production in adult humans is low" with
      polarity := .refutes },
  { ev Taxa.human 39414359 2024 .observational "Simard 2024: very low levels throughout life" with
      polarity := .refutes }]
def hum1Low : Statement := { hum1 with evidence := hum1.evidence ++ lowLevel }
def wALow : World := { wA with statements := [rat, mac1, hum1Low] }

/-- One step on the weight table: text-mined 3/10, observational 1/2, review 3/5, mechanistic 7/10,
textbook 4/5. -/
def stepUp : EvidenceKind → EvidenceKind
  | .observational => .review
  | .review => .mechanistic
  | .mechanistic => .textbook
  | k => k
def stepDown : EvidenceKind → EvidenceKind
  | .mechanistic => .review
  | .review => .observational
  | .observational => .textMined
  | k => k

/-- The kind of the paper `pmid` moved one step, wherever the paper is used. -/
def rekind (g : EvidenceKind → EvidenceKind) (pmid : Nat) (e : Evidence) : Evidence :=
  if e.pmid = pmid then { e with kind := g e.kind } else e

/-- The kind of every item of kind `k` moved to `k'`. -/
def reclass (k k' : EvidenceKind) (e : Evidence) : Evidence := if e.kind = k then { e with kind := k' } else e

/-- Every paper used in the human debate of encoding A, once. -/
def humanPapers : List Nat :=
  (hum1.evidence.map (·.pmid) ++
    (humanAttacks "human, one claim" "human, one claim").flatMap fun a => a.stmt.evidence.map (·.pmid)).eraseDups

/-- INFERRED TARGETS, not on the record: the DCX critique aimed at all five studies that count DCX
cells, not only at the one Sorrells 2021 names. -/
def wABroad : World :=
  { wA with attacks := wA.attacks ++ [
      .undercut "u5b" dcxNotSpecific "human, one claim" 20126454,
      .undercut "u5c" dcxNotSpecific "human, one claim" 29625071,
      .undercut "u5d" dcxNotSpecific "human, one claim" 31130513,
      .undercut "u5e" dcxNotSpecific "human, one claim" 34672693] }

/-- INFERRED TARGETS, the other way: the fixation critique aimed at all three negative studies that
stain fixed tissue (Moreno-Jimenez 2021, table 1, lists the fixation of all three). -/
def wABroadFix : World :=
  { wA with attacks := wA.attacks ++ [
      .undercut "u1b" pmdFix "human, one claim" 27424496,
      .undercut "u1c" pmdFix "human, one claim" 29722804] }

/-- THE PROBES THAT RUN A WORLD MANY TIMES USE 4 ROUNDS, not the default 21, to keep this file quick.
The longest thread in `wA` is four attacks (`u3`, `k3`, `k4`, `k6`), so 4 rounds are exact. `A_four_rounds`
pins that for the main world; `#guard`s beside the probes check it for every variant. -/
def rounds : Nat := 4

/-- Encoding A with every evidence item rewritten by `f`: the verdict and the numbers for the human
claim and for the macaque claim (4 rounds), and today's core on the same items. -/
def humWith (f : Evidence → Evidence) (y : Nat) : Derivation.Verdict :=
  ((mapW f wA).opinionAtN rounds y (mapS f hum1)).verdict
def humNumsWith (f : Evidence → Evidence) (y : Nat) : ℚ × ℚ := numsAtN (mapW f wA) rounds y (mapS f hum1)
def humTodayWith (f : Evidence → Evidence) (y : Nat) : Derivation.Verdict := ((mapS f hum1).opinionAt y).verdict
def macWith (f : Evidence → Evidence) (y : Nat) : Derivation.Verdict :=
  ((mapW f wA).opinionAtN rounds y (mapS f mac1)).verdict
def macNumsWith (f : Evidence → Evidence) (y : Nat) : ℚ × ℚ := numsAtN (mapW f wA) rounds y (mapS f mac1)
def macTodayWith (f : Evidence → Evidence) (y : Nat) : Derivation.Verdict := ((mapS f mac1).opinionAt y).verdict

/-- The verdict on the human claim with one attack left out (4 rounds). -/
def humWithout (id : String) (y : Nat) : Derivation.Verdict :=
  ((without wA [id]).opinionAtN rounds y hum1).verdict

/-- The macaque claim alone, with the two undercuts carried by the attacking statement `st`. -/
def wMac (st : Statement) : World where
  statements := [mac1]
  attacks := [.undercut "x1" st "macaque, one claim" 3975601, .undercut "x2" st "macaque, one claim" 3411351]

/-- The two arguments of 1999 entered as kind `k`. -/
def thymidineMissedAs (k : EvidenceKind) : Statement :=
  { thymidineMissed with evidence := thymidineMissed.evidence.map fun e => { e with kind := k } }

/-- The first five decimals of a pair of beliefs, rounded down. -/
def digits5 (b : ℚ × ℚ) : Int × Int := (⌊b.1 * 100000⌋, ⌊b.2 * 100000⌋)

/-- A curation mistake to catch: a rat paper filed on the human claim. -/
def misfiled : Statement :=
  { hum with evidence := hum.evidence ++ [ev Taxa.rat 887941 1977 .mechanistic "Kaplan 1977 (rat)"] }

/-! ## 5. The data is clean -/

/-- Every aim picks out an attack, a statement or an item, in every world used below. -/
theorem clean :
    wA.problems = [] ∧ wB.problems = [] ∧ wBm.problems = [] ∧ wC.problems = [] ∧ wABroad.problems = []
      ∧ wABroadFix.problems = [] ∧ wALow.problems = [] ∧ (mapW (mute late) wA).problems = []
      ∧ (wMac thymidineMissed).problems = [] := by
  decide +kernel

/-- What the checker says about each encoding: A undercuts refuting items, B has a cycle, C is clean. -/
theorem notes :
    wA.notes =
        ["macaque, one claim: a refuting item is undercut, so belief can rise above its own evidence",
        "human, one claim: a refuting item is undercut, so belief can rise above its own evidence"]
      ∧ wB.notes = ["cycle: c1, c2; the result depends on the depth"]
      ∧ wBm.notes = ["cycle: m1, m2; the result depends on the depth"]
      ∧ wC.notes = [] := by
  decide +kernel

/-- A and C have no cycle, so the default depth is exact. B has one cycle per taxon. In A undercuts hit
refuting items; in C they hit supporting items only. -/
theorem shape :
    wA.layered = true ∧ wC.layered = true ∧ wB.layered = false ∧ wBm.layered = false
      ∧ wB.cycles = [["c1", "c2"]] ∧ wBm.cycles = [["m1", "m2"]] ∧ wB.depth = 21 ∧ wBm.depth = 5
      ∧ wA.spares hum1 = false ∧ wC.spares hum = true ∧ wC.spares noHum = true ∧ wC.spares mac = true
      ∧ wC.spares noMac = true ∧ wB.sparesAttackers = true ∧ wBm.sparesAttackers = true
      ∧ wC.sparesAttackers = true := by
  decide +kernel

/-! TAXON. Every item sits on a claim about its own taxon; a rat paper filed on the human claim is
caught by the core's lint; rat and human are siblings, so only `transport` could carry one to the
other, never fusion. The macaque genus was not in the imported taxonomy; it is since the closure was rebuilt from every
used curie (G1.13s, 2026-12-14). The lint parses curies, which
the kernel does not reduce, so these are `#guard`s, as in `Stress/AnnotationErrors.lean`. -/
#guard rat.taxonConsistent && mac.taxonConsistent && noMac.taxonConsistent && hum.taxonConsistent
  && noHum.taxonConsistent && hum1.taxonConsistent && mac1.taxonConsistent && hum1Low.taxonConsistent
#guard !misfiled.taxonConsistent
#guard Taxa.siblings Taxa.rat Taxa.human && Taxa.known macaque

/-! ## 6. Today's core: no attacks (encoding A's statements, read with `Statement.opinionAt`) -/

/-- Contested from 2018 to 2025; in 2026 no verdict. Three positive studies appear in 2026 and
disbelief falls under the 1/4 that `contested` needs. -/
theorem today_human :
    ownTimeline hum1 ys =
        [(1965, .unsupported), (1977, .unsupported), (1985, .unsupported), (1988, .unsupported),
        (1996, .unsupported), (1998, .unsupported), (1999, .unsupported), (2001, .unsupported),
        (2006, .unsupported), (2010, .unsupported), (2011, .unsupported), (2013, .unsupported),
        (2016, .unsupported), (2018, .contested), (2019, .contested), (2020, .contested), (2021, .contested),
        (2022, .contested), (2023, .contested), (2024, .contested), (2025, .contested), (2026, .unsupported)] := by
  decide +kernel

/-- 2013: 3/4 for. 2018: 1/2 for, 3/8 against. 2025: 11/16 for and exactly 1/4 against. 2026: 14/19
(0.737) for, 4/19 (0.211) against. -/
theorem today_human_nums :
    [2013, 2016, 2018, 2019, 2021, 2022, 2025, 2026].map (ownNums hum1) =
        [(3 / 4, 0), (3 / 5, 1 / 5), (1 / 2, 3 / 8), (3 / 5, 3 / 10), (7 / 11, 3 / 11), (9 / 14, 2 / 7),
        (11 / 16, 1 / 4), (14 / 19, 4 / 19)] := by
  decide +kernel

/-- The macaque claim is refuted from 1988, contested from 1999 to 2021, and has no verdict from 2022.
It is never established: the two thymidine studies never stop voting. -/
theorem today_macaque :
    ownTimeline mac1 ys =
        [(1965, .unsupported), (1977, .unsupported), (1985, .unsupported), (1988, .refuted), (1996, .refuted),
        (1998, .refuted), (1999, .contested), (2001, .contested), (2006, .contested), (2010, .contested),
        (2011, .contested), (2013, .contested), (2016, .contested), (2018, .contested), (2019, .contested),
        (2020, .contested), (2021, .contested), (2022, .unsupported), (2023, .unsupported),
        (2024, .unsupported), (2025, .unsupported), (2026, .unsupported)] := by
  decide +kernel

/-- 1988: 14/17 against. 1999: 14/31 each way. 2001: 21/38 for, 7/19 against. 2022: 44/61 for, 14/61
against. -/
theorem today_macaque_nums :
    [1988, 1999, 2001, 2011, 2022].map (ownNums mac1) =
        [(0, 14 / 17), (14 / 31, 14 / 31), (21 / 38, 7 / 19), (35 / 52, 7 / 26), (44 / 61, 14 / 61)] := by
  decide +kernel

/-- The rat claim: 7/10 in 1965, established from 1977, 7/8 from 1996. -/
theorem today_rat :
    ownTimeline rat [1965, 1977, 1985, 1996, 2026] =
        [(1965, .unsupported), (1977, .established), (1985, .established), (1996, .established),
        (2026, .established)]
      ∧ [1965, 1977, 1996].map (ownNums rat) = [(7 / 10, 0), (14 / 17, 0), (7 / 8, 0)] := by
  decide +kernel

/-- Today's `Rivalry` on the two-statement form gives the same verdicts as the one claim, because
each paper is entered once (program 03's rule). -/
theorem today_rivalry :
    (riv.asOf 2025).verdicts = [("human", .contested), ("none in human", .contested)]
      ∧ (riv.asOf 2026).verdicts = [("human", .unsupported), ("none in human", .unsupported)]
      ∧ (rivMac.asOf 1988).verdicts = [("macaque", .refuted), ("none in macaque", .established)]
      ∧ (rivMac.asOf 2001).verdicts = [("macaque", .contested), ("none in macaque", .contested)]
      ∧ (rivMac.asOf 2026).verdicts = [("macaque", .unsupported), ("none in macaque", .unsupported)] := by
  decide +kernel

/-- Leave one paper out. In 2025 each of the four negative studies, left out, loses `contested`. In 2026
no paper changes the verdict. -/
theorem today_one_paper :
    ((hum1.evidence.map (·.pmid)).filter fun p => humTodayWith (mute [p]) 2025 != .contested) =
        [27424496, 29513649, 29722804, 34798047]
      ∧ ((hum1.evidence.map (·.pmid)).filter fun p => humTodayWith (mute [p]) 2026 != .unsupported) = [] := by
  decide +kernel

/-- HOW MANY PAPERS. 2026, today's core, with none, one, two, three and all four of the late positive
studies left out: no verdict, no verdict, no verdict, contested (exactly on the floor), contested. With
the two 'low level' studies counted as negative: contested in 2025 and 2026. The macaque claim on
the first version's four positive papers: contested in every year. -/
theorem today_record :
    ([[], [35750757], [35750757, 40957417], [35750757, 40957417, 42034060], late].map fun l =>
        (humTodayWith (mute l) 2026, ownNums (mapS (mute l) hum1) 2026)) =
        [(.unsupported, 14 / 19, 4 / 19), (.unsupported, 13 / 18, 2 / 9), (.unsupported, 12 / 17, 4 / 17),
        (.contested, 11 / 16, 1 / 4), (.contested, 2 / 3, 4 / 15)]
      ∧ ([2025, 2026].map fun y => ((hum1Low.opinionAt y).verdict, ownNums hum1Low y)) =
          [(.contested, 11 / 18, 1 / 3), (.contested, 2 / 3, 2 / 7)]
      ∧ [1999, 2021, 2022, 2026].map (macTodayWith (mute lateMac)) =
          [.contested, .contested, .contested, .contested] := by
  decide +kernel

/-! ## 7. Encoding A: one claim, with the attacks -/

/-- Contested from 2018 to 2025, no verdict in 2026, unsupported before 2018: the same verdicts as
today's core in every year. -/
theorem A_human :
    wA.timeline hum1 ys =
        [(1965, .unsupported), (1977, .unsupported), (1985, .unsupported), (1988, .unsupported),
        (1996, .unsupported), (1998, .unsupported), (1999, .unsupported), (2001, .unsupported),
        (2006, .unsupported), (2010, .unsupported), (2011, .unsupported), (2013, .unsupported),
        (2016, .unsupported), (2018, .contested), (2019, .contested), (2020, .contested), (2021, .contested),
        (2022, .contested), (2023, .contested), (2024, .contested), (2025, .contested), (2026, .unsupported)] := by
  decide +kernel

/-- Belief and disbelief by year, 2018 to 2026: 0.362, 0.531, 0.534, 0.526, 0.578, 0.556, 0.552, 0.638,
0.727 for; 0.458, 0.336, 0.332, 0.344, 0.316, 0.326, 0.329, 0.265, 0.200 against. -/
theorem A_human_nums :
    [2018, 2019, 2020, 2021, 2022, 2023, 2024, 2025, 2026].map (wA.numsAt · hum1) =
        [(43277 / 119545, 54714 / 119545), (86385 / 162653, 54714 / 162653),
        (578115 / 1082147, 359786 / 1082147), (3660501 / 6956605, 2390836 / 6956605),
        (626538627 / 1083466847, 341959184 / 1083466847), (810467775 / 1457537093, 474615764 / 1457537093),
        (1592193291 / 2886331927, 949231528 / 2886331927), (2282007507 / 3576146143, 949231528 / 3576146143),
        (3453175599 / 4747314235, 949231528 / 4747314235)] := by
  decide +kernel

/-- The strength of every attack in 2018, 2021 and 2026. The fixation attack `u1` is cut from 3/4 to
3/10 by the positive-controls answer `k2`, and to 7/32 from 2021. The birth-dating attack on Spalding 2013,
`u4b`, is 3/4 from 2021 and falls to 3/10 in 2026, when it is answered (`k5`). -/
theorem A_strengths :
    wA.strengths 2018 =
        [("h0", 0), ("u1", 3 / 10), ("k2", 3 / 5), ("u3", 204 / 625), ("k3", 57 / 125), ("k4", 6 / 25),
        ("k6", 3 / 5), ("u4a", 3 / 5), ("u4b", 3 / 5), ("k5", 0), ("u5", 0), ("u6a", 0), ("u6b", 0), ("k1a", 0),
        ("k1b", 0), ("u2a", 0), ("u2b", 0), ("u7", 0), ("x1", 3 / 4), ("x2", 3 / 4)]
      ∧ wA.strengths 2021 =
          [("h0", 0), ("u1", 7 / 32), ("k2", 3 / 4), ("u3", 204 / 625), ("k3", 57 / 125), ("k4", 6 / 25),
          ("k6", 3 / 5), ("u4a", 3 / 4), ("u4b", 3 / 4), ("k5", 0), ("u5", 3 / 5), ("u6a", 0), ("u6b", 0),
          ("k1a", 0), ("k1b", 0), ("u2a", 0), ("u2b", 0), ("u7", 0), ("x1", 3 / 4), ("x2", 3 / 4)]
      ∧ wA.strengths 2026 =
          [("h0", 0), ("u1", 7 / 32), ("k2", 3 / 4), ("u3", 204 / 625), ("k3", 57 / 125), ("k4", 6 / 25),
          ("k6", 3 / 5), ("u4a", 3 / 4), ("u4b", 3 / 10), ("k5", 3 / 5), ("u5", 5 / 7), ("u6a", 6 / 25),
          ("u6b", 6 / 25), ("k1a", 3 / 5), ("k1b", 3 / 5), ("u2a", 3 / 5), ("u2b", 3 / 5), ("u7", 1 / 2),
          ("x1", 3 / 4), ("x2", 3 / 4)] := by
  decide +kernel

/-- Per item in 2018 and in 2026: PMID, original weight, effective weight, undercut by. -/
theorem A_items :
    wA.itemTable 2018 hum1 =
        [(9809557, 1 / 2, 1 / 5, ["u4a"]), (20126454, 1 / 2, 1 / 2, []), (23746839, 1 / 2, 1 / 5, ["u4b"]),
        (29625071, 1 / 2, 421 / 1250, ["u3"]), (27424496, 1 / 2, 1 / 2, []), (29513649, 1 / 2, 7 / 20, ["u1"]),
        (29722804, 1 / 2, 1 / 2, [])]
      ∧ wA.itemTable 2026 hum1 =
          [(9809557, 1 / 2, 1 / 8, ["u4a"]), (20126454, 1 / 2, 1 / 2, []), (23746839, 1 / 2, 7 / 20, ["u4b"]),
          (29625071, 1 / 2, 421 / 1250, ["u3"]), (30911133, 1 / 2, 1 / 7, ["u5"]), (31130513, 1 / 2, 1 / 2, []),
          (34672693, 1 / 2, 361 / 1250, ["u6a", "u6b"]), (35794479, 1 / 2, 1 / 2, []), (35750757, 1 / 2, 1 / 5,
          ["u2b"]), (40608919, 1 / 2, 1 / 2, []), (40957417, 1 / 2, 1 / 2, []), (41741649, 1 / 2, 1 / 2, []),
          (42034060, 1 / 2, 1 / 2, []), (42629468, 1 / 2, 1 / 2, []), (27424496, 1 / 2, 1 / 2, []),
          (29513649, 1 / 2, 25 / 64, ["u1"]), (29722804, 1 / 2, 1 / 2, []), (34798047, 1 / 2, 1 / 10, ["u2a",
          "u7"])] := by
  decide +kernel

/-- NO WINNER, in any year: the human claim is never established and never refuted. -/
theorem A_no_winner (year : Nat) :
    (wA.opinionAt year hum1).verdict ≠ .established ∧ (wA.opinionAt year hum1).verdict ≠ .refuted :=
  World.forall_opinionAt wA (P := fun o => o.verdict ≠ .established ∧ o.verdict ≠ .refuted)
    (by decide +kernel) year

/-- DIRECTIONS, 2018, one attack at a time on the un-attacked claim (1/2 for, 3/8 against):
the delay-and-fixation attack on Sorrells raises belief (14/25); the positive-controls answer takes
part of that back (26/49); the misidentification attack on Boldrini lowers belief (13/29); the
birth-dating remark lowers it most (5/13). -/
theorem A_directions_2018 :
    [[], ["u1"], ["u1", "k2"], ["u3"], ["u4a", "u4b"]].map (fun ids => (only wA ids).numsAt 2018 hum1) =
        [(1 / 2, 3 / 8), (14 / 25, 3 / 10), (26 / 49, 33 / 98), (13 / 29, 12 / 29), (5 / 13, 6 / 13)] := by
  decide +kernel

/-- SIGN LAYER, FOUR DEEP, on two letters printed side by side (Paredes 2018, Tartt 2018). Weight of
Boldrini 2018: 1/2 un-attacked; 1/5 after the misidentification attack; 19/50 after Tartt's reply;
34/125 after Paredes on the neurofilament; 421/1250 after Tartt on the neurofilament. Down, up, down,
up, and never above 1/2. Belief in the claim follows: 1/2, 0.448, 0.475, 0.458, 0.467. Where the
curator stops reading the two letters decides the number. -/
theorem A_four_deep :
    [[], ["u3"], ["u3", "k3"], ["u3", "k3", "k4"], ["u3", "k3", "k4", "k6"]].map
        (fun ids => itemWeight (only wA ids) 2018 hum1 29625071) =
        [[1 / 2], [1 / 5], [19 / 50], [34 / 125], [421 / 1250]]
      ∧ [[], ["u3"], ["u3", "k3"], ["u3", "k3", "k4"], ["u3", "k3", "k4", "k6"]].map
        (fun ids => ((only wA ids).numsAt 2018 hum1).1) =
          [1 / 2, 13 / 29, 28 / 59, 307 / 671, 727 / 1556] := by
  decide +kernel

/-- DIRECTIONS, 2021. 'DCX is not specific' alone lowers belief from 7/11 to 25/41. The weight of
Sorrells 2018 under the fixation attack alone is 1/8, 1/13, 1/16 (2018, 2020, 2021: the attack grows); with
the positive-controls answer it is 7/20, 43/130, 25/64. Never above 1/2. Eriksson 1998 and Spalding
2013 weigh 1/5 until 2020 and 1/8 from 2021 (Sorrells 2021 renews the birth-dating attack); Spalding
2013 goes back up to 7/20 in 2026, when the carbon-14 argument is answered. -/
theorem A_directions_2021 :
    [[], ["u5"]].map (fun ids => (only wA ids).numsAt 2021 hum1) = [(7 / 11, 3 / 11), (25 / 41, 12 / 41)]
      ∧ [2018, 2020, 2021].map (fun y => itemWeight (only wA ["u1"]) y hum1 29513649) =
          [[1 / 8], [1 / 13], [1 / 16]]
      ∧ [2018, 2020, 2021].map (fun y => itemWeight (only wA ["u1", "k2"]) y hum1 29513649) =
          [[7 / 20], [43 / 130], [25 / 64]]
      ∧ [2020, 2021, 2025, 2026].map (fun y => (itemWeight wA y hum1 9809557, itemWeight wA y hum1 23746839)) =
          [([1 / 5], [1 / 5]), ([1 / 8], [1 / 8]), ([1 / 8], [1 / 8]), ([1 / 8], [7 / 20])] := by
  decide +kernel

/-- SIGN LAYER on a real exchange (Science, 2022). Terreros-Roncal 2021 weighs 1/2. The two
comments alone leave 2/25. The two responses bring it back to 361/1250: more than 2/25, less than
1/2. Belief in the claim: 9/14, 186/301, 7473/11918. -/
theorem A_comment_and_response :
    [[], ["u6a", "u6b"], ["u6a", "u6b", "k1a", "k1b"]].map
        (fun ids => itemWeight (only wA ids) 2022 hum1 34672693) =
        [[1 / 2], [2 / 25], [361 / 1250]]
      ∧ [[], ["u6a", "u6b"], ["u6a", "u6b", "k1a", "k1b"]].map (fun ids => (only wA ids).numsAt 2022 hum1) =
          [(9 / 14, 2 / 7), (186 / 301, 92 / 301), (7473 / 11918, 1778 / 5959)]
      ∧ itemWeight wA 2021 hum1 34672693 = [1 / 2] := by
  decide +kernel

/-- ONE CRITIQUE, TWO AIMS (Tosoni 2023), in 2023. Aimed at Franjic 2022 alone it raises belief
(36/53); at Wang 2022 alone it lowers it (33/53); at both, 33/50 for and 13/50 against, from 9/14 and
2/7. Wang's own inflammation argument against Franjic 2022, alone: 27/40; with Tosoni's: 81/118. -/
theorem A_both_camps :
    [[], ["u2a"], ["u2b"], ["u2a", "u2b"], ["u7"], ["u2a", "u7"]].map
        (fun ids => (only wA ids).numsAt 2023 hum1) =
        [(9 / 14, 2 / 7), (36 / 53, 13 / 53), (33 / 53, 16 / 53), (33 / 50, 13 / 50), (27 / 40, 1 / 4),
        (81 / 118, 14 / 59)] := by
  decide +kernel

/-- ABOVE ITS OWN EVIDENCE. With only the three undercuts of negative studies, belief in 2026 is
0.815, above the 14/19 the claim's own evidence gives. This is what `notes` warns of. The ceiling that
still holds is the support alone, 14/15 (`World.opinionAtN_belief_le_unopposed`). -/
theorem A_above_own :
    (only wA ["u1", "u2a", "u7"]).numsAt 2026 hum1 = (630 / 773, 98 / 773) ∧ ownNums hum1 2026 = (14 / 19, 4 / 19)
      ∧ unopposed (hum1.opinionAt 2026) = 14 / 15 := by
  decide +kernel

theorem A_ceiling (n y : Nat) : (wA.opinionAtN n y hum1).belief ≤ unopposed (hum1.opinionAt y) :=
  World.opinionAtN_belief_le_unopposed wA n y hum1

/-- Four rounds give the default numbers: the human claim in 2018, 2022, 2025 and 2026, the macaque
claim in 1999 and 2026. -/
theorem A_four_rounds :
    [2018, 2022, 2025, 2026].map (numsAtN wA rounds · hum1) = [2018, 2022, 2025, 2026].map (wA.numsAt · hum1)
      ∧ [1999, 2026].map (numsAtN wA rounds · mac1) = [1999, 2026].map (wA.numsAt · mac1) := by
  decide +kernel

/-! Four rounds give the default verdict in every variant the probes below use. Evaluated on every
run, not kernel-checked. -/
#guard humanPapers.all fun p => [2025, 2026].all fun y =>
  humWith (mute [p]) y == (mapW (mute [p]) wA).verdictAt y (mapS (mute [p]) hum1)
#guard (wA.attacks.map (·.id)).all fun id => [2022, 2025, 2026].all fun y =>
  humWithout id y == (without wA [id]).verdictAt y hum1
#guard humanPapers.all fun p => [2025, 2026].all fun y => [stepUp, stepDown].all fun g =>
  humWith (rekind g p) y == (mapW (rekind g p) wA).verdictAt y (mapS (rekind g p) hum1)

/-- LEAVE ONE OUT. 2022: no single attack changes the verdict. 2025: five of the twenty do (without
any one of them the claim is no longer contested), and five of the 33 papers do. 2026: nothing changes the
verdict, which is no verdict. -/
theorem A_leave_one_out :
    ((wA.attacks.map (·.id)).filter fun id => humWithout id 2022 != .contested) = []
      ∧ ((wA.attacks.map (·.id)).filter fun id => humWithout id 2025 != .contested) =
          ["k2", "u4a", "u4b", "u5", "u2b"]
      ∧ ((wA.attacks.map (·.id)).filter fun id => humWithout id 2026 != .unsupported) = []
      ∧ (humanPapers.filter fun p => humWith (mute [p]) 2025 != .contested) =
          [27424496, 29513649, 29722804, 30526879, 33762407]
      ∧ (humanPapers.filter fun p => humWith (mute [p]) 2026 != .unsupported) = [] := by
  decide_each

/-- ONE KIND, ONE STEP. Of the 33 papers of the human debate, none changes the 2025 verdict when its
kind goes one step up; three do when it goes one step down (the negative studies Dennis 2016, Sorrells
2018, Cipriani 2018). None changes the 2026 verdict either way. A whole class moved one step (every
review to observational, every review to mechanistic, every observational study to review) changes
no verdict in 2018, 2022, 2025 or 2026. -/
theorem A_kinds :
    humanPapers.length = 33
      ∧ (humanPapers.filter fun p => humWith (rekind stepUp p) 2025 != .contested) = []
      ∧ (humanPapers.filter fun p => humWith (rekind stepDown p) 2025 != .contested) =
          [27424496, 29513649, 29722804]
      ∧ (humanPapers.filter fun p =>
          humWith (rekind stepUp p) 2026 != .unsupported || humWith (rekind stepDown p) 2026 != .unsupported) =
          []
      ∧ ([2018, 2022, 2025, 2026].map fun y => (humWith (reclass .review .observational) y,
          humWith (reclass .review .mechanistic) y, humWith (reclass .observational .review) y)) =
          [(.contested, .contested, .contested), (.contested, .contested, .contested),
          (.contested, .contested, .contested), (.unsupported, .unsupported, .unsupported)] := by
  decide_each

/-- HOW MANY PAPERS, with the attacks. 2026, with none, one, two, three and all four of the late
positive studies left out: no verdict four times (disbelief 0.200, 0.212, 0.228, 0.248), then
contested (0.635 for, 0.271 against) on the first version's sample. With the two 'low level' studies
counted as negative: contested in 2025 and in 2026 (0.635, 0.301). -/
theorem A_record :
    ([[], [35750757], [35750757, 40957417], [35750757, 40957417, 42034060], late].map fun l =>
        (humWith (mute l) 2026, humNumsWith (mute l) 2026)) =
        [(.unsupported, 3453175599 / 4747314235, 949231528 / 4747314235),
        (.unsupported, 1122316274 / 1569663741, 332378431 / 1569663741),
        (.unsupported, 1007347238 / 1454694705, 332378431 / 1454694705),
        (.unsupported, 892378202 / 1339725669, 332378431 / 1339725669),
        (.contested, 777409166 / 1224756633, 8106791 / 29872113)]
      ∧ ([2025, 2026].map fun y => (wALow.verdictAt y hum1Low, wALow.numsAt y hum1Low)) =
          [(.contested, 2282007507 / 4265960359, 1639045744 / 4265960359),
          (.contested, 3453175599 / 5437128451, 1639045744 / 5437128451)] := by
  decide +kernel

/-- Rakic's conjecture about humans weighs nothing: with or without it, every year is the same. -/
theorem A_conjecture_idle :
    ys.all (fun y => wA.numsAt y hum1 == (without wA ["h0"]).numsAt y hum1) = true := by
  decide +kernel

/-- TIMING. Before 2018, the year of the first commentary, the human claim is as today's core has it. -/
theorem A_before_2018 (y : Nat) (h : y < 2018) :
    (without wA ["h0"]).opinionAt y hum1 = hum1.opinionAt y :=
  World.opinionAt_before _ y hum1 fun a ha hs e he =>
    lt_of_lt_of_le h
      ((by decide +kernel : ∀ a ∈ (without wA ["h0"]).attacks, a.aimsAt hum1 = true →
          ∀ e ∈ a.stmt.evidence, 2018 ≤ e.year) a ha hs e he)

/-- A METHOD, NOT A PAPER (inferred targets, not on the record). 'DCX is not specific' aimed at all
five studies that count DCX cells: 2024 belief falls from 0.552 to 0.373, still contested. 'Long
fixation hides the markers' aimed at all three negative staining studies: 0.710 in 2024 with no
verdict, and established in 2026 (0.842). -/
theorem A_broad :
    wABroad.timeline hum1 [2021, 2024, 2025, 2026] =
        [(2021, .contested), (2024, .contested), (2025, .contested), (2026, .unsupported)]
      ∧ [2024, 2026].map (wABroad.numsAt · hum1) =
          [(1074613969 / 2881009413, 1324964312 / 2881009413),
          (3672225901 / 5478621345, 1324964312 / 5478621345)]
      ∧ wABroadFix.timeline hum1 [2021, 2024, 2025, 2026] =
          [(2021, .unsupported), (2024, .unsupported), (2025, .unsupported), (2026, .established)]
      ∧ [2024, 2026].map (wABroadFix.numsAt · hum1) =
          [(7960966455 / 11212526627, 1527024632 / 11212526627),
          (17265877995 / 20517438167, 1527024632 / 20517438167)] := by
  decide +kernel

/-- THE MACAQUE LIMIT FALLS. Gould 1999 and Kornack and Rakic 1999 say why the thymidine studies
could have missed new neurons. That undercut, strength 3/4, takes each thymidine study from 7/10 to
7/40. The claim is refuted in 1988, has no verdict in 1999 (0.766 for, 0.070 against) and is
established from 2001 (0.831; 0.911 from 2022). Today's core says contested (`today_macaque`). -/
theorem A_macaque :
    wA.timeline mac1 [1988, 1999, 2001, 2011, 2022, 2026] =
        [(1988, .refuted), (1999, .unsupported), (2001, .established), (2011, .established),
        (2022, .established), (2026, .established)]
      ∧ [1999, 2001, 2026].map (wA.numsAt · mac1) =
          [(154 / 201, 14 / 201), (231 / 278, 7 / 139), (484 / 531, 14 / 531)]
      ∧ wA.itemTable 1999 mac1 =
          [(10220454, 7 / 10, 7 / 10, []), (10318959, 7 / 10, 7 / 10, []), (3975601, 7 / 10, 7 / 40, ["x1"]),
          (3411351, 7 / 10, 7 / 40, ["x2"])] := by
  decide +kernel

/-- TIMING. Before 1999 the macaque claim is as today's core has it: Rakic's limit stands. -/
theorem A_macaque_before (y : Nat) (h : y < 1999) : wA.opinionAt y mac1 = mac1.opinionAt y :=
  World.opinionAt_before _ y mac1 fun a ha hs e he =>
    lt_of_lt_of_le h
      ((by decide +kernel : ∀ a ∈ wA.attacks, a.aimsAt mac1 = true → ∀ e ∈ a.stmt.evidence, 1999 ≤ e.year)
        a ha hs e he)

/-- PROBES on the macaque. The two arguments entered as observational, review or mechanistic: no
verdict in 1999, established in 2001 and 2026, each time. With one of the two 1999 papers left out of
the attack: established from 2006. With one of the two undercuts left out: contested in 1999,
established only from 2022. On the first version's four positive papers: established from 2022.
The small world `wMac` gives the numbers of `wA`. -/
theorem A_macaque_probes :
    ([EvidenceKind.observational, .review, .mechanistic].map fun k =>
        [1999, 2001, 2026].map ((wMac (thymidineMissedAs k)).verdictAt · mac1)) =
        [[.unsupported, .established, .established], [.unsupported, .established, .established],
        [.unsupported, .established, .established]]
      ∧ ([[10220454], [10318959]].map fun l =>
        [1999, 2001, 2006, 2026].map ((wMac (mapS (mute l) thymidineMissed)).verdictAt · mac1)) =
          [[.unsupported, .unsupported, .established, .established],
          [.unsupported, .unsupported, .established, .established]]
      ∧ (["x1", "x2"].map fun id => (without wA [id]).timeline mac1 [1999, 2001, 2006, 2011, 2022]) =
          [[(1999, .contested), (2001, .unsupported), (2006, .unsupported), (2011, .unsupported),
          (2022, .established)], [(1999, .contested), (2001, .unsupported), (2006, .unsupported),
          (2011, .unsupported), (2022, .established)]]
      ∧ ([1999, 2021, 2022, 2026].map fun y => (macWith (mute lateMac) y, macNumsWith (mute lateMac) y)) =
          [(.unsupported, 154 / 201, 14 / 201), (.unsupported, 154 / 201, 14 / 201),
          (.established, 220 / 267, 14 / 267), (.established, 220 / 267, 14 / 267)]
      ∧ [1999, 2001, 2026].map ((wMac thymidineMissed).numsAt · mac1) = [1999, 2001, 2026].map (wA.numsAt · mac1) := by
  decide +kernel

/-! ## 8. Encoding C: a `Rivalry` read over effective opinions, undercuts as attacks -/

/-- C gives each claim exactly A's numbers, in every year, and gives the rival the mirror image. -/
theorem C_equals_A :
    ys.all (fun y => rivalNums wC y riv ==
        [("human", (wA.numsAt y hum1).1, (wA.numsAt y hum1).2),
          ("none in human", (wA.numsAt y hum1).2, (wA.numsAt y hum1).1)]) = true
      ∧ ys.all (fun y => rivalNums wC y rivMac ==
        [("macaque", (wA.numsAt y mac1).1, (wA.numsAt y mac1).2),
          ("none in macaque", (wA.numsAt y mac1).2, (wA.numsAt y mac1).1)]) = true := by
  decide +kernel

/-- The rivalries read over effective opinions. Human: both rivals contested from 2018 to 2025, no
verdict in 2026. Macaque: 'none' established in 1988; no verdict in 1999; from 2001 'occurs' is
established and 'none' refuted. -/
theorem C_rivals :
    [2013, 2018, 2022, 2025, 2026].map (fun y => wC.rivalVerdictsAt y riv) =
        [[("human", .unsupported), ("none in human", .unsupported)], [("human", .contested),
        ("none in human", .contested)], [("human", .contested), ("none in human", .contested)],
        [("human", .contested), ("none in human", .contested)], [("human", .unsupported),
        ("none in human", .unsupported)]]
      ∧ [1988, 1999, 2001, 2026].map (fun y => wC.rivalVerdictsAt y rivMac) =
          [[("macaque", .refuted), ("none in macaque", .established)], [("macaque", .unsupported),
          ("none in macaque", .unsupported)], [("macaque", .established), ("none in macaque", .refuted)],
          [("macaque", .established), ("none in macaque", .refuted)]] := by
  decide +kernel

/-- Each camp's own statement in 2026 after the undercuts, before the rivalry is read: 0.909 for
'occurs' (own evidence 14/15), 0.733 for 'none' (own evidence 4/5). Macaque: 'occurs' keeps its own
evidence; 'none' falls from 14/17 to 14/47. -/
theorem C_camps :
    wC.numsAt 2026 hum = (1151058533 / 1266027569, 0) ∧ wC.numsAt 2026 noHum = (322 / 439, 0)
      ∧ ownNums hum 2026 = (14 / 15, 0) ∧ ownNums noHum 2026 = (4 / 5, 0)
      ∧ [1999, 2026].map (fun y => (wC.numsAt y mac, wC.numsAt y noMac)) =
          [((14 / 17, 0), 14 / 47, 0), ((44 / 47, 0), 14 / 47, 0)] := by
  decide +kernel

/-- NEVER ABOVE, every year: in C every undercut hits a supporting item, so no camp's statement
ever exceeds what its own papers give. -/
theorem C_never_above (y : Nat) :
    (wC.opinionAt y hum).belief ≤ (hum.opinionAt y).belief
      ∧ (wC.opinionAt y noHum).belief ≤ (noHum.opinionAt y).belief
      ∧ (wC.opinionAt y mac).belief ≤ (mac.opinionAt y).belief
      ∧ (wC.opinionAt y noMac).belief ≤ (noMac.opinionAt y).belief :=
  ⟨World.opinionAt_belief_le wC y hum (by decide +kernel),
    World.opinionAt_belief_le wC y noHum (by decide +kernel),
    World.opinionAt_belief_le wC y mac (by decide +kernel),
    World.opinionAt_belief_le wC y noMac (by decide +kernel)⟩

/-- REINSTATEMENT, every year and depth: Tartt's reply, Tartt's second answer, the two Science
responses and the carbon-14 defence never lower the human statement, and the positive-controls answer
never lowers 'none'. In A the check `defends` says no, because A undercuts refuting items. -/
theorem C_reinstated (n y : Nat) :
    ((without wC ["k3", "k4", "k6"]).opinionAtN n y hum).belief
        ≤ (((without wC ["k3", "k4", "k6"]).add (.counter "k3" tarttReply "u3")).opinionAtN n y hum).belief
      ∧ ((without wC ["k6"]).opinionAtN n y hum).belief
        ≤ (((without wC ["k6"]).add (.counter "k6" nfNotMature "k4")).opinionAtN n y hum).belief
      ∧ ((without wC ["k1a"]).opinionAtN n y hum).belief
        ≤ (((without wC ["k1a"]).add (.counter "k1a" responseAB "u6a")).opinionAtN n y hum).belief
      ∧ ((without wC ["k1b"]).opinionAtN n y hum).belief
        ≤ (((without wC ["k1b"]).add (.counter "k1b" responseADR "u6b")).opinionAtN n y hum).belief
      ∧ ((without wC ["k5"]).opinionAtN n y hum).belief
        ≤ (((without wC ["k5"]).add (.counter "k5" c14Defence "u4b")).opinionAtN n y hum).belief
      ∧ ((without wC ["k2"]).opinionAtN n y noHum).belief
        ≤ (((without wC ["k2"]).add (.counter "k2" positiveControls "u1")).opinionAtN n y noHum).belief :=
  ⟨World.reinstate_of_defends _ _ hum (by decide +kernel) n y,
    World.reinstate_of_defends _ _ hum (by decide +kernel) n y,
    World.reinstate_of_defends _ _ hum (by decide +kernel) n y,
    World.reinstate_of_defends _ _ hum (by decide +kernel) n y,
    World.reinstate_of_defends _ _ hum (by decide +kernel) n y,
    World.reinstate_of_defends _ _ noHum (by decide +kernel) n y⟩

/-- Which side each attack is on: true works against the statement, false for it. Paredes's answer
on the neurofilament (`k4`) is against the human statement, so `defends` says no for it. -/
theorem C_sides :
    wC.sideTable hum =
        [("h0", true), ("u3", true), ("u4a", true), ("u4b", true), ("u5", true), ("u6a", true), ("u6b", true),
        ("u2b", true), ("k3", false), ("k5", false), ("k1a", false), ("k1b", false), ("k4", true),
        ("k6", false)]
      ∧ wC.sideTable noHum = [("u1", true), ("u2a", true), ("u7", true), ("k2", false)]
      ∧ wC.sidesOK hum = true ∧ wC.sidesOK noHum = true
      ∧ (without wC ["k4"]).defends (.counter "k4" nfMature "k3") hum = false := by
  decide +kernel

/-- In A the reinstatement check says no. -/
theorem A_no_guarantee :
    (without wA ["k3", "k4", "k6"]).defends (.counter "k3" tarttReply "u3") hum1 = false := by
  decide +kernel

/-! ## 9. Encoding B: the two camps contradict each other as attacks (a cycle) -/

/-- B declares a winner: the human claim is contested in 2018, has no verdict in 2022, and is
established in 2025 and 2026. 'None' is contested in 2022 and 2025. -/
theorem B_human :
    wB.timeline hum [2018, 2022, 2025, 2026] =
        [(2018, .contested), (2022, .unsupported), (2025, .established), (2026, .established)]
      ∧ wB.timeline noHum [2018, 2022, 2025, 2026] =
          [(2018, .unsupported), (2022, .contested), (2025, .contested), (2026, .unsupported)] := by
  decide_each [World.timeline]

/-- The macaque in B: refuted in 1988, established from 1999; 'none' refuted from 2001. -/
theorem B_macaque :
    wBm.timeline mac [1988, 1999, 2001, 2026] =
        [(1988, .refuted), (1999, .established), (2001, .established), (2026, .established)]
      ∧ wBm.timeline noMac [1988, 1999, 2001, 2026] =
          [(1988, .established), (1999, .unsupported), (2001, .refuted), (2026, .refuted)] := by
  decide +kernel

/-- THE CYCLE'S INTERVAL, first five decimals of the lower and upper bound. Human claim: 0.761 in
2022, 0.814 in 2025, 0.883 in 2026; 'none' in 2026: 0.243. Rounds 3 and 2 in 2025 give 0.743 to
0.850: wide enough to change the verdict. Macaque in 1999: 0.8108 to 0.8121 (five rounds). -/
theorem B_bracket :
    ([2022, 2025, 2026].map fun y => digits5 (wB.bracketAt y hum)) =
        [(76109, 76110), (81399, 81399), (88345, 88345)]
      ∧ digits5 (wB.bracketAt 2026 noHum) = (24285, 24285)
      ∧ digits5 (wB.bracketAt 2025 hum 1) = (74262, 85049)
      ∧ ([1999, 2026].map fun y => digits5 (wBm.bracketAt y mac)) = [(81084, 81214), (93437, 93451)] := by
  decide +kernel

/-- THE VERDICT DEPENDS ON THE ROUND. 2025: round 1 contested; rounds 3 and 5 no verdict; rounds 2,
4, 6, 7 and 21 established. 2026: round 1 contested, then established. -/
theorem B_rounds :
    [1, 2, 3, 4, 5, 6, 7, 21].map
        (fun n => ((wB.opinionAtN n 2025 hum).verdict, (wB.opinionAtN n 2025 noHum).verdict)) =
        [(.contested, .unsupported), (.established, .unsupported), (.unsupported, .contested),
        (.established, .contested), (.unsupported, .contested), (.established, .contested),
        (.established, .contested), (.established, .contested)]
      ∧ [1, 2, 3].map
        (fun n => ((wB.opinionAtN n 2026 hum).verdict, (wB.opinionAtN n 2026 noHum).verdict)) =
          [(.contested, .refuted), (.established, .contested), (.established, .unsupported)] := by
  decide +kernel

/-- THE LARGER CAMP WINS. With the two contradictions alone, no other attack, and 11 rounds, the human
claim is established from 2021 (between 0.8192 and 0.8197) while 'none' is still contested. Today's core, on the same papers, says
contested until 2025 (`today_human`, `today_rivalry`). -/
theorem B_contradictions_only :
    [2020, 2021, 2026].map (fun y =>
        (((only wB ["c1", "c2"]).opinionAtN 11 y hum).verdict, ((only wB ["c1", "c2"]).opinionAtN 11 y noHum).verdict)) =
        [(.unsupported, .contested), (.established, .contested), (.established, .contested)]
      ∧ digits5 ((only wB ["c1", "c2"]).bracketAt 2021 hum 5) = (81920, 81965) := by
  decide +kernel

/-- On the first version's sample (the four late positive studies left out) B has no verdict in 2025
and says established in 2026 (between 0.813 and 0.816, rounds 9 and 8). -/
theorem B_first_sample :
    ([2025, 2026].map fun y => ((mapW (mute late) wB).opinionAtN 9 y (mapS (mute late) hum)).verdict) =
        [.unsupported, .established]
      ∧ digits5 ((mapW (mute late) wB).bracketAt 2026 (mapS (mute late) hum) 4) = (81333, 81582) := by
  decide +kernel

/-- LEAVE ONE OUT, at 9 rounds for 2025 and 3 rounds for 2026 (an odd round is a lower bound,
`World.opinionAtN_between`). Only leaving out the contradiction by 'occurs' (`c2`) takes belief in the
human claim under 4/5. A fixed number of rounds is used because leaving an attack out changes the default number. -/
theorem B_leave_one_out :
    ((wB.attacks.map (·.id)).filter fun id => ((without wB [id]).opinionAtN 9 2025 hum).belief < 4 / 5) = ["c2"]
      ∧ ((wB.attacks.map (·.id)).filter fun id => ((without wB [id]).opinionAtN 3 2026 hum).belief < 4 / 5) =
          ["c2"] := by
  decide_each

/-- From round 6 on, at any depth, B has belief of at least 4/5 in the human claim in 2025
(`World.opinionAtN_between`). -/
theorem B_winner (m : Nat) (hm : 6 ≤ m) : 4 / 5 ≤ (wB.opinionAtN m 2025 hum).belief := by
  have e : 4 / 5 ≤ (wB.opinionAtN 7 2025 hum).belief := by decide +kernel
  have h := World.opinionAtN_between wB (by decide +kernel) 2025 (s := hum) (by decide +kernel) 3 m hm
  exact le_trans e h.1

/-! ## 10. The rat, and what never moves -/

/-- NO DECAY. No attack is aimed at the rat claim, so in every encoding, every year and every depth
it is exactly what its own papers give. Thirty years of neglect and Rakic's primate paper leave it alone. -/
theorem rat_untouched (n y : Nat) :
    wA.opinionAtN n y rat = rat.opinionAt y ∧ wB.opinionAtN n y rat = rat.opinionAt y
      ∧ wC.opinionAtN n y rat = rat.opinionAt y :=
  ⟨World.opinionAtN_of_not_aimed wA n y rat (by decide +kernel),
    World.opinionAtN_of_not_aimed wB n y rat (by decide +kernel),
    World.opinionAtN_of_not_aimed wC n y rat (by decide +kernel)⟩

/-- No human paper before 1998: the human claim is vacuous while the rat claim is established. -/
theorem human_before_1998 :
    ownNums hum1 1997 = (0, 0) ∧ wA.numsAt 1997 hum1 = (0, 0) ∧ wB.numsAt 1997 hum = (0, 0)
      ∧ wA.numsAt 1997 rat = (7 / 8, 0) := by
  decide +kernel

/-- YEAR RESOLUTION. Sorrells (7 March 2018), Boldrini (5 April 2018) and both letters (December
2018) share one year, so 'March 2018' cannot be asked. -/
theorem same_year :
    (hum1.evidence.filter (·.year == 2018)).map (·.pmid) = [29625071, 29513649, 29722804]
      ∧ ((pmdFix.evidence ++ misId.evidence ++ tarttReply.evidence).filter (·.year == 2018)).map (·.pmid) =
          [29681514, 30526880, 30526879, 30526880] := by
  decide +kernel

/-! ## 11. Tables: per item, original weight against effective weight, at the key years -/

#eval IO.println (wA.report 1999 mac1)
#eval IO.println (wA.report 2018 hum1)
#eval IO.println (wA.report 2022 hum1)
#eval IO.println (wA.report 2026 hum1)
#eval IO.println (wC.report 2026 noHum)
#eval IO.println (wB.report 2026 hum)

/-! ## 12. Axioms: the kernel's own three, nothing else -/

#print axioms A_no_winner
#print axioms C_reinstated
#print axioms B_winner
#print axioms B_leave_one_out
#print axioms A_kinds

end BioLean.Stress.Attack.Neurogenesis
