import BioLean.Proto.Attack

/-!
# Stress case for program 11 (attacks, not an end year): resveratrol, sirtuins and lifespan

Written by hand. Data: `data/stress/11/sirtuins/` (`record.tsv`, `attacks.tsv`, `cases.tsv`), written by
`scripts/stress/attack_sirtuins.py`. Check with `lake env lean BioLean/Stress/Attack/Sirtuins.lean`.
Nothing here is imported by `BioLean.lean`. It uses the prototype `BioLean/Proto/Attack.lean` as it is.

Every PMID, year and direction below was read from the Europe PMC record (abstract, or full text
where open) on 2026-11-14. Years are Europe PMC's `pubYear`. Two findings are second-hand and marked
so in `record.tsv`: the body of Viswanathan and Guarente 2011 (no abstract; the publisher's first
paragraph was read) and the low-copy line of Viswanathan 2005 (read in Burnett 2011 and Zhao 2019).

**Reviewed the same day by a second agent**, which re-read every record and changed the world:

* four papers added. Rizki 2011 answers Burnett on the low-copy worm line (the first version said
  nobody does). Mouchiroud 2013 is a third paper behind the worm reply. Bauer 2009 is a fly paper with
  genetically identical controls that Burnett does not test. Hoffmann 2013 is a third answering fly
  paper, from an independent laboratory;
* Pacholec 2010's resveratrol finding now sits among the resveratrol attackers;
* one attack added: Zhao 2019 on the low-copy line of Viswanathan 2005;
* section 8: one evidence kind moved one step, and four more variant worlds.

**How the papers are entered.**

* Each finding once. A paper that reports two findings about two things sits in two statements
  (Howitz 2003: an enzyme assay and a yeast lifespan; Burnett 2011: worms and flies; Pacholec 2010:
  SRT1720 and resveratrol). One exception: Zhao 2019's FUdR result bears on Tissenbaum 2001 directly
  and again through the reply. Both edges are in the paper; the second is worth 0.002 (`leave_one_out`).
* A paper that shows an earlier result was an artefact is an UNDERCUT of that result's item. Its own
  null result is not entered again as a refuting item: the control that shows the artefact is the
  null (rule U). Section 7 pins what the other choice gives.
* A paper that says "that criticism does not apply" is an attack on the attack (`.counter`). So is a
  paper that repeats the critic's experiment and gets the opposite result (Rizki 2011, Schmeisser 2013).
* A paper earlier than the criticism, which the criticism does not test, is a plain supporting item
  (Bauer 2009).
* A plain failed replication stays a refuting item, as in today's core.
* Kinds: enzyme assays `inVitro`, lifespan studies `mechanistic`, as programs 10a and 10b did.

**The chains.** Three deep, on real papers, in one place only:
Tissenbaum 2001 (item) <- Burnett 2011 (genetic background) <- Viswanathan and Guarente 2011 (a
smaller effect survives outcrossing) <- Zhao 2019 (that effect needs FUdR). Zhao 2019 also answers
Burnett (his outcrossed strains carried a suppressor), so one paper is on both sides.
The enzyme chain is two deep: Howitz 2003 <- Kaeberlein 2005, Borra 2005, Beher 2009, Pacholec 2010
<- Hubbard 2013, Lakshminarasimhan 2013. No paper was found that attacks Hubbard 2013's defence of the
human enzyme.

**What it shows** (every number below is a theorem):

* Howitz 2003 as evidence that resveratrol activates human SIRT1: weight 1/2 in 2003, 1/6 in 2005,
  1/8 in 2009, 1/10 in 2010, 2/5 from 2013. Never above 1/2, in any year (`never_above`).
* No disputed claim ever reads "contested", in any year (`never_contested`): an undercut removes
  support and adds no disbelief, and an answered attack loses its bite. The two enzyme claims and the
  worm claim read "unsupported" in every year from 2011. Today's core reads the enzyme claim
  "contested" today, as the reviews do.
* The fly claim reads "ESTABLISHED" from 2013 (0.804, bar 0.8), where the reviews say contested
  (`S15_fly_claim`). Burnett's null result counts for nothing, three answering papers hand the 2004
  paper back 91 percent of its weight, and Bauer 2009 stands beside it. It is on a knife edge: one
  attack left out, one paper's kind one step down, or Bauer 2009 entered as an answer, and it is
  "unsupported" (`single_attack_flips`, `kind_down`, `bauer_as_answer`).
* Today's core has its own wrong answer: the worm claim "established" at 0.808, six papers for and
  one against, with Zhao 2019 left out (`Core.sirW_by_year`).
* The third link exists and is nearly idle: Zhao 2019's attack on the reply moves the worm claim by
  0.002 (`leave_one_out`). Zhao's two direct attacks on the old papers move it from 0.75 to 0.31.
* All eight answering attacks pass `World.defends`, so none can lower its target (`answers_defend`).
  The paper on both sides is fine because its roles are separate attacks.
* How the answering papers are entered decides the answer: as counter-attacks the worm claim is
  "unsupported" (0.31); as new support, "established" (0.88); with Burnett entered twice, "contested"
  in 2011 only (section 7).
* A second FAIL: the authors' reply to Burnett concedes the artefact, yet as an attack on his attack
  it hands back 70 percent of what he took from the 2001 paper (`S12_burnett_2011`).

Sections: 1 entities, 2 papers, 3 statements, 4 the world, 5 pins for the cases, 6 today's core,
7 what goes wrong (leave one out, other encodings, a cycle), 8 added at review (kinds, more variants).
-/

namespace BioLean.Stress.Attack.Sirtuins
open BioLean BioLean.Proto.Attack

/-! ## 1. Entities (ids checked against OLS4 and UniProt, 2026-11-14) -/

def resveratrol : Entity .chemical := ⟨"CHEBI:27881", "resveratrol"⟩
def srt1720 : Entity .chemical := ⟨"CHEBI:183639", "SRT 1720"⟩
def stac : Entity .chemical := ⟨"BLN:sirtuin-activating-compound", "sirtuin-activating compound (no ChEBI class)"⟩
def fudr : Entity .chemical := ⟨"CHEBI:60761", "floxuridine"⟩
def sirt1 : Entity .protein := ⟨"PR:000014888", "NAD-dependent protein deacetylase sirtuin-1"⟩
def sir21 : Entity .protein := ⟨"UniProtKB:Q21921", "NAD-dependent protein deacetylase sir-2.1 (C. elegans)"⟩
def dSir2 : Entity .protein := ⟨"UniProtKB:Q9VK34", "NAD-dependent histone deacetylase sirtuin-1 (D. melanogaster)"⟩
def lifespan : Entity .phenotype := ⟨"PATO:0000050", "life span"⟩
def highFatDiet : Entity .phenotype := ⟨"EFO:0002757", "high fat diet"⟩
def yeast : Entity .taxon := ⟨"NCBITaxon:4932", "Saccharomyces cerevisiae"⟩
def worm : Entity .taxon := ⟨"NCBITaxon:6239", "Caenorhabditis elegans"⟩
def fly : Entity .taxon := ⟨"NCBITaxon:7227", "Drosophila melanogaster"⟩

def inTaxon (t : Entity .taxon) : Ctx := { taxon := some t }
/-- Human SIRT1: the organism is in the claim. -/
def sirt1H : Entity .protein := sirt1.inCtx (inTaxon Taxa.human)
def sir21W : Entity .protein := sir21.inCtx (inTaxon worm)
def dSir2F : Entity .protein := dSir2.inCtx (inTaxon fly)
/-- "Resveratrol extends lifespan" in a given organism and state. -/
def resvLife (c : Ctx) : Claim := .effect (resveratrol.inCtx c) .pos (.phenotype lifespan)

/-! ## 2. The papers: PMID and year once each -/

/-- A paper: PMID, Europe PMC publication year, short name. -/
structure Paper where
  pmid : Nat
  year : Nat
  name : String

/-- The paper as an item for the statement it sits in. -/
def Paper.pro (p : Paper) (kind : EvidenceKind) : Evidence := { pmid := p.pmid, year := p.year, kind, note := p.name }
/-- The paper as an item against the statement it sits in. -/
def Paper.con (p : Paper) (kind : EvidenceKind) : Evidence :=
  { pmid := p.pmid, year := p.year, kind, polarity := .refutes, note := p.name }
def st (id text : String) (c : Claim) (es : List Evidence) : Statement := { id, text, claim := c, evidence := es }

namespace P
def howitz03 : Paper := ⟨12939617, 2003, "Howitz 2003"⟩
def wood04 : Paper := ⟨15254550, 2004, "Wood 2004"⟩
def viswanathan05 : Paper := ⟨16256736, 2005, "Viswanathan 2005"⟩
def kaeberlein05 : Paper := ⟨15684413, 2005, "Kaeberlein 2005"⟩
def borra05 : Paper := ⟨15749705, 2005, "Borra 2005"⟩
def bass07 : Paper := ⟨17875315, 2007, "Bass 2007"⟩
def milne07 : Paper := ⟨18046409, 2007, "Milne 2007"⟩
def beher09 : Paper := ⟨19843076, 2009, "Beher 2009"⟩
def pacholec10 : Paper := ⟨20061378, 2010, "Pacholec 2010"⟩
def dai10 : Paper := ⟨20702418, 2010, "Dai 2010"⟩
def hubbard13 : Paper := ⟨23471411, 2013, "Hubbard 2013"⟩
def lakshmi13 : Paper := ⟨23524286, 2013, "Lakshminarasimhan 2013"⟩
def baur06 : Paper := ⟨17086191, 2006, "Baur 2006"⟩
def pearson08 : Paper := ⟨18599363, 2008, "Pearson 2008"⟩
def miller11 : Paper := ⟨20974732, 2011, "Miller 2011 (ITP)"⟩
def strong13 : Paper := ⟨22451473, 2013, "Strong 2013 (ITP)"⟩
def tissenbaum01 : Paper := ⟨11242085, 2001, "Tissenbaum and Guarente 2001"⟩
def rogina04 : Paper := ⟨15520384, 2004, "Rogina and Helfand 2004"⟩
def burnett11 : Paper := ⟨21938067, 2011, "Burnett 2011"⟩
def vg11 : Paper := ⟨21938026, 2011, "Viswanathan and Guarente 2011"⟩
def schmeisser13 : Paper := ⟨24077178, 2013, "Schmeisser 2013"⟩
def zhao19 : Paper := ⟨31704915, 2019, "Zhao 2019"⟩
def banerjee12 : Paper := ⟨23246004, 2012, "Banerjee 2012"⟩
def whitaker13 : Paper := ⟨24036492, 2013, "Whitaker 2013"⟩
-- added at review (2026-11-14): four papers the first version left out
def rizki11 : Paper := ⟨21909281, 2011, "Rizki 2011"⟩
def mouchiroud13 : Paper := ⟨23870130, 2013, "Mouchiroud 2013"⟩
def bauer09 : Paper := ⟨19851477, 2009, "Bauer 2009"⟩
def hoffmann13 : Paper := ⟨23765091, 2013, "Hoffmann 2013"⟩
end P

/-! ## 3. Statements -/

def cActH : Claim := .effect resveratrol .pos (.activity sirt1H)
def cActSRT : Claim := .effect srt1720 .pos (.activity sirt1H)
def cSirW : Claim := .effect sir21W .pos (.phenotype lifespan)
def cSirF : Claim := .effect dSir2F .pos (.phenotype lifespan)

/-! ### The claims in dispute -/

def actH := st "actH" "resveratrol directly activates human SIRT1"
  (.effect resveratrol .pos (.activity sirt1H)) [P.howitz03.pro .inVitro]
def actSRT := st "actSRT" "SRT1720 directly activates human SIRT1"
  (.effect srt1720 .pos (.activity sirt1H)) [P.milne07.pro .inVitro]
def lifeY := st "lifeY" "resveratrol extends replicative lifespan in S. cerevisiae" (resvLife (inTaxon yeast))
  [P.howitz03.pro .mechanistic, P.kaeberlein05.con .mechanistic]
/-- Bass 2007 on worms is mixed ("slight increases in lifespan in some trials but not others"). It is
read as a failure to replicate, following Brenner 2022. Section 7 leaves it out. -/
def lifeW := st "lifeW" "resveratrol extends lifespan in C. elegans" (resvLife (inTaxon worm))
  [P.wood04.pro .mechanistic, P.viswanathan05.pro .mechanistic, P.bass07.con .mechanistic]
def lifeF := st "lifeF" "resveratrol extends lifespan in D. melanogaster" (resvLife (inTaxon fly))
  [P.wood04.pro .mechanistic, P.bass07.con .mechanistic]
def lifeMhf := st "lifeMhf" "resveratrol extends lifespan in mice on a high-calorie diet"
  (resvLife { taxon := some Taxa.mouse, condition := some (.organism highFatDiet) }) [P.baur06.pro .mechanistic]
def lifeM := st "lifeM" "resveratrol extends lifespan in mice on a standard diet" (resvLife (inTaxon Taxa.mouse))
  [P.pearson08.con .mechanistic, P.miller11.con .mechanistic, P.strong13.con .mechanistic]
def sirW := st "sirW" "sir-2.1 over-expression extends lifespan in C. elegans"
  (.effect sir21W .pos (.phenotype lifespan)) [P.tissenbaum01.pro .mechanistic, P.viswanathan05.pro .mechanistic]
/-- Bauer 2009 (added at review) induced dSir2 in adult neurons with a drug-switched driver, so its
controls are genetically identical. It is earlier than Burnett 2011 and Burnett does not test it, so it
is a plain supporting item that nothing attacks. Section 7 pins the other choice (`bauer_as_answer`). -/
def sirF := st "sirF" "dSir2 over-expression extends lifespan in D. melanogaster"
  (.effect dSir2F .pos (.phenotype lifespan)) [P.rogina04.pro .mechanistic, P.bauer09.pro .mechanistic]

/-! ### The attacking statements

`Claim` cannot say "that result was an artefact", so each attacker carries the claim its own papers
establish. Five of the answering statements (`seqSel`, `nativeSRT`, `resid`, `residLow`, `induc`) carry
the very claim they defend, under another id. -/

def fluorRes := st "fluorRes" "resveratrol does not activate SIRT1 on substrates without a fluorophore"
  (.noEffect resveratrol (.activity sirt1H))
  [P.kaeberlein05.pro .inVitro, P.borra05.pro .inVitro, P.beher09.pro .inVitro, P.pacholec10.pro .inVitro]
def fluorSRT := st "fluorSRT" "SRT1720 does not activate SIRT1 on native substrates"
  (.noEffect srt1720 (.activity sirt1H)) [P.pacholec10.pro .inVitro]
def nativeSRT := st "nativeSRT" "SRT compounds speed SIRT1 on unlabelled peptides of natural amino acids"
  (.effect srt1720 .pos (.activity sirt1H)) [P.dai10.pro .inVitro]
def allo := st "allo" "sirtuin-activating compounds activate SIRT1 allosterically, through Glu230, on substrates with hydrophobic motifs"
  (.effect stac .pos (.activity sirt1H)) [P.hubbard13.pro .inVitro]
def seqSel := st "seqSel" "resveratrol stimulates SIRT1 on some natural acetylation sites"
  (.effect resveratrol .pos (.activity sirt1H)) [P.lakshmi13.pro .inVitro]
def bgW := st "bgW" "the longevity of sir-2.1 over-expressing worm lines is genetic background; outcrossing removes it"
  (.noEffect sir21W (.phenotype lifespan)) [P.burnett11.pro .mechanistic]
def bgF := st "bgF" "dSir2 over-expressing flies are not long-lived against the right transgenic controls"
  (.noEffect dSir2F (.phenotype lifespan)) [P.burnett11.pro .mechanistic]
def resid := st "resid" "after outcrossing, sir-2.1 transgenes still extend C. elegans lifespan, by less"
  (.effect sir21W .pos (.phenotype lifespan))
  [P.vg11.pro .mechanistic, P.schmeisser13.pro .mechanistic, P.mouchiroud13.pro .mechanistic]
/-- Rizki 2011 (added at review): the same experiment as Burnett's on the low-copy line, with the
opposite result. Published three weeks before Burnett 2011, from another laboratory. -/
def residLow := st "residLow" "after outcrossing, the low-copy sir-2.1 line still extends C. elegans lifespan, and the extension needs sir-2.1"
  (.effect sir21W .pos (.phenotype lifespan)) [P.rizki11.pro .mechanistic]
def zhao := st "zhao" "sir-2.1 over-expression extends C. elegans lifespan only with FUdR and only in a fln-2(+) background"
  (.effect (sir21.inCtx { taxon := some worm, condition := some (.environment fudr) }) .pos (.phenotype lifespan))
  [P.zhao19.pro .mechanistic]
def induc := st "induc" "dSir2 induced in adult flies extends lifespan against genetically identical controls"
  (.effect dSir2F .pos (.phenotype lifespan))
  [P.banerjee12.pro .mechanistic, P.hoffmann13.pro .mechanistic, P.whitaker13.pro .mechanistic]

/-! ## 4. The world -/

/-- First link: the result was an artefact. -/
def link1 : List Attack :=
  [.undercut "fluor>howitz" fluorRes "actH" 12939617,
   .undercut "fluor>milne" fluorSRT "actSRT" 18046409,
   .undercut "bg>tissenbaum" bgW "sirW" 11242085,
   .undercut "bg>viswanathan" bgW "sirW" 16256736,
   .undercut "bg>rogina" bgF "sirF" 15520384]

def cDai : Attack := .counter "dai>fluorSRT" nativeSRT "fluor>milne"
def cAlloRes : Attack := .counter "allo>fluorRes" allo "fluor>howitz"
def cAlloSRT : Attack := .counter "allo>fluorSRT" allo "fluor>milne"
def cSeq : Attack := .counter "seq>fluorRes" seqSel "fluor>howitz"
def cResid : Attack := .counter "resid>bgW" resid "bg>tissenbaum"
def cResidLow : Attack := .counter "rizki>bgWlow" residLow "bg>viswanathan"
def cInduc : Attack := .counter "induc>bgF" induc "bg>rogina"

/-- Second link: that criticism does not apply. -/
def link2 : List Attack := [cDai, cAlloRes, cAlloSRT, cSeq, cResid, cResidLow, cInduc]

/-- Zhao 2019, for the worm claim: Burnett's outcrossed strains carried fln-2(ot611), which hid the effect. -/
def zFln : Attack := .counter "zhao>bgW" zhao "bg>tissenbaum"
/-- Zhao 2019, against the reply: the surviving effect needs FUdR. The third link. -/
def zVG : Attack := .undercut "zhao>vg" zhao "resid" 21938026
/-- Zhao 2019, against the 2001 paper itself: it too was run with FUdR. -/
def zTiss : Attack := .undercut "zhao>tissenbaum" zhao "sirW" 11242085
/-- Zhao 2019, against the 2005 paper: the low-copy line is long-lived only with FUdR. Added at
review: the same finding as `zTiss`, and here Zhao tested the very strain. -/
def zVis : Attack := .undercut "zhao>viswanathan" zhao "sirW" 16256736

def link3 : List Attack := [zFln, zVG, zTiss, zVis]

def targets : List Statement := [actH, actSRT, lifeY, lifeW, lifeF, lifeMhf, lifeM, sirW, sirF]

/-- Nothing attacks anything. -/
def w0 : World where
  statements := targets
/-- First links only. -/
def w1 : World where
  statements := targets
  attacks := link1
/-- First and second links. -/
def w2 : World where
  statements := targets
  attacks := link1 ++ link2
/-- THE WORLD: all three links, 16 attacks. -/
def w : World where
  statements := targets
  attacks := link1 ++ link2 ++ link3

/-- The world with one attack left out. A counter aimed at the missing attack then picks out nothing
and is ignored by the evaluator. -/
def without (v : World) (id : String) : World := { v with attacks := v.attacks.filter (·.id != id) }



/-- The four claims that are attacked. The other five have only supporting and refuting items. -/
def disputed : List Statement := [actH, actSRT, sirW, sirF]

/-- The eight attacks that answer an attacker. -/
def answers : List Attack := link2 ++ [zFln]

abbrev V := Derivation.Verdict

-- Equality of a table of tables (year, then item rows) is decidable but past the default search size.
set_option synthInstance.maxSize 1024

/-! ## 5. Pins for the cases (`data/stress/11/sirtuins/cases.tsv`) -/

/-! ### The data is clean -/

/-- No dangling aim, no duplicate, nothing to note, no cycle: the default depth (17 rounds) is exact. -/
theorem clean : w.problems = [] ∧ w.notes = [] ∧ w.layered = true ∧ w.cycles = [] ∧
    w.sparesAttackers = true ∧ w.depth = 17 := by decide +kernel

theorem years : w.years = [2001, 2003, 2004, 2005, 2006, 2007, 2008, 2009, 2010, 2011, 2012, 2013, 2019] := by
  decide +kernel

/-- Every undercut hits a supporting item, so "never above" applies to every statement. -/
theorem spares_all : ∀ T ∈ targets, w.spares T = true := by decide +kernel

/-- NEVER ABOVE THE ORIGINAL, every statement, every year. -/
theorem never_above (T : Statement) (hT : T ∈ targets) (y : Nat) :
    (w.opinionAt y T).belief ≤ (T.opinionAt y).belief :=
  World.opinionAt_belief_le w y T (spares_all T hT)

/-- No cycle, so the bracket has equal ends. -/
theorem bracket_closed : disputed.map (fun T => w.bracketAt 2026 T) =
    [(2 / 5, 2 / 5), (7 / 16, 7 / 16), (42356430606 / 135875030303, 42356430606 / 135875030303),
     (3556 / 4423, 3556 / 4423)] := by
  decide +kernel

/-! ### S01 to S05: resveratrol and human SIRT1 -/

/-- S01. In 2004 nothing has been published against Howitz 2003, so nothing has changed. -/
theorem S01_unchallenged_2004 : w.opinionAt 2004 actH = actH.opinionAt 2004 :=
  World.opinionAt_before w 2004 actH (by decide +kernel)

/-- S02, S03. THE WEIGHT OF HOWITZ 2003 BY YEAR: original against effective. 1/2 until 2004; 1/6 once
Kaeberlein 2005 and Borra 2005 are out; 1/8 with Beher 2009; 1/10 with Pacholec 2010; 2/5 once Hubbard
2013 and Lakshminarasimhan 2013 answer. -/
theorem S02_S03_howitz_by_year : [2003, 2004, 2005, 2009, 2010, 2012, 2013, 2026].map (fun y => (y, w.itemTable y actH)) =
    [(2003, [(12939617, 1 / 2, 1 / 2, ["fluor>howitz"])]),
     (2004, [(12939617, 1 / 2, 1 / 2, ["fluor>howitz"])]),
     (2005, [(12939617, 1 / 2, 1 / 6, ["fluor>howitz"])]),
     (2009, [(12939617, 1 / 2, 1 / 8, ["fluor>howitz"])]),
     (2010, [(12939617, 1 / 2, 1 / 10, ["fluor>howitz"])]),
     (2012, [(12939617, 1 / 2, 1 / 10, ["fluor>howitz"])]),
     (2013, [(12939617, 1 / 2, 2 / 5, ["fluor>howitz"])]),
     (2026, [(12939617, 1 / 2, 2 / 5, ["fluor>howitz"])])] := by decide +kernel

/-- The strengths behind it: the artefact attack is 2/3, then 3/4, then 4/5, then 1/5 once it is
answered. Each answer has strength 1/2. -/
theorem S03_strengths : [2005, 2009, 2010, 2013].map (fun y => (w.strengths y).filter fun p =>
      p.1 == "fluor>howitz" || p.1 == "allo>fluorRes" || p.1 == "seq>fluorRes") =
    [[("fluor>howitz", 2 / 3), ("allo>fluorRes", 0), ("seq>fluorRes", 0)],
     [("fluor>howitz", 3 / 4), ("allo>fluorRes", 0), ("seq>fluorRes", 0)],
     [("fluor>howitz", 4 / 5), ("allo>fluorRes", 0), ("seq>fluorRes", 0)],
     [("fluor>howitz", 1 / 5), ("allo>fluorRes", 1 / 2), ("seq>fluorRes", 1 / 2)]] := by decide +kernel

/-- S04, S05. Belief and disbelief by year. Disbelief is 0 throughout: an undercut adds none. -/
theorem S04_S05_actH_nums : [2003, 2005, 2009, 2010, 2013, 2026].map (fun y => w.numsAt y actH) =
    [(1 / 2, 0), (1 / 6, 0), (1 / 8, 0), (1 / 10, 0), (2 / 5, 0), (2 / 5, 0)] := by decide +kernel

/-! ### S06: SRT1720 -/

/-- Milne 2007 by year. Pacholec 2010 and its answer Dai 2010 share a year, so the attack is never seen
unanswered: 1/4, not 1/2. The year filter cannot see the seven months between them. -/
theorem S06_milne_by_year : [2007, 2010, 2013, 2026].map (fun y => (y, w.itemTable y actSRT)) =
    [(2007, [(18046409, 1 / 2, 1 / 2, ["fluor>milne"])]),
     (2010, [(18046409, 1 / 2, 3 / 8, ["fluor>milne"])]),
     (2013, [(18046409, 1 / 2, 7 / 16, ["fluor>milne"])]),
     (2026, [(18046409, 1 / 2, 7 / 16, ["fluor>milne"])])] := by decide +kernel

theorem S06_strengths : [2010, 2013].map (fun y => (w.strengths y).filter fun p =>
      p.1 == "fluor>milne" || p.1 == "dai>fluorSRT" || p.1 == "allo>fluorSRT") =
    [[("fluor>milne", 1 / 4), ("dai>fluorSRT", 1 / 2), ("allo>fluorSRT", 0)],
     [("fluor>milne", 1 / 8), ("dai>fluorSRT", 1 / 2), ("allo>fluorSRT", 1 / 2)]] := by decide +kernel

/-! ### S07 to S11: lifespan under resveratrol. No attack is aimed at these. -/

/-- Nothing is aimed at the five lifespan claims, so with attacks they read exactly as in today's core,
in every year and at every depth. -/
theorem lifespan_claims_untouched (T : Statement) (hT : T ∈ [lifeY, lifeW, lifeF, lifeMhf, lifeM]) (n y : Nat) :
    w.opinionAtN n y T = T.opinionAt y :=
  World.opinionAtN_of_not_aimed w n y T
    ((by decide +kernel : ∀ T ∈ [lifeY, lifeW, lifeF, lifeMhf, lifeM], ∀ a ∈ w.attacks, a.aimsAt T = false) T hT)

theorem S07_yeast : w.timeline lifeY [2003, 2005, 2026] = [(2003, .unsupported), (2005, .contested), (2026, .contested)] ∧
    w.numsAt 2026 lifeY = (7 / 17, 7 / 17) := by decide +kernel

theorem S08_worm : w.timeline lifeW [2004, 2005, 2007, 2026] =
      [(2004, .unsupported), (2005, .established), (2007, .contested), (2026, .contested)] ∧
    w.numsAt 2026 lifeW = (7 / 12, 7 / 24) := by decide +kernel

theorem S09_fly : w.timeline lifeF [2004, 2007, 2026] = [(2004, .unsupported), (2007, .contested), (2026, .contested)] ∧
    w.numsAt 2026 lifeF = (7 / 17, 7 / 17) := by decide +kernel

/-- S10. Mice on a standard diet: refuted from 2011, the first ITP report. -/
theorem S10_mouse : w.timeline lifeM [2008, 2011, 2013, 2026] =
      [(2008, .unsupported), (2011, .refuted), (2013, .refuted), (2026, .refuted)] ∧
    w.numsAt 2026 lifeM = (0, 7 / 8) := by decide +kernel

/-- S10. Never established, in any year. -/
theorem S10_mouse_never (year : Nat) : (w.opinionAt year lifeM).belief = 0 :=
  World.forall_opinionAt w (P := (·.belief = 0)) (by decide +kernel) year

/-- S11. Mice on a high-calorie diet: one paper, 7/10, never established and never refuted. -/
theorem S11_mouse_high_fat : w.timeline lifeMhf [2006, 2013, 2026] =
      [(2006, .unsupported), (2013, .unsupported), (2026, .unsupported)] ∧
    w.numsAt 2026 lifeMhf = (7 / 10, 0) := by decide +kernel

/-! ### S12 to S14: sir-2.1 in worms, three links -/

/-- S12, S13. THE TWO WORM PAPERS BY YEAR. Tissenbaum 2001: 7/10, then 553/1000 in 2011 (Burnett's
attack arrives already answered by the authors' reply), 511/800 in 2013 (Schmeisser and Mouchiroud
join the reply), 0.203 in 2019 (Zhao). Viswanathan 2005: 553/1000 from 2011 (Burnett, answered in the
same year by Rizki), 0.166 in 2019 (Zhao: the low-copy line needs FUdR). -/
theorem S12_S13_worm_items_by_year : [2005, 2011, 2013, 2019].map (fun y => (y, w.itemTable y sirW)) =
    [(2005, [(11242085, 7 / 10, 7 / 10, ["bg>tissenbaum", "zhao>tissenbaum"]),
             (16256736, 7 / 10, 7 / 10, ["bg>viswanathan", "zhao>viswanathan"])]),
     (2011, [(11242085, 7 / 10, 553 / 1000, ["bg>tissenbaum", "zhao>tissenbaum"]),
             (16256736, 7 / 10, 553 / 1000, ["bg>viswanathan", "zhao>viswanathan"])]),
     (2013, [(11242085, 7 / 10, 511 / 800, ["bg>tissenbaum", "zhao>tissenbaum"]),
             (16256736, 7 / 10, 553 / 1000, ["bg>viswanathan", "zhao>viswanathan"])]),
     (2019, [(11242085, 7 / 10, 2848083 / 14060000, ["bg>tissenbaum", "zhao>tissenbaum"]),
             (16256736, 7 / 10, 1659 / 10000, ["bg>viswanathan", "zhao>viswanathan"])])] := by
  decide +kernel

/-- S12. In 2011 each of Burnett's two attacks has strength 21/100, not 7/10. The authors' reply
(7/10) takes 70 percent of the attack on the 2001 paper away, although the reply concedes the
artefact. Rizki 2011 (7/10) does the same for the low-copy line. -/
theorem S12_burnett_2011 : (w.strengths 2011).filter (fun p => p.1 == "bg>tissenbaum" || p.1 == "bg>viswanathan" ||
      p.1 == "resid>bgW" || p.1 == "rizki>bgWlow") =
    [("bg>tissenbaum", 21 / 100), ("bg>viswanathan", 21 / 100), ("resid>bgW", 7 / 10), ("rizki>bgWlow", 7 / 10)] := by
  decide +kernel

/-- S13. The third link at work: Zhao 2019 cuts Viswanathan and Guarente 2011 inside the reply from
7/10 to 21/100. Schmeisser 2013 and Mouchiroud 2013 are untouched: Zhao does not name them. -/
theorem S13_reply_items : [2013, 2019].map (fun y => (y, w.itemTable y resid)) =
    [(2013, [(21938026, 7 / 10, 7 / 10, ["zhao>vg"]), (24077178, 7 / 10, 7 / 10, []), (23870130, 7 / 10, 7 / 10, [])]),
     (2019, [(21938026, 7 / 10, 21 / 100, ["zhao>vg"]), (24077178, 7 / 10, 7 / 10, []), (23870130, 7 / 10, 7 / 10, [])])] := by
  decide +kernel

/-- S13. Both directions of Zhao 2019. The reply weakens (7/8 to 1169/1406), which alone would
strengthen Burnett's attack; Zhao's own answer to Burnett more than undoes that (7/80 to 4977/140600).
Burnett's attack on the low-copy line is not touched by Zhao: those strains were fln-2(+). -/
theorem S13_strengths : [2013, 2019].map (fun y => (w.strengths y).filter fun p =>
      p.1 == "bg>tissenbaum" || p.1 == "bg>viswanathan" || p.1 == "resid>bgW" || p.1 == "rizki>bgWlow" ||
      p.1 == "zhao>bgW" || p.1 == "zhao>vg" || p.1 == "zhao>tissenbaum" || p.1 == "zhao>viswanathan") =
    [[("bg>tissenbaum", 7 / 80), ("bg>viswanathan", 21 / 100), ("resid>bgW", 7 / 8), ("rizki>bgWlow", 7 / 10),
      ("zhao>bgW", 0), ("zhao>vg", 0), ("zhao>tissenbaum", 0), ("zhao>viswanathan", 0)],
     [("bg>tissenbaum", 4977 / 140600), ("bg>viswanathan", 21 / 100), ("resid>bgW", 1169 / 1406), ("rizki>bgWlow", 7 / 10),
      ("zhao>bgW", 7 / 10), ("zhao>vg", 7 / 10), ("zhao>tissenbaum", 7 / 10), ("zhao>viswanathan", 7 / 10)]] := by
  decide +kernel

/-- The world with the third link only: Zhao's attack on the reply, without his answer to Burnett and
without his attacks on the two old papers. -/
def w3only : World where
  statements := targets
  attacks := link1 ++ link2 ++ [zVG]

/-- S13. THE THREE-DEEP CHAIN ALONE. Attacking the reply lets Burnett's attack back in (7/80 to
1659/14060) and Tissenbaum 2001 falls again, 511/800 to 86807/140600 (0.639 to 0.617). -/
theorem S13_three_deep_alone : w3only.problems = [] ∧
    [2013, 2019].map (fun y => ((w3only.itemTable y sirW).head?, (w3only.strengths y).filter (·.1 == "bg>tissenbaum"))) =
    [(some (11242085, 7 / 10, 511 / 800, ["bg>tissenbaum"]), [("bg>tissenbaum", 7 / 80)]),
     (some (11242085, 7 / 10, 86807 / 140600, ["bg>tissenbaum"]), [("bg>tissenbaum", 1659 / 14060)])] := by decide +kernel

/-- S14. The worm claim by year: established 2005 to 2010 (two papers, 14/17), then unsupported:
0.712 in 2011, 0.750 in 2013, 0.312 from 2019. -/
theorem S14_worm_claim : w.timeline sirW [2001, 2005, 2010, 2011, 2013, 2019, 2026] =
      [(2001, .unsupported), (2005, .established), (2010, .established), (2011, .unsupported), (2013, .unsupported),
       (2019, .unsupported), (2026, .unsupported)] ∧
    [2010, 2011, 2013, 2019].map (fun y => w.numsAt y sirW) =
      [(14 / 17, 0), (1106 / 1553, 0), (388234 / 517417, 0), (42356430606 / 135875030303, 0)] := by decide +kernel

/-! ### S15, S16: dSir2 in flies -/

/-- S16. ROGINA AND HELFAND 2004 BY YEAR: 7/10, then 21/100 in 2011 (Burnett), 553/1000 in 2012
(Banerjee answers), 511/800 in 2013 (Hoffmann and Whitaker join). Bauer 2009 is never attacked. -/
theorem S16_rogina_by_year : [2004, 2009, 2011, 2012, 2013, 2026].map (fun y => (y, w.itemTable y sirF)) =
    [(2004, [(15520384, 7 / 10, 7 / 10, ["bg>rogina"])]),
     (2009, [(15520384, 7 / 10, 7 / 10, ["bg>rogina"]), (19851477, 7 / 10, 7 / 10, [])]),
     (2011, [(15520384, 7 / 10, 21 / 100, ["bg>rogina"]), (19851477, 7 / 10, 7 / 10, [])]),
     (2012, [(15520384, 7 / 10, 553 / 1000, ["bg>rogina"]), (19851477, 7 / 10, 7 / 10, [])]),
     (2013, [(15520384, 7 / 10, 511 / 800, ["bg>rogina"]), (19851477, 7 / 10, 7 / 10, [])]),
     (2026, [(15520384, 7 / 10, 511 / 800, ["bg>rogina"]), (19851477, 7 / 10, 7 / 10, [])])] := by decide +kernel

/-- S15. THE FLY CLAIM READS "ESTABLISHED" FROM 2013, at 3556/4423 (0.804), four thousandths over the
4/5 bar. Established in 2009 and 2010 too (two papers, 14/17), unsupported in 2011 (0.722) and 2012
(0.781). The reviews say contested (`cases.tsv`). Burnett's null result counts for nothing here. -/
theorem S15_fly_claim : w.timeline sirF [2004, 2009, 2010, 2011, 2012, 2013, 2026] =
      [(2004, .unsupported), (2009, .established), (2010, .established), (2011, .unsupported), (2012, .unsupported),
       (2013, .established), (2026, .established)] ∧
    [2004, 2009, 2011, 2012, 2013, 2026].map (fun y => w.numsAt y sirF) =
      [(7 / 10, 0), (14 / 17, 0), (616 / 853, 0), (532 / 681, 0), (3556 / 4423, 0), (3556 / 4423, 0)] := by decide +kernel

/-! ### The verdicts never say "contested" -/

/-- S04, S05, S06, S14, S15. From 2011 on no disputed claim carries any disbelief. The enzyme claims
and the worm claim read "unsupported" in every year; the fly claim reads "unsupported", then
"established" from 2013. None ever reads "contested". -/
theorem disputes_are_silent :
    (∀ T ∈ disputed, ∀ y ∈ [2011, 2012, 2013, 2019, 2026], (w.opinionAt y T).disbelief = 0) ∧
    (∀ T ∈ [actH, actSRT, sirW], ∀ y ∈ [2011, 2012, 2013, 2019, 2026], w.verdictAt y T = .unsupported) ∧
    [2011, 2012, 2013, 2019, 2026].map (fun y => w.verdictAt y sirF) =
      [.unsupported, .unsupported, .established, .established, .established] := by decide +kernel

/-- No disputed claim carries disbelief in ANY year, so none can ever read "contested" or "refuted":
an undercut and an answer to an undercut move belief only. -/
theorem never_contested (T : Statement) (hT : T ∈ disputed) (year : Nat) : (w.opinionAt year T).disbelief = 0 :=
  World.forall_opinionAt w (P := (·.disbelief = 0))
    ((by decide +kernel : ∀ T ∈ disputed, ∀ y ∈ 0 :: w.yearsFor T, (w.opinionAt y T).disbelief = 0) T hT) year

/-- The enzyme claim is "unsupported" in every year whatever, attacked or not: one in-vitro paper is 1/2. -/
theorem actH_never_any_verdict (year : Nat) : (w.opinionAt year actH).verdict = .unsupported :=
  World.forall_opinionAt w (P := fun o => o.verdict = .unsupported) (by decide +kernel) year

/-! ### S17: answering an attacker never lowers the target here -/

/-- Every attack bears on each disputed claim from one side only. -/
theorem sides_ok : ∀ T ∈ disputed, w.sidesOK T = true := by decide +kernel

/-- The sides on the worm claim (true: works against it). Zhao 2019 is on both: against through its
three undercuts, for through its answer to Burnett. -/
theorem sides_worm : w.sideTable sirW =
    [("bg>tissenbaum", true), ("bg>viswanathan", true), ("zhao>tissenbaum", true), ("zhao>viswanathan", true),
     ("resid>bgW", false), ("rizki>bgWlow", false), ("zhao>bgW", false), ("zhao>vg", true)] := by decide +kernel

/-- Each of the eight answers passes the decidable check against the world without it. -/
theorem answers_defend : ∀ c ∈ answers, ∀ T ∈ disputed, (without w c.id).defends c T = true := by decide +kernel

/-- S17. REINSTATEMENT. Adding any of the eight answers to the world without it never lowers any
disputed claim, in any year, at any depth. -/
theorem S17_answers_never_lower (c : Attack) (hc : c ∈ answers) (T : Statement) (hT : T ∈ disputed) (n y : Nat) :
    ((without w c.id).opinionAtN n y T).belief ≤ (((without w c.id).add c).opinionAtN n y T).belief :=
  World.reinstate_of_defends (without w c.id) c T (answers_defend c hc T hT) n y

/-- Taking an answer out and adding it back gives the world again (same numbers in every year in which
anything changes; the order of attacks never matters, `World.opinionAt_perm`). -/
theorem S17_same_world : ∀ c ∈ answers, ∀ T ∈ disputed, ∀ y ∈ w.years,
    ((without w c.id).add c).numsAt y T = w.numsAt y T := by decide +kernel

/-- Zhao's three undercuts are not answers: the check says so, and they do lower the worm claim. -/
theorem zhao_undercuts_are_against : (without w zVG.id).defends zVG sirW = false ∧
    (without w zTiss.id).defends zTiss sirW = false ∧ (without w zVis.id).defends zVis sirW = false := by decide +kernel

/-! ## 6. Today's core: the same papers, no attacks

The attacking papers go in as refuting items and the answering papers as supporting items, the way
program 10a entered its case R05. -/

namespace Core

def actH := st "core:actH" "resveratrol directly activates human SIRT1" cActH
  [P.howitz03.pro .inVitro, P.kaeberlein05.con .inVitro, P.borra05.con .inVitro, P.beher09.con .inVitro,
   P.pacholec10.con .inVitro, P.hubbard13.pro .inVitro, P.lakshmi13.pro .inVitro]
/-- The five papers of program 10a's case R05 (`BioLean/Stress/Weights.lean`, `resv`). -/
def actH10a := st "core:actH10a" "resveratrol activates SIRT1, as program 10a case R05 entered it" cActH
  [P.howitz03.pro .inVitro, P.kaeberlein05.con .inVitro, P.borra05.con .inVitro, P.pacholec10.con .inVitro,
   P.hubbard13.pro .inVitro]
def actSRT := st "core:actSRT" "SRT1720 directly activates human SIRT1" cActSRT
  [P.milne07.pro .inVitro, P.pacholec10.con .inVitro, P.dai10.pro .inVitro, P.hubbard13.pro .inVitro]
/-- Zhao 2019 is left out: it supports the claim with FUdR and refutes it without, and one item has
one direction. -/
def sirW := st "core:sirW" "sir-2.1 over-expression extends lifespan in C. elegans" cSirW
  [P.tissenbaum01.pro .mechanistic, P.viswanathan05.pro .mechanistic, P.burnett11.con .mechanistic,
   P.vg11.pro .mechanistic, P.rizki11.pro .mechanistic, P.schmeisser13.pro .mechanistic, P.mouchiroud13.pro .mechanistic]
def sirWzPro : Statement := { sirW with id := "core:sirW+zhao", evidence := sirW.evidence ++ [P.zhao19.pro .mechanistic] }
def sirWzCon : Statement := { sirW with id := "core:sirW-zhao", evidence := sirW.evidence ++ [P.zhao19.con .mechanistic] }
def sirF := st "core:sirF" "dSir2 over-expression extends lifespan in D. melanogaster" cSirF
  [P.rogina04.pro .mechanistic, P.bauer09.pro .mechanistic, P.burnett11.con .mechanistic, P.banerjee12.pro .mechanistic,
   P.hoffmann13.pro .mechanistic, P.whitaker13.pro .mechanistic]

/-- Year, belief, disbelief, verdict. -/
def row (s : Statement) (y : Nat) : Nat × ℚ × ℚ × V :=
  (y, (s.opinionAt y).belief, (s.opinionAt y).disbelief, (s.opinionAt y).verdict)

/-- S01, S04, S05. Contested in 2005 (belief exactly on the 1/4 floor), unsupported 2009 to 2012,
contested again from 2013 (3/8 for, 1/2 against). -/
theorem actH_by_year : [2004, 2005, 2009, 2010, 2013, 2026].map (row actH) =
    [(2004, 1 / 2, 0, .unsupported), (2005, 1 / 4, 1 / 2, .contested), (2009, 1 / 5, 3 / 5, .unsupported),
     (2010, 1 / 6, 2 / 3, .unsupported), (2013, 3 / 8, 1 / 2, .contested), (2026, 3 / 8, 1 / 2, .contested)] := by decide +kernel

/-- S05, end-year column. Program 10a's R05 again, from its own five papers: 1/3 and 1/2, contested.
10a's two end-year schemes (H, drop retracted; N1, dated supersession) leave it as it is, because
none of the five is retracted or on its supersession table. -/
theorem actH10a_today : row actH10a 2026 = (2026, 1 / 3, 1 / 2, .contested) := by decide +kernel

/-- S06. Contested 2010 to 2012, then unsupported: Hubbard 2013 pulls disbelief under the floor. -/
theorem actSRT_by_year : [2007, 2010, 2013, 2026].map (row actSRT) =
    [(2007, 1 / 2, 0, .unsupported), (2010, 1 / 2, 1 / 4, .contested), (2013, 3 / 5, 1 / 5, .unsupported),
     (2026, 3 / 5, 1 / 5, .unsupported)] := by decide +kernel

/-- S14. Established 2005 to 2010, unsupported in 2011, and ESTABLISHED again from 2013 at 21/26
(0.808), eight thousandths over the bar: six papers for, one against. Never contested. Zhao 2019 is
left out. -/
theorem sirW_by_year : [2001, 2005, 2010, 2011, 2013, 2026].map (row sirW) =
    [(2001, 7 / 10, 0, .unsupported), (2005, 14 / 17, 0, .established), (2010, 14 / 17, 0, .established),
     (2011, 14 / 19, 7 / 38, .unsupported), (2013, 21 / 26, 7 / 52, .established), (2026, 21 / 26, 7 / 52, .established)] := by
  decide +kernel

/-- S13. Zhao 2019 forced into one direction: as support, established at 49/59; as refutation,
unsupported with disbelief 14/59, just under the 1/4 floor. -/
theorem sirW_zhao : row sirWzPro 2026 = (2026, 49 / 59, 7 / 59, .established) ∧
    row sirWzCon 2026 = (2026, 42 / 59, 14 / 59, .unsupported) := by decide +kernel

/-- S15. Established in 2009 and 2010 (two papers), contested in 2011, unsupported from 2012: 7/9 for
and 7/45 against today. -/
theorem sirF_by_year : [2004, 2009, 2011, 2012, 2013, 2026].map (row sirF) =
    [(2004, 7 / 10, 0, .unsupported), (2009, 14 / 17, 0, .established), (2011, 7 / 12, 7 / 24, .contested),
     (2012, 21 / 31, 7 / 31, .unsupported), (2013, 7 / 9, 7 / 45, .unsupported), (2026, 7 / 9, 7 / 45, .unsupported)] := by
  decide +kernel

end Core

/-! ## 7. What goes wrong -/

/-! ### Leave each attack out in turn -/

/-- For each attack, the 2026 belief of the claim it bears on when that attack is left out. The world's
own values: actH 2/5, actSRT 7/16, sirW 0.312, sirF 0.804. Zhao's two undercuts carry the worm result
(0.694 and 0.598 without them). The third link, Zhao on the reply, is worth 0.002 (0.313 without it).
Burnett on the 2001 paper is worth 0.006. Without the answering fly papers the fly claim is 0.722. -/
theorem leave_one_out : w.attacks.map (fun a => (a.id, disputed.filterMap fun T =>
      let b := ((without w a.id).opinionAt 2026 T).belief
      if b = (w.opinionAt 2026 T).belief then none else some (T.id, b))) =
    [("fluor>howitz", [("actH", 1 / 2)]),
     ("fluor>milne", [("actSRT", 1 / 2)]),
     ("bg>tissenbaum", [("sirW", 306222 / 965161)]),
     ("bg>viswanathan", [("sirW", 5828466 / 17040383)]),
     ("bg>rogina", [("sirF", 14 / 17)]),
     ("dai>fluorSRT", [("actSRT", 3 / 8)]),
     ("allo>fluorRes", [("actH", 3 / 10)]),
     ("allo>fluorSRT", [("actSRT", 3 / 8)]),
     ("seq>fluorRes", [("actH", 3 / 10)]),
     ("resid>bgW", [("sirW", 3318 / 11659)]),
     ("rizki>bgWlow", [("sirW", 3375004542 / 13880570771)]),
     ("induc>bgF", [("sirF", 616 / 853)]),
     ("zhao>bgW", [("sirW", 4072687122 / 13627961561)]),
     ("zhao>vg", [("sirW", 242030838 / 772860419)]),
     ("zhao>tissenbaum", [("sirW", 8676184202 / 12485010101)]),
     ("zhao>viswanathan", [("sirW", 7473283202 / 12485010101)])] := by decide +kernel

/-- The verdicts that change when one attack is left out: attack, then claim, year, verdict with the
attack, verdict without it. -/
def attackFlips : List (String × List (String × Nat × V × V)) :=
  w.attacks.filterMap fun a =>
    let ch := disputed.flatMap fun T => w.years.filterMap fun y =>
      let v0 := w.verdictAt y T
      let v1 := (without w a.id).verdictAt y T
      if v0 = v1 then none else some (T.id, y, v0, v1)
    if ch.isEmpty then none else some (a.id, ch)

/-- THREE OF THE SIXTEEN ATTACKS EACH FLIP A VERDICT. Without the answering fly papers the fly claim
is "unsupported" from 2013, not "established". Without Burnett's attack it is "established" in 2011 and
2012 too, and the worm claim is "established" in 2013. The enzyme verdicts depend on no single attack.
(The first version of this file, with four papers fewer, had no flip at all.) -/
theorem single_attack_flips : attackFlips =
    [("bg>viswanathan", [("sirW", 2013, .unsupported, .established)]),
     ("bg>rogina", [("sirF", 2011, .unsupported, .established), ("sirF", 2012, .unsupported, .established)]),
     ("induc>bgF", [("sirF", 2013, .established, .unsupported), ("sirF", 2019, .established, .unsupported)])] := by
  decide +kernel

/-! ### Grouping: two answering statements, or one -/

def alloPooled := st "alloPooled" "Hubbard 2013 and Lakshminarasimhan 2013 as one answering statement"
  (.effect stac .pos (.activity sirt1H)) [P.hubbard13.pro .inVitro, P.lakshmi13.pro .inVitro]
def wPooled : World where
  statements := [actH]
  attacks := [.undercut "fluor>howitz" fluorRes "actH" 12939617, .counter "pooled>fluorRes" alloPooled "fluor>howitz"]

/-- Two papers in two answering statements multiply (the attack keeps 1/4 of 4/5: 1/5). The same two
papers in one statement fuse (2/3, the attack keeps 1/3 of 4/5: 4/15). Howitz 2003 is 2/5 one way,
11/30 the other. -/
theorem grouping_matters : wPooled.problems = [] ∧
    wPooled.itemTable 2013 actH = [(12939617, 1 / 2, 11 / 30, ["fluor>howitz"])] ∧
    wPooled.strengths 2013 = [("fluor>howitz", 4 / 15), ("pooled>fluorRes", 2 / 3)] := by decide +kernel

/-! ### One paper, two findings: Pacholec 2010 also tested resveratrol -/

def fluorRes3 : Statement := { fluorRes with evidence := fluorRes.evidence.filter (·.pmid != 20061378) }
def wPach : World where
  statements := [actH]
  attacks := [.undercut "fluor>howitz" fluorRes3 "actH" 12939617, cAlloRes, cSeq]

/-- Without Pacholec 2010 among the resveratrol attackers (as the first version of this file had it):
Howitz 2003 is 1/8 in 2010 (1/10 with) and 13/32 from 2013 (2/5 with). -/
theorem without_pacholec : wPach.problems = [] ∧
    [2010, 2013].map (fun y => wPach.itemTable y actH) =
      [[(12939617, 1 / 2, 1 / 8, ["fluor>howitz"])], [(12939617, 1 / 2, 13 / 32, ["fluor>howitz"])]] := by decide +kernel

/-! ### The answering papers as new support, not as counter-attacks

Viswanathan and Guarente 2011, Rizki 2011, Schmeisser 2013, Mouchiroud 2013, Banerjee 2012, Hoffmann
2013 and Whitaker 2013 are new experiments for the claim, most of them built to escape the criticism.
Entered as items on the claim, with the first links kept and nothing answering them: -/

namespace AsSupport
def actH := st "actH" "resveratrol directly activates human SIRT1" cActH
  [P.howitz03.pro .inVitro, P.hubbard13.pro .inVitro, P.lakshmi13.pro .inVitro]
def actSRT := st "actSRT" "SRT1720 directly activates human SIRT1" cActSRT
  [P.milne07.pro .inVitro, P.dai10.pro .inVitro, P.hubbard13.pro .inVitro]
def sirW := st "sirW" "sir-2.1 over-expression extends lifespan in C. elegans" cSirW
  [P.tissenbaum01.pro .mechanistic, P.viswanathan05.pro .mechanistic, P.vg11.pro .mechanistic, P.rizki11.pro .mechanistic,
   P.schmeisser13.pro .mechanistic, P.mouchiroud13.pro .mechanistic]
def sirF := st "sirF" "dSir2 over-expression extends lifespan in D. melanogaster" cSirF
  [P.rogina04.pro .mechanistic, P.bauer09.pro .mechanistic, P.banerjee12.pro .mechanistic, P.hoffmann13.pro .mechanistic,
   P.whitaker13.pro .mechanistic]
def ws : World where
  statements := [actH, actSRT, sirW, sirF]
  attacks := link1 ++ [zTiss, zVis, .undercut "zhao>vg" zhao "sirW" 21938026]

/-- The worm claim is ESTABLISHED in all three years (0.84, 0.91, 0.88) and the fly claim from 2013
(0.91): the critics' null results count for nothing, because an undercut adds no disbelief. Wrong, by
`cases.tsv`. -/
theorem verdicts : ws.problems = [] ∧ ws.notes = [] ∧
    [actH, actSRT, sirW, sirF].map (fun s => [2011, 2013, 2026].map fun y => (ws.numsAt y s, ws.verdictAt y s)) =
    [[((1 / 10, 0), .unsupported), ((19 / 28, 0), .unsupported), ((19 / 28, 0), .unsupported)],
     [((4 / 7, 0), .unsupported), ((7 / 10, 0), .unsupported), ((7 / 10, 0), .unsupported)],
     [((1232 / 1469, 0), .established), ((2338 / 2575, 0), .established), ((547792 / 621815, 0), .established)],
     [((616 / 853, 0), .unsupported), ((2275 / 2512, 0), .established), ((2275 / 2512, 0), .established)]] := by
  decide +kernel
end AsSupport

/-! ### The first links as contradictions, not undercuts -/

def wContra : World where
  statements := targets
  attacks := [.contradict "fluor>howitz" fluorRes "actH", .contradict "fluor>milne" fluorSRT "actSRT",
    .contradict "bg>tissenbaum" bgW "sirW", .contradict "bg>rogina" bgF "sirF"] ++
    [cDai, cAlloRes, cAlloSRT, cSeq, cResid, .counter "rizki>bgWlow" residLow "bg>tissenbaum", cInduc] ++ [zFln, zVG]

/-- A contradiction gives disbelief, so 2005 reads "contested" for the enzyme and 2011 for the fly
claim. Once answered the disbelief goes: the worm claim reads ESTABLISHED in every year from 2005 and
the fly claim from 2013. -/
theorem contradiction_verdicts : wContra.problems = [] ∧ wContra.notes = [] ∧
    disputed.map (fun s => [2005, 2011, 2013, 2026].map fun y => (wContra.numsAt y s, wContra.verdictAt y s)) =
    [[((1 / 4, 1 / 2), .contested), ((1 / 6, 2 / 3), .unsupported), ((4 / 9, 1 / 9), .unsupported), ((4 / 9, 1 / 9), .unsupported)],
     [((0, 0), .unsupported), ((3 / 7, 1 / 7), .unsupported), ((7 / 15, 1 / 15), .unsupported), ((7 / 15, 1 / 15), .unsupported)],
     [((14 / 17, 0), .established), ((6559 / 8059, 189 / 16118), .established), ((5453 / 6653, 63 / 13306), .established),
      ((9737483 / 11846483, 44793 / 23692966), .established)],
     [((7 / 10, 0), .unsupported), ((7 / 12, 7 / 24), .contested), ((511 / 631, 21 / 1262), .established),
      ((511 / 631, 21 / 1262), .established)]] := by decide +kernel

/-! ### Burnett 2011 entered twice: undercut of the old papers, and contradiction of the claim

The one encoding that ever reads "contested" for the worm and fly claims, and only in 2011. It breaks
the "each finding once" rule: the outcross experiment reaches the claim by two routes. `World.notes`
does not see it. -/

namespace Twice
def wt : World where
  statements := [AsSupport.sirW, AsSupport.sirF]
  attacks := [.undercut "bg>tissenbaum" bgW "sirW" 11242085, .undercut "bg>viswanathan" bgW "sirW" 16256736,
    .undercut "bg>rogina" bgF "sirF" 15520384, .contradict "null>sirW" bgW "sirW", .contradict "null>sirF" bgF "sirF",
    .counter "zhao>nullW" zhao "null>sirW", .undercut "zhao>vg" zhao "sirW" 21938026, zTiss, zVis]

/-- Both claims read "contested" in 2011, as the reviews do. Not after: by 2013 the supporting papers
outweigh Burnett's null (unsupported, 0.75 for and 0.18 against), and once Zhao 2019 answers the null
the worm claim reads ESTABLISHED (0.85). -/
theorem verdicts : wt.problems = [] ∧ wt.notes = [] ∧
    [AsSupport.sirW, AsSupport.sirF].map (fun s => [2011, 2013, 2026].map fun y => (wt.numsAt y s, wt.verdictAt y s)) =
    [[((616 / 1011, 553 / 2022), .contested), ((1169 / 1564, 553 / 3128), .unsupported),
      ((136948 / 160373, 19677 / 641492), .established)],
     [((308 / 703, 553 / 1406), .contested), ((455 / 613, 553 / 3065), .unsupported), ((455 / 613, 553 / 3065), .unsupported)]] := by
  decide +kernel
end Twice

/-! ### A cycle: the claim answers for itself

If the fly papers are all items on the claim and the claim itself answers Burnett, the attack feeds on
its own target. -/

def wSelf : World where
  statements := [AsSupport.sirF]
  attacks := [.undercut "bg>rogina" bgF "sirF" 15520384, .counter "self>bgF" AsSupport.sirF "bg>rogina"]

theorem self_is_a_cycle : wSelf.problems = [] ∧ wSelf.layered = false ∧ wSelf.cycles = [["bg>rogina", "self>bgF"]] ∧
    wSelf.sparesAttackers = true ∧ wSelf.spares AsSupport.sirF = true := by decide +kernel

/-- In 2011 the claim is Rogina 2004 and Bauer 2009, and it answers Burnett for itself. The default
depth gives 0.784; the bracket is 0.784 to 0.797; twenty rounds close it near 0.793. Every value is
under the 4/5 bar, so the verdict (unsupported) does not depend on the cycle treatment, by a hair. -/
theorem self_2011 : wSelf.numsAt 2011 AsSupport.sirF = (44968 / 57369, 0) ∧
    wSelf.bracketAt 2011 AsSupport.sirF = (44968 / 57369, 2576 / 3233) ∧
    79 / 100 < (wSelf.bracketAt 2011 AsSupport.sirF 10).1 ∧ (wSelf.bracketAt 2011 AsSupport.sirF 10).2 < 4 / 5 ∧
    2576 / 3233 < (4 / 5 : ℚ) := by
  decide +kernel

/-- In 2013 the bracket is 0.9182 to 0.9186 and every depth tried reads "established". -/
theorem self_2013 : wSelf.bracketAt 2013 AsSupport.sirF = (325325 / 354316, 14525 / 15812) ∧
    (List.range 9).all (fun n => (wSelf.opinionAtN n 2013 AsSupport.sirF).verdict == .established) = true := by
  decide +kernel

/-- The bracket holds at every depth from 2 on (the general theorem, used). -/
theorem self_between (y m : Nat) (hm : 2 ≤ m) :
    (wSelf.opinionAtN 3 y AsSupport.sirF).belief ≤ (wSelf.opinionAtN m y AsSupport.sirF).belief ∧
      (wSelf.opinionAtN m y AsSupport.sirF).belief ≤ (wSelf.opinionAtN 2 y AsSupport.sirF).belief :=
  World.opinionAtN_between wSelf (by decide +kernel) y (s := AsSupport.sirF) (by decide +kernel) 1 m hm

/-! ### Verdicts that turn on one paper -/

def lifeWnoBass : Statement := { lifeW with id := "lifeW-noBass", evidence := lifeW.evidence.filter (·.pmid != 17875315) }
def hector12 : Paper := ⟨22718956, 2012, "Hector 2012 (meta-analysis of 19 papers, six species)"⟩
def lifeYmeta : Statement := { lifeY with id := "lifeY+meta", evidence := lifeY.evidence ++ [hector12.pro .metaAnalysis] }
/-- The two mouse claims with the diet dropped from the claim. -/
def lifeMnoDiet := st "lifeM-noDiet" "resveratrol extends lifespan in mice" (resvLife (inTaxon Taxa.mouse))
  (lifeMhf.evidence ++ lifeM.evidence)

/-- S08. Bass 2007 on worms is mixed. Read as a failure, the worm claim is contested; left out, it is
established (14/17). -/
theorem worm_without_bass : (lifeWnoBass.opinionAt 2026).verdict = .established ∧
    (lifeWnoBass.opinionAt 2026).belief = 14 / 17 := by decide +kernel

/-- S07. Entering the meta-analysis beside the papers it pools turns "contested" into "unsupported"
(17/22 for, 7/44 against). It is not entered: it would count Howitz 2003 twice. -/
theorem yeast_with_meta : (lifeYmeta.opinionAt 2026).verdict = .unsupported ∧
    (lifeYmeta.opinionAt 2026).belief = 17 / 22 ∧ (lifeYmeta.opinionAt 2026).disbelief = 7 / 44 := by decide +kernel

/-- S10, S11. With the diet dropped, Baur 2006 fuses with the three null trials: contested in 2008 and
2011, unsupported from 2013, never refuted. -/
theorem mouse_without_diet : [2006, 2008, 2011, 2013].map (Core.row lifeMnoDiet) =
    [(2006, 7 / 10, 0, .unsupported), (2008, 7 / 17, 7 / 17, .contested), (2011, 7 / 24, 7 / 12, .contested),
     (2013, 7 / 31, 21 / 31, .unsupported)] := by decide +kernel

/-! ### A criticism of Zhao 2019 would be on both sides

SYNTHETIC PROBE, no paper, used in no world above. Zhao 2019 is one statement behind four attacks,
one for the worm claim and three against. Anything aimed at that statement feeds all four, so the
one-side condition fails and the reinstatement theorem gives no guarantee. Here the probe would raise
the worm claim from 0.312 to 0.644. -/

def probe := st "probe" "SYNTHETIC probe: some criticism of Zhao 2019" (.noEffect fudr (.phenotype lifespan))
  [{ pmid := 0, year := 2020, kind := .mechanistic, note := "SYNTHETIC, no paper" }]
def xZhao : Attack := .undercut "probe>zhao" probe "zhao" 31704915

theorem probe_on_both_sides : w.defends xZhao sirW = false ∧ (w.add xZhao).problems = [] ∧
    (w.add xZhao).sidesOK sirW = false ∧
    w.numsAt 2026 sirW = (42356430606 / 135875030303, 0) ∧
    (w.add xZhao).numsAt 2026 sirW = (17182127971778 / 26668607335889, 0) := by
  decide +kernel

/-! ## 8. Added at review (2026-11-14) -/

/-! ### Change one evidence kind by one step -/

/-- One step down the weight table: mechanistic 0.7 to review 0.6; in vitro 0.5 to text-mined 0.3. -/
def stepDown : EvidenceKind → EvidenceKind
  | .mechanistic => .review
  | .inVitro => .textMined
  | k => k
/-- One step up: mechanistic 0.7 to curated 0.8; in vitro 0.5 to review 0.6. -/
def stepUp : EvidenceKind → EvidenceKind
  | .mechanistic => .curatedDb
  | .inVitro => .review
  | k => k
/-- The statement with the kind of one paper (every paper, for PMID 0) moved by `f`. -/
def reKindS (p : Nat) (f : EvidenceKind → EvidenceKind) (s : Statement) : Statement :=
  { s with evidence := s.evidence.map fun e => if p = 0 ∨ e.pmid = p then { e with kind := f e.kind } else e }
/-- The world with the kind of one paper moved by `f`, wherever the paper sits. -/
def reKind (v : World) (p : Nat) (f : EvidenceKind → EvidenceKind) : World :=
  { v with statements := v.statements.map (reKindS p f), attacks := v.attacks.map fun a => { a with stmt := reKindS p f a.stmt } }
/-- Every paper in the world, each once. -/
def papersOf (v : World) : List Nat := ((v.statements ++ v.attacks.map (·.stmt)).flatMap (·.pmids)).eraseDups
/-- The years in which something that bears on `T` is published: its own papers and those of every
attack on its side table. Between two such years nothing about `T` changes. -/
def yearsOn (T : Statement) : List Nat :=
  let ys := (T :: (w.attacks.filter fun a => (w.sideOf T a).isSome).map (·.stmt)).flatMap fun t => t.evidence.map (·.year)
  w.years.filter fun y => ys.contains y
/-- The verdicts on the four disputed claims that change, by paper, when that one paper's kind moves by `f`:
claim, year, verdict before, verdict after. Only the years of `yearsOn` are listed: a changed verdict
holds until the next of them. -/
def kindFlips (f : EvidenceKind → EvidenceKind) (ps : List Nat := papersOf w) : List (Nat × List (String × Nat × V × V)) :=
  ps.filterMap fun p =>
    let ch := disputed.flatMap fun T => (yearsOn T).filterMap fun y =>
      let v0 := w.verdictAt y T
      let v1 := (reKind w p f).verdictAt y (reKindS p f T)
      if v0 = v1 then none else some (T.id, y, v0, v1)
    if ch.isEmpty then none else some (p, ch)

/-- The years that matter for each disputed claim. -/
theorem years_on : disputed.map (fun T => (T.id, yearsOn T)) =
    [("actH", [2003, 2005, 2009, 2010, 2013]), ("actSRT", [2007, 2010, 2013]), ("sirW", [2001, 2005, 2011, 2013, 2019]),
     ("sirF", [2004, 2009, 2011, 2012, 2013])] := by decide +kernel

/-- ONE PAPER, ONE STEP DOWN. Four papers matter, by PMID. Either worm paper down: the worm claim is
no longer "established" from 2005 (to 2010). Rogina 2004 or Bauer 2009 down: the fly claim is no
longer "established", from 2009 or from 2013. No other paper of the 28 changes any verdict. -/
theorem kind_down : kindFlips stepDown =
    [(16256736, [("sirW", 2005, .established, .unsupported)]),
     (11242085, [("sirW", 2005, .established, .unsupported)]),
     (15520384, [("sirF", 2009, .established, .unsupported), ("sirF", 2013, .established, .unsupported)]),
     (19851477, [("sirF", 2009, .established, .unsupported), ("sirF", 2013, .established, .unsupported)])] := by
  decide +kernel

/-- ONE PAPER, ONE STEP UP. Three papers matter. A single paper at 4/5 is "established" by itself, so
the 2001 worm paper and the 2004 fly paper read "established" while they stand alone; Rogina 2004 or
Bauer 2009 up lifts the fly claim over the bar in 2012 (and Bauer in 2011). -/
theorem kind_up : kindFlips stepUp =
    [(11242085, [("sirW", 2001, .unsupported, .established)]),
     (15520384, [("sirF", 2004, .unsupported, .established), ("sirF", 2012, .unsupported, .established)]),
     (19851477, [("sirF", 2011, .unsupported, .established), ("sirF", 2012, .unsupported, .established)])] := by
  decide +kernel

/-- EVERY PAPER AT ONCE, one step down and one step up (PMID 0 stands for all). Down: nothing is ever
"established". Up: the worm claim is "established" from 2001 to 2018 and the fly claim from 2004 on.
In every one of these worlds the two enzyme claims stay "unsupported" in every year, the worm claim
stays "unsupported" from 2019, and nothing is ever "contested". -/
theorem kind_all : kindFlips stepDown [0] =
    [(0, [("sirW", 2005, .established, .unsupported), ("sirF", 2009, .established, .unsupported),
          ("sirF", 2013, .established, .unsupported)])] ∧
    kindFlips stepUp [0] =
    [(0, [("sirW", 2001, .unsupported, .established), ("sirW", 2011, .unsupported, .established),
          ("sirW", 2013, .unsupported, .established), ("sirF", 2004, .unsupported, .established),
          ("sirF", 2011, .unsupported, .established), ("sirF", 2012, .unsupported, .established)])] := by decide +kernel

/-! ### The fly claim sits on the line: two other ways to enter the papers added at review -/

def sirFnoBauer : Statement := { sirF with evidence := sirF.evidence.filter (·.pmid != 19851477) }
/-- Bauer 2009 as one of the answering papers, not as support. -/
def induc4 : Statement := { induc with evidence := P.bauer09.pro .mechanistic :: induc.evidence }
def wBauer : World where
  statements := [sirFnoBauer]
  attacks := [.undercut "bg>rogina" bgF "sirF" 15520384, .counter "induc>bgF" induc4 "bg>rogina"]
/-- The fly claim as the first version of this file had it: no Bauer 2009, no Hoffmann 2013. -/
def induc2 : Statement := { induc with evidence := induc.evidence.filter (·.pmid != 23765091) }
def wFly1 : World where
  statements := [sirFnoBauer]
  attacks := [.undercut "bg>rogina" bgF "sirF" 15520384, .counter "induc>bgF" induc2 "bg>rogina"]

/-- With Bauer 2009 among the answers instead of beside Rogina 2004, the fly claim is one paper again
and reads "unsupported" in every year: 0.553, 0.614, then 2023/3100 (0.653). So the verdict on the fly
claim ("established" or not) turns on which of two honest ways one paper is entered. -/
theorem bauer_as_answer : wBauer.problems = [] ∧ wBauer.notes = [] ∧
    [2011, 2012, 2013, 2026].map (fun y => (wBauer.numsAt y sirFnoBauer, wBauer.verdictAt y sirFnoBauer)) =
    [((553 / 1000, 0), .unsupported), ((1043 / 1700, 0), .unsupported), ((2023 / 3100, 0), .unsupported),
     ((2023 / 3100, 0), .unsupported)] := by decide +kernel

/-- The first version (no Bauer 2009, no Hoffmann 2013): 0.21, 0.553, then 1043/1700 (0.614). -/
theorem fly_first_version : wFly1.problems = [] ∧
    [2011, 2012, 2013, 2026].map (fun y => (wFly1.numsAt y sirFnoBauer, wFly1.verdictAt y sirFnoBauer)) =
    [((21 / 100, 0), .unsupported), ((553 / 1000, 0), .unsupported), ((1043 / 1700, 0), .unsupported),
     ((1043 / 1700, 0), .unsupported)] := by decide +kernel

/-! ### The enzyme: nulls on full-length proteins as a contradiction beside the undercut -/

/-- Beher 2009 (PGC-1alpha from cells) and Pacholec 2010 (full-length p53 and acetyl-CoA synthetase 1)
also tested resveratrol on native protein substrates. These are not the fluorophore control: they are
direct tests of the claim. Entered here as a contradiction, beside the undercut the same two papers
feed. Like `Twice`, it counts two papers by two routes. -/
def nativeNull := st "nativeNull" "resveratrol does not activate SIRT1 on full-length native protein substrates"
  (.noEffect resveratrol (.activity sirt1H)) [P.beher09.pro .inVitro, P.pacholec10.pro .inVitro]
def wNull : World where
  statements := [actH]
  attacks := [.undercut "fluor>howitz" fluorRes "actH" 12939617, cAlloRes, cSeq, .contradict "null>actH" nativeNull "actH"]

/-- Now there is disbelief (7/15 in 2009, 9/14 in 2010, 6/11 from 2013), but belief is under the 1/4
floor in every year, so the verdict is still "unsupported", never "contested". `World.notes` does not
flag the two papers counted twice. -/
theorem native_nulls : wNull.problems = [] ∧ wNull.notes = [] ∧
    [2005, 2009, 2010, 2013, 2026].map (fun y => (wNull.numsAt y actH, wNull.verdictAt y actH)) =
    [((1 / 6, 0), .unsupported), ((1 / 15, 7 / 15), .unsupported), ((1 / 28, 9 / 14), .unsupported),
     ((2 / 11, 6 / 11), .unsupported), ((2 / 11, 6 / 11), .unsupported)] := by decide +kernel

/-! ### Resveratrol and lifespan in worms and flies: more of the literature

Found by a title search on Europe PMC at review, each read in the abstract. Not in the main world: the
search was not systematic. Used only by `worm_fuller` and `fly_fuller`. -/

def gruber07 : Paper := ⟨17460219, 2007, "Gruber 2007"⟩
def zarse10 : Paper := ⟨20925017, 2010, "Zarse 2010"⟩
def morselli10 : Paper := ⟨21364612, 2010, "Morselli 2010"⟩
def chen13 : Paper := ⟨23600385, 2013, "Chen 2013"⟩
def lee16 : Paper := ⟨27190265, 2016, "Lee 2016"⟩
def yoon19 : Paper := ⟨30575269, 2019, "Yoon 2019"⟩
def staats18 : Paper := ⟨29324667, 2018, "Staats 2018"⟩
def abolaji18 : Paper := ⟨29935183, 2018, "Abolaji 2018"⟩
def lifeWfull : Statement := { lifeW with id := "lifeW+", evidence := lifeW.evidence ++
  [gruber07.pro .mechanistic, zarse10.pro .mechanistic, morselli10.pro .mechanistic, chen13.con .mechanistic,
   lee16.pro .mechanistic, yoon19.pro .mechanistic] }
def lifeFfull : Statement := { lifeF with id := "lifeF+", evidence := lifeF.evidence ++
  [staats18.con .mechanistic, abolaji18.pro .mechanistic] }

/-- S08. Worms with nine papers (seven for, two against): "unsupported" today, 49/66 for and 7/33
against, where the three named papers read "contested". Contested only in 2013 to 2015. -/
theorem worm_fuller : [2007, 2010, 2013, 2016, 2019, 2026].map (Core.row lifeWfull) =
    [(2007, 21 / 31, 7 / 31, .unsupported), (2010, 7 / 9, 7 / 45, .unsupported), (2013, 35 / 52, 7 / 26, .contested),
     (2016, 42 / 59, 14 / 59, .unsupported), (2019, 49 / 66, 7 / 33, .unsupported), (2026, 49 / 66, 7 / 33, .unsupported)] := by
  decide +kernel

/-- S09. Flies with four papers (two for, two against): still "contested". -/
theorem fly_fuller : [2007, 2018, 2026].map (Core.row lifeFfull) =
    [(2007, 7 / 17, 7 / 17, .contested), (2018, 14 / 31, 14 / 31, .contested), (2026, 14 / 31, 14 / 31, .contested)] := by
  decide +kernel

/-! ## Tables -/

/-- Year, then one row per item: PMID, original weight, effective weight. -/
def weights (v : World) (s : Statement) (ys : List Nat) : List (Nat × List (Nat × String × String)) :=
  ys.map fun y => (y, (v.itemTable y s).map fun (pmid, o, e, _) => (pmid, o.toDecimal, e.toDecimal))

#eval weights w actH [2003, 2005, 2009, 2013, 2026]
#eval weights w actSRT [2007, 2010, 2013, 2026]
#eval weights w sirW [2001, 2005, 2011, 2013, 2019]
#eval weights w resid [2011, 2013, 2019]
#eval weights w sirF [2004, 2009, 2011, 2012, 2013]
#eval IO.println (w.report 2005 actH)
#eval IO.println (w.report 2013 actH)
#eval IO.println (w.report 2011 sirW)
#eval IO.println (w.report 2019 sirW)
#eval IO.println (w.report 2019 resid)
#eval IO.println (w.report 2013 sirF)

end BioLean.Stress.Attack.Sirtuins
