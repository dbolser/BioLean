import BioLean.Proto.Attack
import BioLean.Stress.ChemiosmosisReal

/-!
# Program 11 case study `chemiosmosis09`: program 09 again, with attacks instead of an end year

Regression, historical. Kinds of attack: misidentification and non-replication. Data and cases:
`data/stress/11/chemiosmosis09/` (`record.tsv`, `attacks.tsv`, `cases.tsv`, written by
`scripts/stress/attack_chemiosmosis09.py`). The prototype is `BioLean/Proto/Attack.lean`; nothing in
it or in the core is changed here.

**The question.** On the real record (program 09) Slater's chemical intermediate is never refuted,
because seven reports of an intermediate keep counting. Program 09 retired them by date. Here a
report stops counting only because a paper attacks it. Is "Slater refuted" then reachable?

**The answer, pinned below.** No. With sourced attacks the intermediate is never `refuted`, in any
year (`S_never_refuted`); from 1967 to 1978 it is `contested`. Chemiosmosis is never `established`,
in any year (`C_never_established`), and is `contested` from 1965 to 1978: worse than today, where
it is `unsupported` from 1974 with more belief. Three reasons, each pinned:

* An undercut removes support and adds no disbelief (`S_no_disbelief`). The two 1964 papers that
  reassigned the phosphohistidine to succinate thiokinase were Slater's only refuting items. As an
  attack they cut two reports to a third of their weight and stop counting against him. On his own
  evidence he goes from `unsupported` (5/7) to `established` (353/423) in 1974 (`S_own_1974`).
* Disbelief in Slater then comes only from chemiosmosis, through the rivalry, and is capped by the
  belief chemiosmosis has on its own evidence (35/43 in 1978).
* Griffiths and Chaplain 1962 has no attacking paper that I could find, and the 1962 review
  (Lehninger; direction from memory in program 09) is not a report, so nothing attacks it. In the
  most generous world the review alone carries Slater (`review_carries_S`).

**The worlds.** The statements are program 09's, single entry (`Enc.single`), unchanged except
that a paper used as an attacker is entered once, on the attacker (program 03's rule): the two 1964
papers leave `S`, van der Bend 1985 leaves `W`.

* `w0`, today: no attacks. Equal to program 09 in every year pinned (`today_is_program09`).
* `wStrict`: six attacks whose direction was read in a title or an abstract. (Five as first
  written. The review of 2026-11-14 found the abstracts of Massey 1971 and Baeuerlein 1972 on CORE,
  so the Baeuerlein attack on Painter and Hunter moved here from `wAll`. No verdict changed.)
* `wAll`: `wStrict` plus two attacks (one paper, on Pinchot 1960 and 1962) whose direction is only
  from a machine summary of an abstract that could not be read (direction UNVERIFIED), two more
  papers on one attacker, and one borderline attack on Maloff 1978.
* `wBlanket`: `wAll` plus one sentence of the 1978 Nobel presentation speech, aimed at each of
  the seven reports. A reading, not a paper that names them; program 09 used the same sentence as
  a blanket retirement date.

The rivalry is read as in program 09: one step, from effective opinions (`World.rivalOpinionsAt`).
Written instead as two contradictions it is a cycle, and the verdict on chemiosmosis changes
(`cycle_changes_verdict`).

Headline verdicts and numbers are theorems closed by `decide +kernel`. Sweeps over every year
(leave one attack out, the no-memory worlds, the one-attack form of the rivalry, the middle world
in the all-years results) are pinned as theorems on the key years and checked in full by `#guard`,
which the interpreter evaluates, as in program 09. No `sorry`, no axiom. Decimals in comments are
truncated to three places. The file takes about five minutes to check: the kernel is slow on
28-item statements (see the report).

**Reviewed 2026-11-14** (section 15): no paper is entered on two statements; the headline survives
one step of evidence kind on any one item, program 09's dual entry, the Nobel sentence read as a
contradiction, and the phosphohistidine attack cut to its one mitochondrial paper. "Slater refuted"
appears a second way, again only with unverified material: dual entry plus the blanket world, from
1990. Van der Bend 1985 aimed at both Hitchens and Kell papers, not one, changes the 1985 verdict
on localised coupling.
-/

namespace BioLean.Stress.Attack.Chemiosmosis09
open BioLean BioLean.Proto.Attack Derivation
open BioLean.Stress.ChemiosmosisReal (Enc respChain oxphos vs)
open BioLean.Proto.ChemiosmosisReal (supRiv ernsterDates)

/-! ## 1. Statements: program 09's, each paper entered once -/

/-- Chemiosmosis (Mitchell), as program 09 has it. -/
def C : Statement := Enc.single.stmt .C
/-- The chemical intermediate (Slater) as program 09 has it: the two 1964 papers are refuting items. -/
def S0 : Statement := Enc.single.stmt .S
/-- The chemical intermediate without the two 1964 papers, which are entered on the attacker `PH`. -/
def S : Statement := { Enc.single with drop := [5871845, 5332854] }.stmt .S
/-- Localised coupling (Williams) as program 09 has it: van der Bend 1985 is a refuting item. -/
def W0 : Statement := Enc.single.stmt .W
/-- Localised coupling without van der Bend 1985, which is entered on the attacker `VB`. -/
def W : Statement := { Enc.single with drop := [2996506] }.stmt .W

def sid : String := "chemical intermediate"
def cid : String := "chemiosmotic"
def wid : String := "localised"

/-! ## 2. The attacking statements

`Claim` cannot say "that result was an artefact", so each attacker carries the claim its own papers
make. CHEBI:26048 and GO:0004775 were checked in program 09, CHEBI:16494 on OLS4 on 2026-11-14.
Entities marked `BLN:` have no checked CURIE. Experiments are `.inVitro` (1/2), as in program 09.
Notes are short on purpose (`World.problems` compares them); titles, journals and the sentences
quoted are in `data/stress/11/chemiosmosis09/record.tsv` and `attacks.tsv`. -/

def pHis : Entity .chemical := ⟨"CHEBI:26048", "phospho-L-histidine"⟩
def sucLigase : Entity .function := ⟨"GO:0004775", "succinate-CoA ligase (ADP-forming) activity"⟩
def lipoate : Entity .chemical := ⟨"CHEBI:16494", "lipoic acid"⟩
def sulfane : Entity .chemical :=
  ⟨"BLN:sulfane-impurity", "sulfane-sulfur impurity of commercial glutathione disulfide (no checked CURIE)"⟩
def cytcReduction : Entity .process :=
  ⟨"BLN:cytc-reduction-by-GSH", "reduction of cytochrome c by glutathione (no checked CURIE)"⟩
def hunterATP : Entity .process :=
  ⟨"BLN:hunter-model-ATP", "ATP formation in the Painter and Hunter model system (no checked CURIE)"⟩
def adenylateKinase : Entity .function :=
  ⟨"BLN:adenylate-kinase-like", "adenylate-kinase-like reaction (no checked CURIE)"⟩
def pinchotATP : Entity .process :=
  ⟨"BLN:pinchot-ATP", "ATP formation from the soluble Alcaligenes faecalis intermediate (no checked CURIE)"⟩
def adpPiExchange : Entity .function := ⟨"BLN:ADP-Pi-exchange", "catalytic ADP-Pi exchange (no checked CURIE)"⟩
def brLiposome : Entity .component :=
  ⟨"BLN:bR-ATP-synthase-liposome", "liposome with bacteriorhodopsin and ATP synthase, no specific contact (no checked CURIE)"⟩
def localSignature : Entity .phenotype :=
  ⟨"BLN:localized-coupling-signature", "kinetic result read as localized coupling (no checked CURIE)"⟩
def giantMito : Entity .component :=
  ⟨"BLN:cuprizone-megamitochondrion", "cuprizone-induced giant mitochondrion (no checked CURIE)"⟩
def coupledState : Entity .phenotype := ⟨"BLN:coupled-state", "coupled state on isolation (no checked CURIE)"⟩

/-- MISIDENTIFICATION. The bound phosphohistidine of mitochondria belongs to succinate thiokinase.
Both papers are from Boyer's own laboratory. Direction from the titles; neither has an abstract.
Checked at review: the reference list of Mitchell RA 1964 (Europe PMC) holds Boyer 1962 and Peter
1963, the two reports attacked; two independent reviews say the same (Kalagiri and Hunter 2021,
PMID 34624072: "Subsequent studies showed that the protein harboring pHis was succinyl Co-A
synthetase"; Fuhs and Hunter 2017, PMID 28129587). Kreil and Boyer 1964 is on the E. coli enzyme
and cites neither report: it supports the statement, not the aim. With that paper left out no
verdict moves (`ph_one_paper`). -/
def PH : Statement where
  id := "phosphohistidine belongs to succinate thiokinase"
  text := "The bound phosphohistidine of mitochondria is the phosphoenzyme of succinate thiokinase (substrate-level), not an intermediate of oxidative phosphorylation"
  claim := .effect pHis .pos (.activity sucLigase)
  evidence := [
    { pmid := 5871845, year := 1964, kind := .inVitro,
      note := "Mitchell RA 1964, BBRC 16:545; direction from the title" },
    { pmid := 5332854, year := 1964, kind := .inVitro,
      note := "Kreil G 1964, BBRC 16:551; direction from the title" }]

/-- ARTEFACT. The "GSSG catalysis" of Painter and Hunter 1970 is an impurity. Direction from the
abstract (read at review on CORE, which holds the University of Michigan Deep Blue record): the
effect "has been shown to be due to S0-containing impurities; GSSG itself has no stimulatory
effect". It undercuts the reading of the reaction, not the phosphorylation itself; it cites the
four companion papers of the Science report, not that report. -/
def GS : Statement where
  id := "GSSG catalysis is a sulfane impurity"
  text := "Sulfane-sulfur impurities in commercial oxidized glutathione, not glutathione disulfide, catalyse the reduction of cytochrome c by glutathione"
  claim := .effect sulfane .pos (.process cytcReduction)
  evidence := [
    { pmid := 5543955, year := 1971, kind := .inVitro,
      note := "Massey V 1971, BBRC 42:730; direction from the abstract (CORE)" }]

/-- NON-REPLICATION, and a disputed attacker. Lipoic acid is not needed for membrane energy
transduction. For: Singh and Bragg 1978. Against: Partis, Hyams and Griffiths 1977, the report the
1978 paper answers. Both directions from the titles. One for, one against: strength 1/3. -/
def LA : Statement where
  id := "lipoic acid is not involved"
  text := "Lipoic acid is not involved in membrane-associated energy transduction"
  claim := .noEffect lipoate (.process oxphos)
  evidence := [
    { pmid := 323052, year := 1977, kind := .inVitro, polarity := .refutes,
      note := "Partis MD 1977, FEBS Lett 75:47; direction from the title; against this statement" },
    { pmid := 350226, year := 1978, kind := .inVitro,
      note := "Singh AP 1978, BBRC 81:161; direction from the title" }]

/-- `LA` with two further papers. Direction of both UNVERIFIED: from a machine summary
(Semantic Scholar) of an abstract the publisher withholds. -/
def LA3 : Statement :=
  { LA with evidence := LA.evidence ++ [
    { pmid := 341888, year := 1977, kind := .inVitro,
      note := "Haddock BA 1977, BBRC 79:1150; direction UNVERIFIED (machine summary)" },
    { pmid := 34529, year := 1979, kind := .inVitro,
      note := "Singh AP 1979, FEBS Lett 98:21; direction UNVERIFIED (machine summary)" }] }

/-- ARTEFACT. Painter and Hunter's ATP comes from an adenylate-kinase-like reaction. Direction from
the abstract (read at review on CORE; the first author took it from a machine summary and marked it
UNVERIFIED): the ATP "is due to a adenylate kinase like reaction rather than to an oxidatively
linked phosphorylation. This has been concluded from experiments using 14C-ADP in Painter and
Hunter's system". It is about the ATP-forming step (companion paper II, PMID 5474790); the Science
report in the record describes ADP formed from AMP. That it bears on the Science report is a
reading of "Hunter's model system". -/
def AK : Statement where
  id := "Hunter's ATP is adenylate kinase"
  text := "ATP formed in the Painter and Hunter model system comes from an adenylate-kinase-like reaction, not from an oxidatively linked phosphorylation"
  claim := .effect adenylateKinase .pos (.process hunterATP)
  evidence := [
    { pmid := 5029859, year := 1972, kind := .inVitro,
      note := "Baeuerlein E 1972, BBRC 47:1088; direction from the abstract (CORE)" }]

/-- MISIDENTIFICATION. Pinchot's ATP-forming reaction is a catalytic exchange. Direction UNVERIFIED:
from a machine summary; no abstract was found on Europe PMC, OpenAlex, Crossref or CORE. Its
reference list names Pinchot 1960 and Pinchot and Salmon 1966, not the 1962 paper: the aim at
Pinchot 1962 is an inference. -/
def EX : Statement where
  id := "Pinchot's reaction is an ADP-Pi exchange"
  text := "The Alcaligenes faecalis reaction believed to form ATP from a high-energy intermediate is a catalytic ADP-Pi exchange"
  claim := .effect adpPiExchange .pos (.process pinchotATP)
  evidence := [
    { pmid := 4333687, year := 1972, kind := .inVitro,
      note := "Adolfsen R 1972, Arch Biochem Biophys 148:185; direction UNVERIFIED (machine summary)" }]

/-- INADEQUATE METHOD (CH-41). Van der Bend 1985: liposomes with no specific contact between pump
and synthase give the results read as localized coupling, all but one. Direction from the abstract.
Its reference list holds both Hitchens and Kell papers of the record (1982 and 1983). -/
def VB : Statement where
  id := "localized signatures without localized coupling"
  text := "Liposomes with bacteriorhodopsin and ATP synthase and no specific contact give the kinetic results read as localized coupling, all but one"
  claim := .rel Rel.locatedIn localSignature brLiposome
  evidence := [
    { pmid := 2996506, year := 1985, kind := .inVitro,
      note := "Van der Bend RL 1985, Biochem J 230:543; direction from the abstract" }]

/-- BORDERLINE. Petronilli and Zoratti 1990: cuprizone giant mitochondria are hard to isolate
coupled. The abstract names no report; that it bears on Maloff 1978, which it cites, is the first
author's reading. Review: the words "bears on the validity of literature reports" are said of the
finding that the properties do not depend on size, which can be read for those reports as well as
against them. The direction of this attack is not settled by the abstract. -/
def MG : Statement where
  id := "giant mitochondria are labile"
  text := "Cuprizone giant mitochondria from fully affected livers are labile and hard to isolate in a coupled state"
  claim := .notRel Rel.locatedIn coupledState giantMito
  evidence := [
    { pmid := 2249978, year := 1990, kind := .inVitro,
      note := "Petronilli V 1990, J Bioenerg Biomembr 22:663; abstract read; target is my reading" }]

/-- BLANKET. One sentence of the 1978 Nobel presentation speech, read as bearing on every reported
intermediate. Not a paper (PMID 0); `.textbook`, 4/5, as program 09 enters the same speech. -/
def NB : Statement where
  id := "no evidence for any intermediate (Nobel 1978)"
  text := "No experimental evidence could be obtained for the chemical-intermediate hypotheses"
  claim := .noEffect BioLean.Stress.ChemiosmosisReal.cI (.process oxphos)
  evidence := [
    { pmid := 0, year := 1978, kind := .textbook,
      note := "Ernster L 1978, Nobel presentation speech: 'no experimental evidence could be obtained for these hypotheses'" }]

/-! ## 3. The worlds -/

/-- Program 09's rivalry on today's statements. -/
def rivalry0 : Rivalry := ⟨[C, S0], by decide⟩
/-- The same rivalry on the statements of the attack worlds. -/
def rivalry : Rivalry := ⟨[C, S], by decide⟩

/-- TODAY: no attacks. The 1964 papers refute `S0`; van der Bend refutes `W0`. The rivalry is passed
to `World.rivalOpinionsAt` by hand, not stored in the world: the evaluator does not read it. -/
def w0 : World where
  statements := [C, S0, W0]

def aPH1 : Attack := .undercut "ph>boyer62" PH sid 14014715
def aPH2 : Attack := .undercut "ph>peter63" PH sid 13942705
def aGS : Attack := .undercut "gs>painter70" GS sid 5507209
def aLA : Attack := .undercut "la>griffiths76" LA sid 138419
def aVB : Attack := .undercut "vb>hitchens82" VB wid 6293600
def aAK : Attack := .undercut "ak>painter70" AK sid 5507209

/-- STRICT: every attack's direction read in a title or an abstract. -/
def wStrict : World where
  statements := [C, S, W]
  attacks := [aPH1, aPH2, aGS, aAK, aLA, aVB]

def aEX1 : Attack := .undercut "ex>pinchot60" EX sid 16590695
def aEX2 : Attack := .undercut "ex>pinchot62" EX sid 13943645
def aLA3 : Attack := .undercut "la>griffiths76" LA3 sid 138419
def aMG : Attack := .undercut "mg>maloff78" MG cid 670292

/-- ALL: the strict attacks, those whose direction is UNVERIFIED (`aEX1`, `aEX2`, and the two
extra papers in `LA3`), and the borderline `aMG`. -/
def wAll : World where
  statements := [C, S, W]
  attacks := [aPH1, aPH2, aGS, aAK, aEX1, aEX2, aLA3, aVB, aMG]

/-- The seven reports of an intermediate: Pinchot 1960 and 1962, Griffiths and Chaplain 1962, Boyer
1962, Peter 1963, Painter and Hunter 1970, Griffiths 1976. -/
def reports : List Nat := [16590695, 13943645, 13901866, 14014715, 13942705, 5507209, 138419]

/-- BLANKET: `wAll` plus the Nobel sentence aimed at each of the seven reports. -/
def wBlanket : World where
  statements := [C, S, W]
  attacks := wAll.attacks ++ reports.map fun p => .undercut s!"nobel>{p}" NB sid p

/-! ## 4. Reading helpers -/

/-- 1961 to 1978. -/
def years : List Nat := List.range' 1961 18

/-- The verdicts of the two rivals in `y`, chemiosmosis first: attacks, then the rivalry. -/
def rivalVerdicts (w : World) (r : Rivalry) (y : Nat) : List Verdict :=
  (w.rivalOpinionsAt y r).map (·.2.verdict)

/-- Belief and disbelief of the two rivals in `y`, chemiosmosis first. -/
def rivalNums (w : World) (r : Rivalry) (y : Nat) : List (ℚ × ℚ) :=
  (w.rivalOpinionsAt y r).map fun p => (p.2.belief, p.2.disbelief)

/-- A by-year list cut down to the years in which the value changes. -/
def changes {α : Type} [DecidableEq α] (l : List (Nat × α)) : List (Nat × α) :=
  l.foldl (fun acc p =>
    match acc.getLast? with
    | some q => if q.2 = p.2 then acc else acc ++ [p]
    | none => [p]) []

def verdictName : Verdict → String
  | .established => "established" | .contested => "contested"
  | .refuted => "refuted" | .unsupported => "unsupported"

/-- Belief / disbelief, truncated to three decimals, and the verdict. -/
def cellOf (o : Opinion) : String := s!"{o.belief.toDecimal}/{o.disbelief.toDecimal} {verdictName o.verdict}"

/-- One line per year: each rival on its own evidence (attacks counted), then under the rivalry. -/
def table (w : World) (r : Rivalry) (ys : List Nat) : String :=
  "\n".intercalate (ys.map fun y =>
    s!"{y}  own: {r.rivals.map fun s => cellOf (w.opinionAt y s)}  " ++
      s!"under the rivalry: {(w.rivalOpinionsAt y r).map fun p => cellOf p.2}")

/-! ## 5. The data is clean -/

/-- No dangling aim, no duplicate, no cycle. The one note is the borderline attack on Maloff 1978,
a refuting item of chemiosmosis. -/
theorem clean :
    w0.problems = [] ∧ wStrict.problems = [] ∧ wAll.problems = [] ∧ wBlanket.problems = []
      ∧ wStrict.notes = []
      ∧ wAll.notes = ["chemiosmotic: a refuting item is undercut, so belief can rise above its own evidence"]
      ∧ wBlanket.notes = wAll.notes
      ∧ wStrict.layered = true ∧ wAll.layered = true ∧ wBlanket.layered = true := by
  decide +kernel

/-! ## 6. Regression: with no attacks this is program 09 -/

/-- TODAY equals program 09's single-entry rivalry, 1961 to 1978 and in 2020. -/
theorem today_is_program09 :
    (years ++ [2020]).map (rivalNums w0 rivalry0) =
      (years ++ [2020]).map fun y =>
        (Enc.single.two.opinionsAt y).map fun (p : Statement × Opinion) => (p.2.belief, p.2.disbelief) := by
  decide +kernel

/-! ## 7. Verdicts by year, 1961 to 1978: chemiosmosis first, then Slater -/

/-- TODAY (program 09): Slater contested from 1964; chemiosmosis contested 1965 to 1973, then
unsupported. -/
theorem timeline_today :
    changes (years.map fun y => (y, rivalVerdicts w0 rivalry0 y)) =
      [(1961, [.unsupported, .unsupported]), (1962, [.refuted, .established]),
       (1964, [.unsupported, .contested]), (1965, [.contested, .contested]),
       (1974, [.unsupported, .contested])] := by decide +kernel

/-- STRICT attacks: both contested from 1967 to 1978. Slater is not refuted in any year and
chemiosmosis is not established in any year. -/
theorem timeline_strict :
    changes (years.map fun y => (y, rivalVerdicts wStrict rivalry y)) =
      [(1961, [.unsupported, .unsupported]), (1962, [.refuted, .established]),
       (1964, [.unsupported, .unsupported]), (1965, [.contested, .contested]),
       (1966, [.contested, .unsupported]), (1967, [.contested, .contested])] := by decide +kernel

/-- ALL attacks: the same verdicts as STRICT in every year. -/
theorem timeline_all :
    years.map (rivalVerdicts wAll rivalry) = years.map (rivalVerdicts wStrict rivalry) := by
  decide +kernel

/-- BLANKET: in 1978, the year of the speech, chemiosmosis becomes unsupported and Slater stays
contested. Before 1978 the Nobel sentence has no strength, so the verdicts are those of ALL
(`#guard`). -/
theorem timeline_blanket : rivalVerdicts wBlanket rivalry 1978 = [.unsupported, .contested] := by
  decide +kernel

#guard years.dropLast.map (rivalVerdicts wBlanket rivalry) = years.dropLast.map (rivalVerdicts wAll rivalry)

/-- END YEAR, as program 09 emulates it (`supRiv ernsterDates`: the phosphohistidine pair retired
from 1964, the other five reports from 1978): Slater contested until 1977, unsupported in 1978. -/
theorem timeline_end_year :
    changes (years.map fun y => (y, vs (supRiv ernsterDates Enc.single.two y))) =
      [(1961, [.unsupported, .unsupported]), (1962, [.refuted, .established]),
       (1964, [.contested, .contested]), (1969, [.unsupported, .contested]),
       (1970, [.contested, .contested]), (1971, [.unsupported, .contested]),
       (1978, [.unsupported, .unsupported])] := by decide +kernel

#eval IO.println ("TODAY\n" ++ table w0 rivalry0 years)
#eval IO.println ("STRICT\n" ++ table wStrict rivalry years)
#eval IO.println ("ALL\n" ++ table wAll rivalry years)
#eval IO.println ("BLANKET\n" ++ table wBlanket rivalry years)

/-! ## 8. Key numbers -/

/-- 1965, 1974 and 1978 under the rivalry: TODAY, then STRICT. Chemiosmosis has less belief and
more disbelief with the attacks than without, in each of the three years. -/
theorem key_numbers :
    [1965, 1974, 1978].map (rivalNums w0 rivalry0) =
        [[(18 / 37, 13 / 37), (13 / 25, 2 / 5)], [(26 / 37, 9 / 37), (45 / 89, 38 / 89)],
         [(105 / 146, 35 / 146), (68 / 127, 51 / 127)]]
      ∧ [1965, 1974, 1978].map (rivalNums wStrict rivalry) =
        [[(30 / 89, 49 / 89), (49 / 89, 30 / 89)], [(910 / 1473, 493 / 1473), (1059 / 2179, 910 / 2179)],
         [(1225 / 1893, 598 / 1893), (1552 / 3057, 1225 / 3057)]] := by decide +kernel

/-- 1977, the best year for chemiosmosis. Own evidence 35/41, established. Under the rivalry:
TODAY 3/4 with disbelief 29/140, unsupported; STRICT 0.659 / 0.303, contested; ALL 0.708 / 0.251,
contested. -/
theorem key_numbers_1977 :
    ((C.opinionAt 1977).belief, (C.opinionAt 1977).verdict) = (35 / 41, .established)
      ∧ rivalNums w0 rivalry0 1977 = [(3 / 4, 29 / 140), (51 / 104, 47 / 104)]
      ∧ rivalNums wStrict rivalry 1977 = [(1225 / 1858, 563 / 1858), (1269 / 2704, 1225 / 2704)]
      ∧ rivalNums wAll rivalry 1977 = [(3675 / 5189, 1304 / 5189), (884 / 2319, 1225 / 2319)] := by
  decide +kernel

/-- 1978 in the two wider worlds. ALL: chemiosmosis 0.685 / 0.275, Slater 0.429 / 0.464.
BLANKET: chemiosmosis 0.749 / 0.208, Slater 0.257 / 0.604. -/
theorem key_numbers_1978 :
    rivalNums wAll rivalry 1978 = [(1225 / 1788, 493 / 1788), (1132 / 2637, 1225 / 2637)]
      ∧ rivalNums wBlanket rivalry 1978 =
        [(2256345 / 3012364, 627085 / 3012364), (961132 / 3733213, 2256345 / 3733213)] := by
  decide +kernel

/-- END YEAR (program 09's emulations), for the cases. Checked dates: 1965 chemiosmosis 6/11 with
disbelief 3/11; 1978 chemiosmosis 35/44, Slater 12/71 with disbelief 51/71. The phosphohistidine
pair retired: Slater's own evidence in 1974 is 11/17 with disbelief 4/17, unsupported. -/
theorem end_year_numbers :
    [1965, 1978].map (fun y => (supRiv ernsterDates Enc.single.two y).opinions.map
        fun (p : Statement × Opinion) => (p.2.belief, p.2.disbelief)) =
      [[(6 / 11, 3 / 11), (3 / 7, 10 / 21)], [(35 / 44, 7 / 44), (12 / 71, 51 / 71)]]
      ∧ (let o := (BioLean.Proto.ChemiosmosisReal.supersede BioLean.Proto.ChemiosmosisReal.phosphoHis 1974
            (S0.asOf 1974)).opinion
         (o.belief, o.disbelief, o.verdict)) = (11 / 17, 4 / 17, .unsupported) := by decide +kernel

-- Program 09's numbers quoted in cases.tsv, as it prints them.
#guard (supRiv ernsterDates Enc.single.two 1977).opinions.map (cellOf ·.2) =
  ["0.772/0.183 unsupported", "0.423/0.510 contested"]
#guard (supRiv BioLean.Proto.ChemiosmosisReal.phosphoBoth Enc.single.two 1974).opinions.map (cellOf ·.2) =
  ["0.604/0.348 contested", "0.507/0.400 contested"]

/-! ## 9. Why Slater is not refuted -/

/-- Slater on his own evidence in 1974. Today: 5/7 with disbelief 4/21, unsupported. With the
strict attacks: 353/423 (0.834) with no disbelief, ESTABLISHED. The attacks took away all of his
disbelief (2 pseudo-counts) and a third of his support (2.5 of 7.5). With all attacks: 779/989,
unsupported. -/
theorem S_own_1974 :
    ((S0.opinionAt 1974).belief, (S0.opinionAt 1974).disbelief, (S0.opinionAt 1974).verdict)
        = (5 / 7, 4 / 21, .unsupported)
      ∧ (wStrict.numsAt 1974 S, wStrict.verdictAt 1974 S) = ((353 / 423, 0), .established)
      ∧ (wAll.numsAt 1974 S, wAll.verdictAt 1974 S) = ((779 / 989, 0), .unsupported) := by
  decide +kernel

/-- On his own evidence, strict attacks counted, Slater is established in every year 1962 to 1978. -/
theorem S_own_established :
    changes (years.map fun y => (y, wStrict.verdictAt y S)) = [(1961, .unsupported), (1962, .established)] := by
  decide +kernel

/-- Undercuts never add disbelief: in no year does Slater's own evidence, attacks counted, carry
any (`World.forall_opinionAt`). -/
theorem S_no_disbelief (year : Nat) : (wStrict.opinionAt year S).disbelief = 0 :=
  World.forall_opinionAt wStrict (P := (·.disbelief = 0)) (by decide +kernel) year

/-- The attacks never raise Slater above his un-attacked evidence, in any year, in the widest world. -/
theorem S_never_above (y : Nat) : (wBlanket.opinionAt y S).belief ≤ (S.opinionAt y).belief :=
  World.opinionAt_belief_le wBlanket y S (by decide +kernel)

/-- The world with the rivalry's effect on Slater written as one attack: chemiosmosis contradicts
him. No cycle, so `World.forall_opinionAt` reaches every year. -/
def withC (w : World) : World := w.add (.contradict "C>S" C sid)
/-- The same for chemiosmosis: Slater contradicts it. -/
def withS (w : World) : World := w.add (.contradict "S>C" S cid)

/-- That one attack gives exactly the rivalry's opinion. Pinned here for STRICT in 1965 and 1978;
checked by `#guard` below in every year in which anything changes, in all three worlds, with
`problems = []` for each of the six worlds. -/
theorem one_attack_is_the_rivalry :
    ∀ y ∈ [1965, 1978],
      (rivalNums wStrict rivalry y)[1]? = some ((withC wStrict).numsAt y S)
        ∧ (rivalNums wStrict rivalry y)[0]? = some ((withS wStrict).numsAt y C) := by
  decide +kernel

#guard [wStrict, wAll, wBlanket].all fun w =>
  (withC w).problems.isEmpty && (withS w).problems.isEmpty && (withC w).layered && (withS w).layered &&
  ((withC w).years.all fun y => (rivalNums w rivalry y)[1]? == some ((withC w).numsAt y S)) &&
  ((withS w).years.all fun y => (rivalNums w rivalry y)[0]? == some ((withS w).numsAt y C))

/-- SLATER IS NEVER REFUTED, in any year: not with the strict attacks, and not with every attack
and the Nobel sentence added. (The world in between, all attacks without the sentence: `#guard`
below, on the same list of years.) -/
theorem S_never_refuted (year : Nat) :
    ((withC wStrict).opinionAt year S).verdict ≠ .refuted
      ∧ ((withC wBlanket).opinionAt year S).verdict ≠ .refuted :=
  ⟨World.forall_opinionAt (withC wStrict) (P := (·.verdict ≠ .refuted)) (by decide +kernel) year,
   World.forall_opinionAt (withC wBlanket) (P := (·.verdict ≠ .refuted)) (by decide +kernel) year⟩

#guard (0 :: (withC wAll).yearsFor S).all fun y => ((withC wAll).opinionAt y S).verdict != .refuted

/-- CHEMIOSMOSIS IS NEVER ESTABLISHED, in any year, with the strict attacks. With all of them, and
with the Nobel sentence too, the same holds: `#guard` below, on the same list of years. -/
theorem C_never_established (year : Nat) : ((withS wStrict).opinionAt year C).verdict ≠ .established :=
  World.forall_opinionAt (withS wStrict) (P := (·.verdict ≠ .established)) (by decide +kernel) year

#guard [wAll, wBlanket].all fun w =>
  (0 :: (withS w).yearsFor C).all fun y => ((withS w).opinionAt y C).verdict != .established

/-- The same worlds without the 1962 review (Lehninger; direction from memory in program 09). -/
def Sl : Statement := { Enc.single with drop := [5871845, 5332854, 14463786] }.stmt .S
def rivalryL : Rivalry := ⟨[C, Sl], by decide⟩
def wBlanketL : World := { wBlanket with statements := [C, Sl, W] }

/-- THE REVIEW CARRIES SLATER. In the widest world in 1978 the seven reports are down to between
1/40 and 1/10 each, and Slater's own belief is still 0.650, because the 1962 review keeps its 3/5:
nothing attacks a review when the reports it surveyed are undercut. Without the review his own
belief is 0.266, chemiosmosis is established (0.8004) and Slater is unsupported (0.063 / 0.762),
still not refuted. -/
theorem review_carries_S :
    wBlanket.numsAt 1978 S = (240283 / 369217, 0)
      ∧ wBlanketL.numsAt 1978 Sl = (23441 / 87908, 0)
      ∧ rivalNums wBlanketL rivalryL 1978 =
        [(322335 / 402709, 433684 / 2818963), (187528 / 2959609, 2256345 / 2959609)]
      ∧ rivalVerdicts wBlanketL rivalryL 1978 = [.established, .unsupported] := by decide +kernel

#guard wBlanketL.problems.isEmpty

/-! ## 10. Per item: original weight against effective weight

Each line: PMID, year, side, original weight, effective weight, the attacks that undercut it with
their strengths. -/

#eval IO.println (wStrict.report 1963 S)
#eval IO.println (wStrict.report 1978 S)
#eval IO.println (wAll.report 1978 S)
#eval IO.println (wBlanket.report 1978 S)

/-- STRICT, 1978. Rows: PMID, original weight, effective weight, attacks. The phosphohistidine pair
is down from 1/2 to 1/6; Painter and Hunter to 1/8 (two attackers multiply); Griffiths 1976 to 1/3,
because its attacker is itself disputed. Pinchot 1960 and 1962, Griffiths and Chaplain 1962 and the
1962 review are untouched. -/
theorem S_items_strict_1978 :
    wStrict.itemTable 1978 S =
      [(13111237, 0, 0, []), (16590695, 1 / 2, 1 / 2, []), (13943645, 1 / 2, 1 / 2, []),
       (13901866, 1 / 2, 1 / 2, []), (14014715, 1 / 2, 1 / 6, ["ph>boyer62"]), (14463786, 3 / 5, 3 / 5, []),
       (13942705, 1 / 2, 1 / 6, ["ph>peter63"]), (5507209, 1 / 2, 1 / 8, ["gs>painter70", "ak>painter70"]),
       (138419, 1 / 2, 1 / 3, ["la>griffiths76"])] := by decide +kernel

/-- ALL, 1978. Pinchot 1960 and 1962 are down to 1/4, Griffiths 1976 to 1/4. Griffiths and Chaplain
1962 and the review are still untouched. -/
theorem S_items_all_1978 :
    wAll.itemTable 1978 S =
      [(13111237, 0, 0, []), (16590695, 1 / 2, 1 / 4, ["ex>pinchot60"]), (13943645, 1 / 2, 1 / 4, ["ex>pinchot62"]),
       (13901866, 1 / 2, 1 / 2, []), (14014715, 1 / 2, 1 / 6, ["ph>boyer62"]), (14463786, 3 / 5, 3 / 5, []),
       (13942705, 1 / 2, 1 / 6, ["ph>peter63"]), (5507209, 1 / 2, 1 / 8, ["gs>painter70", "ak>painter70"]),
       (138419, 1 / 2, 1 / 4, ["la>griffiths76"])] := by decide +kernel

/-- BLANKET, 1978 (PMID, effective weight): every report between 1/40 and 1/10; the review at 3/5. -/
theorem S_items_blanket_1978 :
    (wBlanket.itemTable 1978 S).map (fun r => (r.1, r.2.2.1)) =
      [(13111237, 0), (16590695, 1 / 20), (13943645, 1 / 20), (13901866, 1 / 10), (14014715, 1 / 30),
       (14463786, 3 / 5), (13942705, 1 / 30), (5507209, 1 / 40), (138419, 1 / 20)] := by decide +kernel

/-- The strengths of the attacks by year. The lipoic-acid attack has none in 1977 (one paper,
against it), 1/3 from 1978 with one paper each way; with the unverified papers 1/3, 1/2 and 3/5. -/
theorem strengths_by_year :
    wStrict.strengths 1977 =
        [("ph>boyer62", 2 / 3), ("ph>peter63", 2 / 3), ("gs>painter70", 1 / 2), ("ak>painter70", 1 / 2),
         ("la>griffiths76", 0), ("vb>hitchens82", 0)]
      ∧ wStrict.strengths 1985 =
        [("ph>boyer62", 2 / 3), ("ph>peter63", 2 / 3), ("gs>painter70", 1 / 2), ("ak>painter70", 1 / 2),
         ("la>griffiths76", 1 / 3), ("vb>hitchens82", 1 / 2)]
      ∧ [1977, 1978, 1979].map (fun y => (wAll.strengths y).lookup "la>griffiths76") =
        [some (1 / 3), some (1 / 2), some (3 / 5)] := by decide +kernel

/-! ## 11. Timing: no date is typed in -/

/-- Before 1964, the year of the first attacking paper, Slater's evidence is untouched. -/
theorem S_before_1964 (y : Nat) (h : y < 1964) : wBlanket.opinionAt y S = S.opinionAt y :=
  World.opinionAt_before wBlanket y S fun a ha hs e he =>
    lt_of_lt_of_le h
      ((by decide : ∀ a ∈ wBlanket.attacks, a.aimsAt S = true → ∀ e ∈ a.stmt.evidence, 1964 ≤ e.year) a ha hs e he)

/-- Painter and Hunter 1970 counts in full in 1970, at half of that from 1971 (Massey) and at a
quarter of that from 1972 (Baeuerlein), in both worlds. Boyer 1962 counts in full in 1963. -/
theorem attack_timing :
    [1970, 1971, 1972].map (fun y => ((wStrict.itemTable y S).filter (·.1 == 5507209)).map (·.2.2.1)) =
        [[1 / 2], [1 / 4], [1 / 8]]
      ∧ [1970, 1971, 1972].map (fun y => ((wAll.itemTable y S).filter (·.1 == 5507209)).map (·.2.2.1)) =
        [[1 / 2], [1 / 4], [1 / 8]]
      ∧ [1963, 1964].map (fun y => ((wStrict.itemTable y S).filter (·.1 == 14014715)).map (·.2.2.1)) =
        [[1 / 2], [1 / 6]] := by decide +kernel

/-! ## 12. CH-41: van der Bend 1985 as an undercutter -/

#eval IO.println (w0.report 1985 W0)
#eval IO.println (wStrict.report 1985 W)

/-- Expressible. Hitchens and Kell 1982 (dual-inhibitor titration, which the liposomes reproduce)
goes from 1/2 to 1/4. Hitchens and Kell 1983 (uncoupler with an ATP synthase inhibitor, the one test
the liposomes did not reproduce) keeps 1/2. Review: the split is cleaner than the abstracts. The
1982 paper also titrates an uncoupler against an ATP synthase inhibitor (the test not reproduced),
and the 1983 paper also restricts electron flow (a test that was). Which paper the attack is aimed
at is curation, and it decides the 1985 verdict (`vdb_both_papers`). -/
theorem vdb_items :
    ((wStrict.itemTable 1985 W).filter fun r => r.1 == 6293600 || r.1 == 6870853) =
      [(6293600, 1 / 2, 1 / 4, ["vb>hitchens82"]), (6870853, 1 / 2, 1 / 2, [])] := by decide +kernel

/-- Localised coupling in 1985. Today, van der Bend as a refutation: 4/11 with disbelief 5/11.
As an undercut: 8/23 with disbelief 9/23. Left out altogether: 4/9 with disbelief 1/3. The
undercut adds no disbelief: 9/23 is what the one remaining refuting item gives against less
support. -/
theorem vdb_W_1985 :
    ((W0.opinionAt 1985).belief, (W0.opinionAt 1985).disbelief) = (4 / 11, 5 / 11)
      ∧ wStrict.numsAt 1985 W = (8 / 23, 9 / 23)
      ∧ ((W.opinionAt 1985).belief, (W.opinionAt 1985).disbelief) = (4 / 9, 1 / 3)
      ∧ changes ([1984, 1985, 1994, 2020].map fun y => (y, wStrict.verdictAt y W)) =
        [(1984, .unsupported), (1985, .contested), (1994, .unsupported)] := by decide +kernel

/-- The undercut never lifts localised coupling above its un-attacked evidence. -/
theorem vdb_never_above (y : Nat) : (wStrict.opinionAt y W).belief ≤ (W.opinionAt y).belief :=
  World.opinionAt_belief_le wStrict y W (by decide +kernel)

/-! ## 13. What goes wrong -/

/-- The world without one attack. -/
def without (w : World) (id : String) : World := { w with attacks := w.attacks.filter (·.id != id) }

/-- The attacks which, left out alone, change a rival's verdict in `y`. -/
def flips (w : World) (r : Rivalry) (y : Nat) : List String :=
  (w.attacks.filter fun a => rivalVerdicts (without w a.id) r y != rivalVerdicts w r y).map (·.id)

/-- LEAVE ONE OUT. No single strict attack decides a verdict on either rival in 1978. -/
theorem no_attack_decides : flips wStrict rivalry 1978 = [] := by decide +kernel

-- ... nor in any year 1961 to 1978, in any of the three worlds.
#guard [wStrict, wAll, wBlanket].all fun w => years.all fun y => (flips w rivalry y).isEmpty

/-- ... but a verdict can sit on a threshold. ALL, 1977: disbelief in chemiosmosis is 1304/5189,
0.0013 over 1/4, so it is contested, not unsupported. -/
theorem knife_edge_1977 : (1304 : ℚ) / 5189 - 1 / 4 = 27 / 20756 := by norm_num

/-- THE RIVALRY AS TWO CONTRADICTIONS is a cycle. -/
def wCycle : World := { wStrict with attacks := wStrict.attacks ++ Attack.rivals rivalry }

theorem cycle_found :
    wCycle.layered = false
      ∧ wCycle.cycles = [["chemical intermediate>chemiosmotic", "chemiosmotic>chemical intermediate"]]
      ∧ wCycle.sparesAttackers = true ∧ wCycle.spares C = true ∧ wCycle.spares S = true
      ∧ wCycle.depth = 9 := by decide +kernel

-- `problems` on a world that holds one 28-item statement twice costs the kernel about 50 s, so here
-- it is checked by the interpreter.
#guard wCycle.problems.isEmpty

/-- The bracket on belief in 1978 (rounds 9 and 8): chemiosmosis between 0.7678 and 0.7681,
Slater between 0.5624 and 0.5638. -/
theorem cycle_bracket_1978 :
    wCycle.bracketAt 1978 C = (157308574675 / 204880061259, 210825700105475 / 274484715277483)
      ∧ wCycle.bracketAt 1978 S = (12349848943369552 / 21956813978081457, 5807620472 / 10302151177) := by
  decide +kernel

/-- Every round from the eighth on stays inside it (`World.opinionAtN_between`). -/
theorem cycle_between (m : Nat) (hm : 8 ≤ m) :
    157308574675 / 204880061259 ≤ (wCycle.opinionAtN m 1978 C).belief
      ∧ (wCycle.opinionAtN m 1978 C).belief ≤ 210825700105475 / 274484715277483 := by
  have e := cycle_bracket_1978.1
  have e1 : (wCycle.opinionAtN 9 1978 C).belief = 157308574675 / 204880061259 := congrArg Prod.fst e
  have e2 : (wCycle.opinionAtN 8 1978 C).belief = 210825700105475 / 274484715277483 := congrArg Prod.snd e
  have h := World.opinionAtN_between wCycle (by decide +kernel) 1978 (s := C) (by decide +kernel) 4 m hm
  exact ⟨e1.symm.le.trans h.1, h.2.trans e2.le⟩

/-- THE VERDICT DEPENDS ON HOW THE RIVALRY IS READ. One step (program 09's reading): chemiosmosis
contested in 1974, 1977 and 1978. As a cycle, at both ends of the bracket: unsupported in 1974
and 1978 and ESTABLISHED in 1977, because the two rivals wear each other down and chemiosmosis
has more to spare. Slater is contested either way. -/
theorem cycle_changes_verdict :
    [1974, 1977, 1978].map (rivalVerdicts wStrict rivalry) =
        [[.contested, .contested], [.contested, .contested], [.contested, .contested]]
      ∧ [1974, 1977, 1978].map (fun y => [8, 9].map fun n =>
          ((wCycle.opinionAtN n y C).verdict, (wCycle.opinionAtN n y S).verdict)) =
        [[(.unsupported, .contested), (.unsupported, .contested)],
         [(.established, .contested), (.established, .contested)],
         [(.unsupported, .contested), (.unsupported, .contested)]] := by decide +kernel

#eval IO.println ("CYCLE, 1977, rounds 1 to 9 (chemiosmosis, Slater)\n" ++ "\n".intercalate
  ((List.range' 1 9).map fun n => s!"{n}  {cellOf (wCycle.opinionAtN n 1977 C)}  {cellOf (wCycle.opinionAtN n 1977 S)}"))

/-- DOUBLE COUNTING IS NOT REPORTED. Leave the two 1964 papers on Slater as refutations and also
use them as the attacker: each then counts twice against him. Neither `problems` nor `notes` says
so. Chemiosmosis 0.749 / 0.207, Slater 0.429 / 0.493 in 1978. -/
def wDouble : World := { wStrict with statements := [C, S0, W] }

theorem double_count_unreported :
    wDouble.problems = [] ∧ wDouble.notes = []
      ∧ rivalNums wDouble rivalry0 1978 = [(3675 / 4903, 1018 / 4903), (1552 / 3617, 1785 / 3617)] := by
  decide +kernel

/-- A REFUTING ITEM UNDERCUT. The borderline attack on Maloff 1978 lifts chemiosmosis above its own
evidence from 1990 (35/43 to 21/25), which `notes` reports. It stays under 35/37, what its
supporting papers give alone, in every year and at every depth. -/
theorem C_above_own_1990 :
    wAll.numsAt 1990 C = (21 / 25, 14 / 125)
      ∧ ((C.opinionAt 1990).belief, (C.opinionAt 1990).disbelief) = (35 / 43, 6 / 43)
      ∧ unopposed (C.opinionAt 1990) = 35 / 37 := by decide +kernel

theorem C_never_above_support (n y : Nat) : (wAll.opinionAtN n y C).belief ≤ unopposed (C.opinionAt y) :=
  World.opinionAtN_belief_le_unopposed wAll n y C

#eval IO.println ("ALL, 1978 to 2020\n" ++ table wAll rivalry [1978, 1979, 1985, 1990, 2020])
-- 1990 under the rivalry, all attacks: chemiosmosis still contested.
#guard (wAll.rivalOpinionsAt 1990 rivalry).map (cellOf ·.2) = ["0.705/0.253 contested", "0.387/0.514 contested"]

/-! ## 14. What it would take

Program 09 found the exit (1965 contested; 1978 chemiosmosis established and Slater refuted) only
with every report retired by date and the six items whose direction is from memory dropped. The
same holds here: the memory items must go, and the attacks must include the unverified ones and
the Nobel sentence. -/

def noMem : Enc := { Enc.single with dropMemory := true }
def Cn : Statement := noMem.stmt .C
def Sn : Statement := { noMem with drop := [5871845, 5332854] }.stmt .S
def rivalryN : Rivalry := ⟨[Cn, Sn], by decide⟩
def wStrictN : World := { wStrict with statements := [Cn, Sn, W] }
def wAllN : World := { wAll with statements := [Cn, Sn, W] }
def wBlanketN : World := { wBlanket with statements := [Cn, Sn, W] }

/-- The years, among those in which anything changes, in which rival `i` has verdict `v`. -/
def yearsWith (w : World) (r : Rivalry) (i : Nat) (v : Verdict) : List Nat :=
  w.years.filter fun y => (rivalVerdicts w r y)[i]? == some v

/-- WITHOUT THE MEMORY ITEMS. Strict attacks, 1977 and 1978: Slater unsupported, then contested.
All attacks: refuted in 1977, and no longer in 1978 (Maloff). With the Nobel sentence: refuted in
1978 too. -/
theorem without_memory_items :
    wStrictN.problems = [] ∧ wAllN.problems = [] ∧ wBlanketN.problems = []
      ∧ [1977, 1978].map (rivalVerdicts wStrictN rivalryN) =
        [[.unsupported, .unsupported], [.unsupported, .contested]]
      ∧ [1977, 1978].map (rivalVerdicts wAllN rivalryN) =
        [[.established, .refuted], [.unsupported, .unsupported]]
      ∧ rivalVerdicts wBlanketN rivalryN 1978 = [.established, .refuted] := by
  decide +kernel

-- Every year in which anything changes: the strict attacks never refute Slater; all attacks, in 1975
-- and 1977 only; with the Nobel sentence, in 1975, 1977 and every year from 1978.
#guard yearsWith wStrictN rivalryN 1 .refuted = []
#guard yearsWith wAllN rivalryN 1 .refuted = [1975, 1977]
#guard yearsWith wAllN rivalryN 0 .established = [1975, 1977, 2020, 2021, 2024]
#guard yearsWith wBlanketN rivalryN 1 .refuted =
  [1975, 1977, 1978, 1979, 1982, 1983, 1984, 1985, 1989, 1990, 1991, 1994, 2014, 2017, 2020, 2021, 2024]
#guard yearsWith wBlanketN rivalryN 0 .established = yearsWith wBlanketN rivalryN 1 .refuted

/-- The exit restated for 1978 passes in that last world only: 1965 chemiosmosis contested
(5/16, 17/32); 1978 chemiosmosis established (0.863) and Slater refuted (0.846). -/
theorem exit_1978_blanket_no_memory :
    rivalNums wBlanketN rivalryN 1965 = [(5 / 16, 17 / 32), (17 / 32, 5 / 16)]
      ∧ rivalVerdicts wBlanketN rivalryN 1965 = [.contested, .contested]
      ∧ rivalNums wBlanketN rivalryN 1978 =
        [(193401 / 223876, 21977 / 279845), (46882 / 1142821, 967005 / 1142821)] := by decide +kernel

/-! ## 15. Review, 2026-11-14: is the headline an accident of the encoding?

Added by an independent re-check. Sweeps are `#guard`s (interpreter); single years are theorems. -/

/-- The verdicts of two rivals in `y`, attacks then the rivalry, for any pair of statements. -/
def pair (w : World) (c s : Statement) (y : Nat) : List Verdict :=
  (w.rivalOpinionsAt y ⟨[c, s], by simp⟩).map (·.2.verdict)

def pairCells (w : World) (c s : Statement) (y : Nat) : List String :=
  (w.rivalOpinionsAt y ⟨[c, s], by simp⟩).map (cellOf ·.2)

/-- The PMIDs that sit on more than one statement of a world, attackers included. -/
def dupPmids (w : World) : List (Nat × List String) :=
  let all := (w.statements ++ w.attacks.map (·.stmt)).flatMap fun st => st.evidence.map fun e => (e.pmid, st.id)
  let ps := (all.map (·.1)).eraseDups.filter (· != 0)
  (ps.map fun p => (p, ((all.filter (·.1 == p)).map (·.2)).eraseDups)).filter (·.2.length > 1)

/-- EACH PAPER ONCE. No PMID is on two statements in any of the worlds. (`wDouble`, which enters the
1964 papers twice on purpose, is the one exception, and this check sees it where `World.problems`
does not.) -/
theorem no_paper_twice :
    dupPmids w0 = [] ∧ dupPmids wStrict = [] ∧ dupPmids wAll = [] ∧ dupPmids wBlanket = []
      ∧ dupPmids wDouble =
        [(5871845, ["chemical intermediate", "phosphohistidine belongs to succinate thiokinase"]),
         (5332854, ["chemical intermediate", "phosphohistidine belongs to succinate thiokinase"])] := by
  decide +kernel

/-- One step up the ladder of weights 3/10, 1/2, 3/5, 7/10, 4/5, 17/20, 9/10. Hypotheses (weight 0)
are left alone: giving one a weight is a change of category, not of degree. -/
def up : EvidenceKind → EvidenceKind
  | .textMined => .inVitro | .crossSpecies => .inVitro | .inVitro => .review | .observational => .review
  | .review => .mechanistic | .mechanistic => .textbook | .textbook => .rct | .curatedDb => .rct
  | .rct => .metaAnalysis | k => k
/-- One step down the same ladder. -/
def down : EvidenceKind → EvidenceKind
  | .inVitro => .textMined | .observational => .textMined | .review => .inVitro | .mechanistic => .review
  | .textbook => .mechanistic | .curatedDb => .mechanistic | .rct => .textbook | .metaAnalysis => .rct
  | k => k

def bumpStmt (f : EvidenceKind → EvidenceKind) (pmid : Nat) (st : Statement) : Statement :=
  { st with evidence := st.evidence.map fun e => if e.pmid == pmid then { e with kind := f e.kind } else e }

/-- Two rivals and the undercuts that bear on them. -/
structure Setup where
  c : Statement
  s : Statement
  atts : List Attack

def Setup.v (x : Setup) (y : Nat) : List Verdict := pair { statements := [x.c, x.s], attacks := x.atts } x.c x.s y

/-- The kind of the item `pmid` on the statement `id` changed by `f`, wherever that statement is. -/
def Setup.bump (x : Setup) (f : EvidenceKind → EvidenceKind) (id : String) (pmid : Nat) : Setup :=
  { c := if x.c.id == id then bumpStmt f pmid x.c else x.c
    s := if x.s.id == id then bumpStmt f pmid x.s else x.s
    atts := x.atts.map fun a => if a.stmt.id == id then { a with stmt := bumpStmt f pmid a.stmt } else a }

/-- Every weighted item: statement id and PMID. -/
def Setup.items (x : Setup) : List (String × Nat) :=
  (([x.c, x.s] ++ x.atts.map (·.stmt)).flatMap fun st =>
    (st.evidence.filter (·.kind != .hypothesis)).map fun e => (st.id, e.pmid)).eraseDups

/-- Each single one-step change of kind that changes a verdict in `ys`: statement, PMID, up or down,
and the years with the new verdicts. -/
def sweep (x : Setup) (ys : List Nat) : List (String × Nat × Bool × List (Nat × List Verdict)) :=
  x.items.flatMap fun (id, p) =>
    [(true, up), (false, down)].filterMap fun (isUp, f) =>
      let x' := x.bump f id p
      let diff := (ys.filter fun y => x'.v y != x.v y).map fun y => (y, x'.v y)
      if diff.isEmpty then none else some (id, p, isUp, diff)

def strictSetup : Setup := ⟨C, S, [aPH1, aPH2, aGS, aAK, aLA]⟩
def allSetup : Setup := ⟨C, S, [aPH1, aPH2, aGS, aAK, aEX1, aEX2, aLA3, aMG]⟩

-- ONE STEP OF KIND, STRICT. 35 weighted items, each moved one step up and one step down, 1961 to
-- 1978. Two of the 70 changes move a verdict, both in 1966, both on a memory item of program 09
-- (Chance and Mela 1966, Tager 1966, taken down a step): Slater contested, not unsupported. In no
-- variant and no year is Slater refuted or chemiosmosis established.
#guard strictSetup.items.length = 35
#guard sweep strictSetup years ==
  [("chemiosmotic", 5970146, false, [(1966, [.contested, .contested])]),
   ("chemiosmotic", 4381909, false, [(1966, [.contested, .contested])])]

-- ONE STEP OF KIND, ALL. 32 single changes move a verdict in 1977, all the same way: chemiosmosis
-- unsupported, not contested (the knife edge of `knife_edge_1977`). Otherwise only 1966, as above.
-- Never Slater refuted, never chemiosmosis established.
#guard ((sweep allSetup years).filter fun r => r.2.2.2.any (·.1 == 1977)).length = 32
#guard (sweep allSetup years).all fun r => r.2.2.2.all fun d =>
  (d.1 == 1966 && d.2 == [.contested, .contested]) || (d.1 == 1977 && d.2 == [.unsupported, .contested])

/-- Program 09's dual entry: an experiment that tells the rivals apart also counts against Slater
(Thayer and Hinkle 1975, abstract: ATP synthesis "independent of electron transport"; Mitchell and
Moyle 1967, abstract: the acid pulses "cannot be attributed to the formation ... of a chemical
intermediate"). It enters seven papers twice. -/
def Sdual : Statement := { Enc.dualEntry with drop := [5871845, 5332854] }.stmt .S

/-- THE STRONGEST CASE AGAINST THE HEADLINE. Dual entry with the strict attacks, 1978: chemiosmosis
unsupported (0.788 / 0.166), Slater contested (0.309 / 0.634). Still not refuted. Dual entry with
every attack and the Nobel sentence, 1978: chemiosmosis established (0.805), Slater unsupported with
disbelief 0.798, two thousandths short of refuted. -/
theorem dual_entry_1978 :
    pair wStrict C Sdual 1978 = [.unsupported, .contested]
      ∧ pair wBlanket C Sdual 1978 = [.established, .unsupported] := by decide +kernel

#guard pairCells wStrict C Sdual 1978 = ["0.788/0.166 unsupported", "0.309/0.634 contested"]
#guard pairCells wBlanket C Sdual 1978 = ["0.805/0.148 established", "0.130/0.798 unsupported"]
-- Every year in which anything changes. Dual entry never refutes Slater with the strict attacks or
-- with all of them. With the Nobel sentence too it does, from 1990, when the borderline attack on
-- Maloff 1978 starts to count.
#guard (wStrict.years.filter fun y => (pair wStrict C Sdual y)[1]? == some .refuted) = []
#guard (wAll.years.filter fun y => (pair wAll C Sdual y)[1]? == some .refuted) = []
#guard (wBlanket.years.filter fun y => (pair wBlanket C Sdual y)[1]? == some .refuted) =
  [1990, 1991, 1994, 2014, 2017, 2020, 2021, 2024]
#guard (wStrict.years.filter fun y => (pair wStrict C Sdual y)[0]? == some .established) = [1977, 2020, 2021, 2024]

/-- The Nobel sentence read as a contradiction of Slater's whole hypothesis, not as seven undercuts. -/
def wNobelContra : World := { wStrict with attacks := wStrict.attacks ++ [.contradict "nobel>S" NB sid] }

-- 1978: chemiosmosis unsupported, Slater contested. "No evidence was obtained" is not evidence
-- against, so this reading is too strong, and it still does not refute him.
#guard wNobelContra.problems.isEmpty
#guard pairCells wNobelContra C S 1978 = ["0.774/0.181 unsupported", "0.371/0.561 contested"]
#guard (wNobelContra.years.filter fun y => (pair wNobelContra C S y)[1]? == some .refuted) = []

/-- The phosphohistidine attack with its one mitochondrial paper (Mitchell RA 1964); Kreil and Boyer
1964, on the E. coli enzyme, left out. Strength 1/2, not 2/3. -/
def PH1 : Statement := { PH with evidence := PH.evidence.take 1 }
def wPH1 : World :=
  { wStrict with attacks := [.undercut "ph>boyer62" PH1 sid 14014715, .undercut "ph>peter63" PH1 sid 13942705,
                             aGS, aAK, aLA, aVB] }

/-- No verdict moves, 1961 to 1978 (`#guard`); 1978 pinned here. -/
theorem ph_one_paper : rivalVerdicts wPH1 rivalry 1978 = rivalVerdicts wStrict rivalry 1978 := by decide +kernel

#guard years.all fun y => rivalVerdicts wPH1 rivalry y == rivalVerdicts wStrict rivalry y

/-- Van der Bend 1985 aimed at both Hitchens and Kell papers. -/
def wVB2 : World := { wStrict with attacks := wStrict.attacks ++ [.undercut "vb>hitchens83" VB wid 6870853] }

/-- CH-41 TURNS ON THE AIM. With the 1982 paper undercut, localised coupling in 1985 is contested
(8/23, 9/23). With both undercut it is unsupported (4/19, 9/19). The abstracts do not settle which
is right: each paper holds a test the liposomes reproduced and one they did not. -/
theorem vdb_both_papers :
    wVB2.problems = [] ∧ wVB2.numsAt 1985 W = (4 / 19, 9 / 19)
      ∧ wVB2.verdictAt 1985 W = .unsupported ∧ wStrict.verdictAt 1985 W = .contested := by decide +kernel

end BioLean.Stress.Attack.Chemiosmosis09
