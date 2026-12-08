import BioLean.Proto.Attack

/-!
# Program 11 case study: the amyloid cascade hypothesis

Stress case for the attack prototype (`BioLean/Proto/Attack.lean`). Written by hand; the record is in
`data/stress/11/amyloid/` and is checked against this file by `scripts/stress/attack_amyloid.py`
(years from Europe PMC, kinds from the spec). Nothing here is imported by `BioLean.lean`. Check with
`lake env lean BioLean/Stress/Attack/Amyloid.lean`.

Three claims, kept apart:

* `cascade`: amyloid-beta accumulation causes Alzheimer's disease (human genetics, 1991 to 2012);
* `star56`: the Abeta*56 oligomer impairs memory (Lesné 2006, retracted 2024, and six papers after it);
* `lowering`: lowering brain amyloid slows cognitive decline (the positive antibody trials).

Every paper is entered once. A failed trial is an item of the attacking statement `noBenefit`, which
contradicts `lowering` and `cascade`; it is not also a refuting item of either. 22 attacks, each
with a real paper that makes it (`attacks.tsv`). No year is set by hand: an attack has strength from
the year its own papers appear.

Each theorem pins what the prototype does, not what it should do. What it should do is the
`correct` column of `cases.tsv`, written before this file was run.

What the file shows (case ids in brackets):

* the hypothesis today reads `unsupported` (0.787 for, 0.105 against); a curator using today's core
  and entering the opposing papers as refuting items gets `contested`, which is the right answer
  (AM-01). The replies do it: one narrative review takes the contradiction carried by seven trial
  papers (ten trials) from strength 122/125 to 244/625, which is 98 percent of its weight as
  evidence (AM-20);
* with no reply the failed trials refute the hypothesis outright by 2020; with the one reply the
  hypothesis is established (AM-04);
* retracting Lesné 2006 cuts that paper from 7/10 to 7/65 and leaves the broad hypothesis exactly
  where it was (AM-08, AM-09). The oligomer claim stays `established` in 2024 and 2025, the two years
  after the retraction, because a new paper from the same laboratory arrived in 2024 and the papers
  built on the retracted one keep their weight; it falls to `unsupported` in 2026 by a margin of 0.03
  (AM-06, AM-07);
* the 2026 verdicts on the hypothesis and on lowering each flip when one attack is left out (AM-18).

**Reviewed 2026-11-14** by a second reader (section "Review" near the end; `W` itself is unchanged).
The verdicts above are those of one curation. Three sourced changes, each pinned, move them:

* the most-cited critical review written after the antibody trials (Kepp 2023) was missing. Added
  un-answered, the hypothesis is still `unsupported`, (0.678, 0.230); with a second 2023 review it is
  `contested`, the expected answer (`missing_critique`);
* the 2022 plaque-removal review answers eleven trial papers but not the three preclinical trials.
  Applied to those too, `lowering` and the hypothesis both read `established`
  (`preclinical_trials_answered`). So `lowering` is contested in `W` because of where one review was
  not applied;
* today's core reads `contested` on the hypothesis in 2020 only while the failed trials are kept off
  it. Entered against it, 2020 is `unsupported`, 0.006 short of `refuted`, and 2021 on is `refuted`
  (`today_other_curations`).

Moving any one paper one rung of evidence kind changes a 2026 verdict in 5 of 55 papers, always
towards `established` (`kind_one_step_2026`); the `established` of 2024 and 2025 on the oligomer
claim goes with one rung on any of four papers (`star56_2024_one_rung`).
-/

namespace BioLean.Stress.Attack.Amyloid
open BioLean BioLean.Proto.Attack

/-! ## Entities -/

def abeta : Entity .chemical := ⟨"CHEBI:64645", "amyloid-beta"⟩
def alzheimer : Entity .phenotype := ⟨"HP:0002511", "Alzheimer disease"⟩
def decline : Entity .phenotype := ⟨"HP:0001268", "Mental deterioration"⟩
def memory : Entity .process := ⟨"GO:0007613", "memory"⟩
def abeta56 : Entity .chemical := ⟨"BLN:abeta-star-56", "Abeta*56, a 56 kDa amyloid-beta assembly (no ChEBI term)"⟩
def amyloidLowering : Entity .chemical :=
  ⟨"BLN:amyloid-lowering-agent", "amyloid-lowering agent: anti-amyloid antibody or secretase inhibitor (no ChEBI role)"⟩
/-- A paper, typed as a process for want of a kind. `Claim` cannot say "this paper is unreliable". -/
def paperLesne06 : Entity .process := ⟨"PMID:16541076", "Lesné et al. 2006 (a paper; no Kind fits)"⟩
def paperAmar17 : Entity .process := ⟨"PMID:28487416", "Amar et al. 2017 (a paper; no Kind fits)"⟩
def paperReed11 : Entity .process := ⟨"PMID:20031278", "Reed et al. 2011 (a paper; no Kind fits)"⟩
def unreliable : Entity .process := ⟨"BLN:unreliable-publication", "publication withdrawn or under concern (no term)"⟩

/-! ## The three claims -/

def cascade : Statement where
  id := "cascade"
  text := "Amyloid-beta accumulation causes Alzheimer's disease"
  claim := .effect abeta .pos (.phenotype alzheimer)
  evidence := [
    { pmid := 1671712, year := 1991, kind := .observational, note := "Goate: APP mutation segregates with familial AD" },
    { pmid := 1566067, year := 1992, kind := .hypothesis, note := "Hardy and Higgins: the proposal" },
    { pmid := 7596406, year := 1995, kind := .observational, note := "Sherrington: PSEN1" },
    { pmid := 7638622, year := 1995, kind := .observational, note := "Levy-Lahad: PSEN2" },
    { pmid := 8705854, year := 1996, kind := .mechanistic, note := "Scheuner: the mutations raise Abeta42 in vivo" },
    { pmid := 16369530, year := 2006, kind := .observational, note := "Rovelet-Lecrux: APP duplication" },
    { pmid := 22801501, year := 2012, kind := .observational, note := "Jonsson: APP A673T protects" }]

def star56 : Statement where
  id := "star56"
  text := "The Abeta*56 oligomer impairs memory (it is the toxic species)"
  claim := .effect abeta56 .neg (.process memory)
  evidence := [
    { pmid := 16541076, year := 2006, kind := .mechanistic, note := "Lesné: retracted 2024" },
    { pmid := 17251414, year := 2007, kind := .mechanistic, note := "Billings: 3xTg-AD mice" },
    { pmid := 17548355, year := 2007, kind := .mechanistic, note := "Cheng: hAPP mice; Lesné and Ashe co-authors" },
    { pmid := 20031278, year := 2011, kind := .mechanistic, note := "Reed: rats; retracted 2026" },
    { pmid := 23576130, year := 2013, kind := .observational, note := "Lesné: human brain" },
    { pmid := 28487416, year := 2017, kind := .inVitro, note := "Amar: cultured neurons; retracted 2025" },
    { pmid := 38433923, year := 2024, kind := .mechanistic, note := "Liu: Ashe laboratory, mice" }]

def lowering : Statement where
  id := "lowering"
  text := "Lowering brain amyloid slows cognitive decline in Alzheimer's disease"
  claim := .effect amyloidLowering .neg (.phenotype decline)
  evidence := [
    { pmid := 33720637, year := 2021, kind := .rct, note := "Mintun: donanemab phase 2" },
    { pmid := 35542991, year := 2022, kind := .rct, note := "Budd Haeberlein: aducanumab, EMERGE met, ENGAGE did not" },
    { pmid := 36449413, year := 2023, kind := .rct, note := "van Dyck: lecanemab" },
    { pmid := 37459141, year := 2023, kind := .rct, note := "Sims: donanemab phase 3" },
    { pmid := 36043526, year := 2023, kind := .metaAnalysis, note := "Pang: instrumental-variable meta-analysis, 16 trials" }]

/-! ## The attacking statements -/

def dissociation : Statement where
  id := "dissociation"
  text := "Amyloid plaque burden is dissociated from dementia"
  claim := .noEffect abeta (.phenotype decline)
  evidence := [
    { pmid := 1549228, year := 1992, kind := .observational, note := "Arriagada: severity tracks tangles, not plaques" },
    { pmid := 19001171, year := 2008, kind := .observational, note := "Aizenstein: amyloid in the unimpaired elderly" }]

def preclinical : Statement where
  id := "preclinical"
  text := "Amyloid deposition precedes symptoms by one to two decades"
  claim := .effect abeta .pos (.phenotype alzheimer)
  evidence := [
    { pmid := 22784036, year := 2012, kind := .observational, note := "Bateman: dominantly inherited AD" },
    { pmid := 23477989, year := 2013, kind := .observational, note := "Villemagne: sporadic AD, prospective cohort" }]

def rejectCascade : Statement where
  id := "rejectCascade"
  text := "The data are inconsistent with amyloid as the root cause; the hypothesis should be rejected"
  claim := .noEffect abeta (.phenotype alzheimer)
  evidence := [
    { pmid := 25231068, year := 2014, kind := .review, note := "Morris, Clark, Vissel" },
    { pmid := 26007212, year := 2015, kind := .review, note := "Herrup" }]

def defence : Statement where
  id := "defence"
  text := "The objections are answered: Abeta imbalance is an early, often initiating factor"
  claim := .effect abeta .pos (.phenotype alzheimer)
  evidence := [{ pmid := 27025652, year := 2016, kind := .review, note := "Selkoe and Hardy" }]

def noBenefit : Statement where
  id := "noBenefit"
  text := "In these trials, lowering or targeting amyloid did not slow decline"
  claim := .noEffect amyloidLowering (.phenotype decline)
  evidence := [
    { pmid := 18640458, year := 2008, kind := .observational, note := "Holmes: AN1792 follow-up" },
    { pmid := 23883379, year := 2013, kind := .rct, note := "Doody: semagacestat" },
    { pmid := 24450891, year := 2014, kind := .rct, note := "Salloway: bapineuzumab" },
    { pmid := 24450890, year := 2014, kind := .rct, note := "Doody: solanezumab" },
    { pmid := 29365294, year := 2018, kind := .rct, note := "Honig: solanezumab" },
    { pmid := 29719179, year := 2018, kind := .rct, note := "Egan: verubecestat, mild to moderate" },
    { pmid := 30970186, year := 2019, kind := .rct, note := "Egan: verubecestat, prodromal; worse" },
    { pmid := 31764959, year := 2020, kind := .rct, note := "Wessels: lanabecestat" },
    { pmid := 33632704, year := 2021, kind := .metaAnalysis, note := "Ackley: instrumental-variable meta-analysis, 14 trials" },
    { pmid := 36121669, year := 2022, kind := .rct, note := "Ostrowitzki: crenezumab" },
    { pmid := 37966285, year := 2023, kind := .rct, note := "Bateman: gantenerumab" }]

def tooLate : Statement where
  id := "tooLate"
  text := "The trials tested the drugs too late in the disease"
  claim := .effect amyloidLowering .neg (.phenotype decline)
  evidence := [{ pmid := 22133718, year := 2011, kind := .review, note := "Sperling, Jack, Aisen" }]

def earlyAlsoFails : Statement where
  id := "earlyAlsoFails"
  text := "Anti-amyloid treatment before symptoms also failed"
  claim := .noEffect amyloidLowering (.phenotype decline)
  evidence := [
    { pmid := 33464300, year := 2021, kind := .rct, note := "Sperling: atabecestat, preclinical; worse" },
    { pmid := 34155411, year := 2021, kind := .rct, note := "Salloway: DIAN-TU; failure shown in the symptomatic, the asymptomatic did not decline" },
    { pmid := 37458272, year := 2023, kind := .rct, note := "Sperling: A4, solanezumab" }]

def removalInsufficient : Statement where
  id := "removalInsufficient"
  text := "The failed drugs did not remove enough plaque to test the idea"
  claim := .effect amyloidLowering .neg (.phenotype decline)
  evidence := [{ pmid := 35177833, year := 2022, kind := .review, note := "Karran and De Strooper" }]

def aduNotShown : Statement where
  id := "aduNotShown"
  text := "Aducanumab's efficacy is not shown by two trials with divergent outcomes"
  claim := .noEffect amyloidLowering (.phenotype decline)
  evidence := [{ pmid := 33135381, year := 2021, kind := .review, note := "Knopman, Jones, Greicius" }]

def lecanemabDoubt : Statement where
  id := "lecanemabDoubt"
  text := "Lecanemab's efficacy is not clinically meaningful and may be biased"
  claim := .noEffect amyloidLowering (.phenotype decline)
  evidence := [{ pmid := 37334596, year := 2023, kind := .review, note := "Kepp and others" }]

def belowMCID : Statement where
  id := "belowMCID"
  text := "The antibody effects are below the minimal clinically important difference"
  claim := .noEffect amyloidLowering (.phenotype decline)
  evidence := [
    { pmid := 38253509, year := 2024, kind := .metaAnalysis, note := "Ebell: 19 publications" },
    { pmid := 41985900, year := 2026, kind := .metaAnalysis, note := "Nonino: Cochrane review, 17 trials" }]

def cochraneDisputed : Statement where
  id := "cochraneDisputed"
  text := "The Cochrane review pooled antibodies that do and do not clear amyloid"
  claim := .effect amyloidLowering .neg (.phenotype decline)
  evidence := [
    { pmid := 42516031, year := 2026, kind := .review, note := "Snyder and others" },
    { pmid := 42625495, year := 2026, kind := .review, note := "Bernath and others" },
    { pmid := 42150345, year := 2026, kind := .review, note := "Frederiksen and others; title only" }]

def lesne06Unreliable : Statement where
  id := "lesne06Unreliable"
  text := "Figures of Lesné et al. 2006 were manipulated; the paper is retracted"
  claim := .rel Rel.isA paperLesne06 unreliable
  evidence := [
    { pmid := 35862524, year := 2022, kind := .review, note := "Piller: news investigation" },
    { pmid := 38914864, year := 2024, kind := .curatedDb, note := "retraction note" }]

def amar17Unreliable : Statement where
  id := "amar17Unreliable"
  text := "Amar et al. 2017 is under concern, then retracted"
  claim := .rel Rel.isA paperAmar17 unreliable
  evidence := [
    { pmid := 35727863, year := 2022, kind := .review, note := "editorial expression of concern" },
    { pmid := 41433422, year := 2025, kind := .curatedDb, note := "retraction" }]

def reed11Unreliable : Statement where
  id := "reed11Unreliable"
  text := "Reed et al. 2011 is retracted"
  claim := .rel Rel.isA paperReed11 unreliable
  evidence := [{ pmid := 41896061, year := 2026, kind := .curatedDb, note := "retraction notice" }]

def oligomerDoubt : Statement where
  id := "oligomerDoubt"
  text := "There is no agreed description of a toxic Abeta oligomer"
  claim := .noEffect abeta56 (.process memory)
  evidence := [{ pmid := 22286176, year := 2012, kind := .review, note := "Benilova, Karran, De Strooper" }]

/-! ## The world -/

def W : World where
  statements := [cascade, star56, lowering]
  attacks := [
    .contradict "dissoc>cascade" dissociation "cascade",
    .counter "preclin>dissoc" preclinical "dissoc>cascade",
    .contradict "reject>cascade" rejectCascade "cascade",
    .counter "defence>reject" defence "reject>cascade",
    .contradict "trials>cascade" noBenefit "cascade",
    .counter "late>trials" tooLate "trials>cascade",
    .counter "early>late" earlyAlsoFails "late>trials",
    .counter "removal>trialsC" removalInsufficient "trials>cascade",
    .counter "success>trialsC" lowering "trials>cascade",
    .contradict "trials>lowering" noBenefit "lowering",
    .counter "removal>trialsL" removalInsufficient "trials>lowering",
    .contradict "early>lowering" earlyAlsoFails "lowering",
    .undercut "adu>emerge" aduNotShown "lowering" 35542991,
    .undercut "kepp>clarity" lecanemabDoubt "lowering" 36449413,
    .undercut "mcid>clarity" belowMCID "lowering" 36449413,
    .undercut "mcid>trailblazer" belowMCID "lowering" 37459141,
    .undercut "mcid>emerge" belowMCID "lowering" 35542991,
    .undercut "reply>cochrane" cochraneDisputed "belowMCID" 41985900,
    .undercut "notice>lesne06" lesne06Unreliable "star56" 16541076,
    .undercut "notice>amar17" amar17Unreliable "star56" 28487416,
    .undercut "notice>reed11" reed11Unreliable "star56" 20031278,
    .contradict "zoo>star56" oligomerDoubt "star56"]

/-! ## Today's core, best curation

The same papers on the same three claims with no attack: each opposing paper is a refuting item of
the claim it bears on. Replies that are not evidence for or against a claim cannot be entered at all:
`tooLate`, `aduNotShown` as a reply, and the three notices. -/

def refuting (l : List Evidence) : List Evidence := l.map fun e => { e with polarity := .refutes }

def cascadeT : Statement :=
  { cascade with
    id := "cascadeT"
    evidence := cascade.evidence ++ preclinical.evidence ++ defence.evidence ++
      refuting (dissociation.evidence ++ rejectCascade.evidence) }

def loweringT : Statement :=
  { lowering with
    id := "loweringT"
    evidence := lowering.evidence ++ removalInsufficient.evidence ++ cochraneDisputed.evidence ++
      refuting (noBenefit.evidence ++ earlyAlsoFails.evidence ++ aduNotShown.evidence ++
        lecanemabDoubt.evidence ++ belowMCID.evidence) }

def star56T : Statement :=
  { star56 with id := "star56T", evidence := star56.evidence ++ refuting oligomerDoubt.evidence }

/-! ## Helpers -/

/-- The world with only these attacks. -/
def only (ids : List String) : World := { W with attacks := W.attacks.filter fun a => ids.contains a.id }
/-- The world without these attacks. A reply to a removed attack then aims at nothing and is ignored. -/
def without (ids : List String) : World := { W with attacks := W.attacks.filter fun a => !ids.contains a.id }
/-- The attack with this id. -/
def atk (id : String) : Attack := (W.attacks.find? (·.id == id)).getD (.contradict "?" cascade "?")
def strengthOf (w : World) (y : Nat) (id : String) : ℚ := ((w.strengths y).lookup id).getD 0
def nums (s : Statement) (y : Nat) : ℚ × ℚ := ((s.opinionAt y).belief, (s.opinionAt y).disbelief)
def verdictsOf (s : Statement) (ys : List Nat) : List (Nat × Derivation.Verdict) :=
  ys.map fun y => (y, (s.opinionAt y).verdict)
/-- Leave each attack out in turn: the ids whose removal changes the verdict on `s` in `y`. -/
def looFlips (y : Nat) (s : Statement) : List (String × Derivation.Verdict) :=
  W.attacks.filterMap fun a =>
    let v := (without [a.id]).verdictAt y s
    if v = W.verdictAt y s then none else some (a.id, v)
/-- The same for today's core: leave each paper out in turn. -/
def looItems (y : Nat) (s : Statement) : List (Nat × Derivation.Verdict) :=
  s.evidence.filterMap fun e =>
    let v := ({ s with evidence := s.evidence.filter (·.pmid != e.pmid) }.opinionAt y).verdict
    if v = (s.opinionAt y).verdict then none else some (e.pmid, v)

/-! ## Variants -/

/-- AM-17. The positive trials also contradict the failed-trials statement: a cycle of two. -/
def Wm : World := W.add (.contradict "success>trials" lowering "noBenefit")

/-- AM-10. Program 03's one-claim statement (R11a, R11b in `Stress/Rivals.lean`): seven items, with
Lesné 2006 entered on the broad hypothesis. -/
def p03 : Statement where
  id := "p03"
  text := "amyloid causes Alzheimer's disease (program 03, case R11)"
  claim := .effect abeta .pos (.phenotype alzheimer)
  evidence := [
    { pmid := 1671712, year := 1991, kind := .observational },
    { pmid := 1566067, year := 1992, kind := .hypothesis },
    { pmid := 16541076, year := 2006, kind := .mechanistic },
    { pmid := 22801501, year := 2012, kind := .observational },
    { pmid := 23883379, year := 2013, kind := .rct, polarity := .refutes },
    { pmid := 26007212, year := 2015, kind := .review, polarity := .refutes },
    { pmid := 36449413, year := 2023, kind := .rct }]

/-- Program 03's statement with the retraction as an attack. -/
def W03 : World where
  statements := [p03]
  attacks := [.undercut "notice>lesne06" lesne06Unreliable "p03" 16541076]

/-- AM-09. The broad hypothesis with Lesné 2006 entered on it as well, and the retraction. -/
def cascadeL : Statement :=
  { cascade with id := "cascadeL", evidence := cascade.evidence ++ star56.evidence.take 1 }
def WL : World where
  statements := [cascadeL]
  attacks := [.undercut "notice>lesne06" lesne06Unreliable "cascadeL" 16541076]

/-- AM-08. The retraction note entered as `definitional` (999/1000) instead of `curatedDb` (4/5). -/
def Wdef : World :=
  { W with attacks := W.attacks.map fun a =>
      if a.id == "notice>lesne06" then
        { a with stmt := { a.stmt with evidence := a.stmt.evidence.map fun e =>
            if e.pmid == 38914864 then { e with kind := .definitional } else e } }
      else a }

/-- The same world without the 2022 news report as an item. That the report is about Lesné 2006 is
not in its one-line abstract, so this shows what rests on it. -/
def WnoReport : World :=
  { W with attacks := W.attacks.map fun a =>
      if a.id == "notice>lesne06" then
        { a with stmt := { a.stmt with evidence := a.stmt.evidence.filter (·.pmid != 35862524) } }
      else a }

def yrs : List Nat :=
  [1991, 1992, 1995, 1996, 2006, 2007, 2008, 2011, 2012, 2013, 2014, 2015, 2016, 2017, 2018, 2019, 2020,
    2021, 2022, 2023, 2024, 2025, 2026]

/-! ## The data is clean -/

theorem clean :
    W.problems = [] ∧ W.notes = [] ∧ W.cycles = [] ∧ W.layered = true ∧ W.sparesAttackers = true
      ∧ W.spares cascade = true ∧ W.spares star56 = true ∧ W.spares lowering = true := by
  decide +kernel

/-- Every attack that bears on a claim is on one side of it only, so the reinstatement guarantee
holds for each of the three. -/
theorem one_side_only : W.sidesOK cascade = true ∧ W.sidesOK star56 = true ∧ W.sidesOK lowering = true := by
  decide +kernel

/-! ## Verdicts by year, attacks counted -/

/-- The hypothesis. Never refuted, established only in 2012 and 2013, `unsupported` today. -/
theorem cascade_timeline : W.timeline cascade yrs =
    [(1991, .unsupported), (1992, .contested), (1995, .unsupported), (1996, .unsupported),
      (2006, .unsupported), (2007, .unsupported), (2008, .contested), (2011, .unsupported),
      (2012, .established), (2013, .established), (2014, .unsupported), (2015, .contested),
      (2016, .unsupported), (2017, .unsupported), (2018, .unsupported), (2019, .unsupported),
      (2020, .unsupported), (2021, .contested), (2022, .unsupported), (2023, .unsupported),
      (2024, .unsupported), (2025, .unsupported), (2026, .unsupported)] := by
  decide +kernel

/-- The oligomer claim. Established for most of 2007 to 2021, `unsupported` after the 2022 image
report, ESTABLISHED AGAIN in 2024 and 2025 (the retraction years), `unsupported` in 2026. -/
theorem star56_timeline : W.timeline star56 yrs =
    [(1991, .unsupported), (1992, .unsupported), (1995, .unsupported), (1996, .unsupported),
      (2006, .unsupported), (2007, .established), (2008, .established), (2011, .established),
      (2012, .unsupported), (2013, .established), (2014, .established), (2015, .established),
      (2016, .established), (2017, .established), (2018, .established), (2019, .established),
      (2020, .established), (2021, .established), (2022, .unsupported), (2023, .unsupported),
      (2024, .established), (2025, .established), (2026, .unsupported)] := by
  decide +kernel

/-- Lowering amyloid. Refuted from 2013 to 2021, contested from 2022. -/
theorem lowering_timeline : W.timeline lowering yrs =
    [(1991, .unsupported), (1992, .unsupported), (1995, .unsupported), (1996, .unsupported),
      (2006, .unsupported), (2007, .unsupported), (2008, .unsupported), (2011, .unsupported),
      (2012, .unsupported), (2013, .refuted), (2014, .refuted), (2015, .refuted), (2016, .refuted),
      (2017, .refuted), (2018, .refuted), (2019, .refuted), (2020, .refuted), (2021, .refuted),
      (2022, .contested), (2023, .contested), (2024, .contested), (2025, .contested),
      (2026, .contested)] := by
  decide +kernel

/-- Every statement of the world in 2026. The trial statements are established; the three claims
are not. -/
theorem verdicts_2026 : W.verdicts 2026 =
    [("cascade", .unsupported), ("star56", .unsupported), ("lowering", .contested),
      ("dissociation", .unsupported), ("preclinical", .unsupported), ("rejectCascade", .unsupported),
      ("defence", .unsupported), ("noBenefit", .established), ("tooLate", .unsupported),
      ("earlyAlsoFails", .established), ("removalInsufficient", .unsupported),
      ("aduNotShown", .unsupported), ("lecanemabDoubt", .unsupported), ("belowMCID", .established),
      ("cochraneDisputed", .established), ("lesne06Unreliable", .established),
      ("amar17Unreliable", .established), ("reed11Unreliable", .established),
      ("oligomerDoubt", .unsupported)] := by
  decide +kernel

/-- Key numbers (belief, disbelief). AM-01, AM-02, AM-04: the hypothesis in 2006, 2020, 2021, 2026. -/
theorem cascade_nums :
    W.numsAt 2006 cascade = (19 / 25, 3 / 25) ∧ W.numsAt 2020 cascade = (9779 / 12919, 3613 / 25838)
      ∧ W.numsAt 2021 cascade = (7995449 / 16266449, 14361423 / 32532898)
      ∧ W.numsAt 2026 cascade = (4806952522255114 / 6106937393856379, 644491345839204 / 6106937393856379) := by
  decide +kernel

/-- The margins today: the hypothesis is 0.013 below `established` and 0.144 below `contested`. -/
theorem cascade_margins :
    4 / 5 - (W.numsAt 2026 cascade).1 < 13 / 1000 ∧ 1 / 4 - (W.numsAt 2026 cascade).2 > 144 / 1000 := by
  decide +kernel

/-- AM-06, AM-07: the oligomer claim in 2021, 2022, 2024, 2025, 2026. -/
theorem star56_nums :
    W.numsAt 2021 star56 = (68 / 83, 9 / 83) ∧ W.numsAt 2022 star56 = (311 / 401, 54 / 401)
      ∧ W.numsAt 2024 star56 = (745 / 919, 522 / 4595) ∧ W.numsAt 2025 star56 = (3667 / 4537, 522 / 4537)
      ∧ W.numsAt 2026 star56 = (125201 / 162611, 22446 / 162611) := by
  decide +kernel

/-- AM-11, AM-12: lowering in 2020, 2021, 2022, 2023, 2026. -/
theorem lowering_nums :
    W.numsAt 2020 lowering = (0, 122 / 125) ∧ W.numsAt 2021 lowering = (17 / 203, 183 / 203)
      ∧ W.numsAt 2022 lowering = (34884 / 108133, 67606 / 108133)
      ∧ W.numsAt 2023 lowering = (22090 / 41373, 6083 / 13791)
      ∧ W.numsAt 2026 lowering = (3772662740 / 8517923301, 1496936161 / 2839307767) := by
  decide +kernel

/-! ## Today's core on the same papers -/

/-- Own evidence only, no opposing paper entered: all three claims are established today. -/
theorem own_evidence_only :
    nums cascade 2006 = (19 / 22, 0) ∧ nums cascade 2026 = (22 / 25, 0) ∧ nums star56 2026 = (41 / 44, 0)
      ∧ nums lowering 2026 = (95 / 98, 0)
      ∧ [cascade, star56, lowering].map (fun s => (s.opinionAt 2026).verdict)
        = [.established, .established, .established] := by
  decide +kernel

/-- Best curation today: opposing papers as refuting items. The hypothesis is contested from 2014,
which is the right answer for 2026 (AM-01). -/
theorem today_cascade : verdictsOf cascadeT [2006, 2008, 2013, 2014, 2015, 2020, 2021, 2023, 2026] =
    [(2006, .unsupported), (2008, .unsupported), (2013, .unsupported), (2014, .contested),
      (2015, .contested), (2020, .contested), (2021, .contested), (2023, .contested),
      (2026, .contested)] := by
  decide +kernel

theorem today_lowering : verdictsOf loweringT [2012, 2013, 2020, 2021, 2022, 2023, 2026] =
    [(2012, .unsupported), (2013, .refuted), (2020, .refuted), (2021, .refuted), (2022, .refuted),
      (2023, .contested), (2026, .contested)] := by
  decide +kernel

/-- Today's core has no way to stop a retracted paper counting: the oligomer claim is established
in 2021 and in 2026 (AM-06, AM-07). -/
theorem today_star56 : verdictsOf star56T [2006, 2007, 2012, 2013, 2021, 2022, 2024, 2026] =
    [(2006, .unsupported), (2007, .established), (2012, .unsupported), (2013, .established),
      (2021, .established), (2022, .established), (2024, .established), (2026, .established)] := by
  decide +kernel

theorem today_nums :
    nums cascadeT 2006 = (19 / 25, 3 / 25) ∧ nums cascadeT 2020 = (65 / 101, 30 / 101)
      ∧ nums cascadeT 2026 = (65 / 101, 30 / 101) ∧ nums loweringT 2021 = (34 / 415, 75 / 83)
      ∧ nums loweringT 2026 = (113 / 413, 297 / 413) ∧ nums star56T 2021 = (68 / 83, 9 / 83)
      ∧ nums star56T 2026 = (82 / 97, 9 / 97) := by
  decide +kernel

/-- With no reply on record, a contradiction by an undisputed statement is the same as entering its
papers as refuting items: the attack world and today's core agree on the oligomer claim until the
2022 image report, and on the hypothesis in 2006. -/
theorem attack_is_refuting_item :
    W.numsAt 2021 star56 = nums star56T 2021 ∧ W.numsAt 2006 cascade = nums cascadeT 2006 := by
  decide +kernel

/-! ## Per-item weights: original against effective -/

/-- AM-08. Lesné 2006 by year: 7/10 until 2021, 7/25 from the 2022 image report, 7/65 from the 2024
retraction. It never reaches 0. (PMID, original, effective, undercut by.) -/
theorem lesne06_item :
    [2021, 2022, 2023, 2024, 2026].map (fun y => (W.itemTable y star56).head?) =
      [some (16541076, 7 / 10, 7 / 10, ["notice>lesne06"]), some (16541076, 7 / 10, 7 / 25, ["notice>lesne06"]),
        some (16541076, 7 / 10, 7 / 25, ["notice>lesne06"]), some (16541076, 7 / 10, 7 / 65, ["notice>lesne06"]),
        some (16541076, 7 / 10, 7 / 65, ["notice>lesne06"])] := by
  decide +kernel

/-- The oligomer claim's items in 2026: three retracted papers cut to 7/65, 7/50 and 1/13; four
papers untouched, two of them with the author whose figures were retracted. -/
theorem star56_items_2026 : W.itemTable 2026 star56 =
    [(16541076, 7 / 10, 7 / 65, ["notice>lesne06"]), (17251414, 7 / 10, 7 / 10, []),
      (17548355, 7 / 10, 7 / 10, []), (20031278, 7 / 10, 7 / 50, ["notice>reed11"]),
      (23576130, 1 / 2, 1 / 2, []), (28487416, 1 / 2, 1 / 13, ["notice>amar17"]),
      (38433923, 7 / 10, 7 / 10, [])] := by
  decide +kernel

/-- The same retraction entered as `definitional`: the paper falls to 7/10015 instead of 7/65, and
the 2024 verdict is still `established`. The kind of the notice is not what keeps the claim up. -/
theorem retraction_as_definitional :
    (Wdef.itemTable 2024 star56).head? = some (16541076, 7 / 10, 7 / 10015, ["notice>lesne06"])
      ∧ Wdef.verdictAt 2024 star56 = .established ∧ Wdef.verdictAt 2026 star56 = .unsupported := by
  decide +kernel

/-- What rests on the 2022 news report: only the `unsupported` of 2022 and 2023. Without it the
oligomer claim is established from 2013 to 2025 without a break and `unsupported` in 2026 all the
same, (4339/5629, 774/5629), with Lesné 2006 at 7/50 instead of 7/65. -/
theorem without_the_news_report :
    WnoReport.timeline star56 [2021, 2022, 2023, 2024, 2025, 2026] =
        [(2021, .established), (2022, .established), (2023, .established), (2024, .established),
          (2025, .established), (2026, .unsupported)]
      ∧ WnoReport.numsAt 2026 star56 = (4339 / 5629, 774 / 5629)
      ∧ (WnoReport.itemTable 2026 star56).head? = some (16541076, 7 / 10, 7 / 50, ["notice>lesne06"])
      ∧ WnoReport.problems = [] := by
  decide +kernel

/-- AM-13, AM-15. The support for lowering in 2023 and in 2026. The lecanemab and aducanumab trials
fall from 17/20 to 17/50 and then to 391/11725 (0.033); donanemab to 391/4690 (0.083). -/
theorem lowering_items :
    W.itemTable 2023 lowering =
      [(33720637, 17 / 20, 17 / 20, []), (35542991, 17 / 20, 17 / 50, ["adu>emerge", "mcid>emerge"]),
        (36449413, 17 / 20, 17 / 50, ["kepp>clarity", "mcid>clarity"]),
        (37459141, 17 / 20, 17 / 20, ["mcid>trailblazer"]), (36043526, 9 / 10, 9 / 10, [])]
      ∧ W.itemTable 2026 lowering =
        [(33720637, 17 / 20, 17 / 20, []), (35542991, 17 / 20, 391 / 11725, ["adu>emerge", "mcid>emerge"]),
          (36449413, 17 / 20, 391 / 11725, ["kepp>clarity", "mcid>clarity"]),
          (37459141, 17 / 20, 391 / 4690, ["mcid>trailblazer"]), (36043526, 9 / 10, 9 / 10, [])] := by
  decide +kernel

/-- AM-19. No decay: every genetic item of the hypothesis has its full weight in 2026. -/
theorem cascade_items_2026 : W.itemTable 2026 cascade =
    [(1671712, 1 / 2, 1 / 2, []), (1566067, 0, 0, []), (7596406, 1 / 2, 1 / 2, []), (7638622, 1 / 2, 1 / 2, []),
      (8705854, 7 / 10, 7 / 10, []), (16369530, 1 / 2, 1 / 2, []), (22801501, 1 / 2, 1 / 2, [])] := by
  decide +kernel

/-! ## The retraction and the broad hypothesis (AM-09) -/

/-- Taking all three notices out of the world changes nothing for the hypothesis or for lowering,
in the years the notices appear. -/
theorem retraction_leaves_cascade :
    [2022, 2024, 2025, 2026].map (fun y => (without ["notice>lesne06", "notice>amar17", "notice>reed11"]).numsAt y cascade)
        = [2022, 2024, 2025, 2026].map (fun y => W.numsAt y cascade)
      ∧ (without ["notice>lesne06", "notice>amar17", "notice>reed11"]).numsAt 2026 lowering = W.numsAt 2026 lowering := by
  decide +kernel

/-- What the notices do to the oligomer claim: with them 0.770, without them 82/97 (0.845). The
2024 retraction alone moves the 2024 value from 31/37 (0.838) to 745/919 (0.811). -/
theorem retraction_hits_star56 :
    (without ["notice>lesne06", "notice>amar17", "notice>reed11"]).numsAt 2026 star56 = (82 / 97, 9 / 97)
      ∧ (without ["notice>lesne06"]).numsAt 2024 star56 = (31 / 37, 18 / 185) := by
  decide +kernel

/-- If Lesné 2006 is entered on the broad hypothesis too (as program 03 did), the retraction moves
the hypothesis from 29/32 (0.906) to 1297/1471 (0.882); without the paper it is 22/25 (0.880). -/
theorem retraction_on_broad_claim :
    WL.numsAt 2021 cascadeL = (29 / 32, 0) ∧ WL.numsAt 2022 cascadeL = (139 / 157, 0)
      ∧ WL.numsAt 2024 cascadeL = (1297 / 1471, 0) ∧ WL.problems = [] := by
  decide +kernel

/-- AM-10. Program 03's statement. Today's core: (60/109, 43/109) in 2023 and in 2025, unchanged.
Program 03's end-year emulation gave (46/95, 43/95) in 2025. As an attack: (1355/2776, 1247/2776),
0.488 against 0.484, the difference being the 7/65 the retraction leaves. -/
theorem program03_statement :
    nums p03 2023 = (60 / 109, 43 / 109) ∧ nums p03 2025 = (60 / 109, 43 / 109)
      ∧ W03.numsAt 2023 p03 = (145 / 292, 129 / 292) ∧ W03.numsAt 2025 p03 = (1355 / 2776, 1247 / 2776)
      ∧ W03.timeline p03 [2021, 2022, 2023, 2025] =
        [(2021, .contested), (2022, .unsupported), (2023, .contested), (2025, .contested)]
      ∧ W03.problems = [] := by
  decide +kernel

/-! ## The sign layer -/

/-- AM-03. Plaques without dementia, alone with its reply. 2007: (19/25, 3/25). 2008, the PET study:
(19/28, 3/14). 2012 and 2013, the preclinical-phase data: (44/53, 3/53), then (154/181, 6/181),
which is established and below the 22/25 the hypothesis's own evidence gives. -/
theorem dissociation_and_reply :
    [2007, 2008, 2012, 2013].map (fun y => (only ["dissoc>cascade", "preclin>dissoc"]).numsAt y cascade)
        = [(19 / 25, 3 / 25), (19 / 28, 3 / 14), (44 / 53, 3 / 53), (154 / 181, 6 / 181)]
      ∧ [2008, 2012, 2013].map (fun y => strengthOf (only ["dissoc>cascade", "preclin>dissoc"]) y "dissoc>cascade")
        = [2 / 3, 1 / 3, 2 / 9] := by
  decide +kernel

/-- Each of the seven replies is a defence in the proved sense: adding it never lowers the
hypothesis, in any year, at any depth. (`World.add` puts it last; the order does not matter,
`World.opinionAtN_perm`.) -/
theorem replies_never_lower_cascade (n y : Nat) :
    ∀ id ∈ ["preclin>dissoc", "defence>reject", "late>trials", "removal>trialsC", "success>trialsC",
        "removal>trialsL", "reply>cochrane"],
      ((without [id]).opinionAtN n y cascade).belief ≤ (((without [id]).add (atk id)).opinionAtN n y cascade).belief := by
  intro id hid
  have h : ∀ id ∈ ["preclin>dissoc", "defence>reject", "late>trials", "removal>trialsC", "success>trialsC",
      "removal>trialsL", "reply>cochrane"], (without [id]).defends (atk id) cascade = true := by decide +kernel
  exact World.reinstate_of_defends _ _ _ (h id hid) n y

/-- AM-14. The same for lowering and its two replies. -/
theorem replies_never_lower_lowering (n y : Nat) :
    ∀ id ∈ ["removal>trialsL", "reply>cochrane"],
      ((without [id]).opinionAtN n y lowering).belief ≤ (((without [id]).add (atk id)).opinionAtN n y lowering).belief := by
  intro id hid
  have h : ∀ id ∈ ["removal>trialsL", "reply>cochrane"], (without [id]).defends (atk id) lowering = true := by
    decide +kernel
  exact World.reinstate_of_defends _ _ _ (h id hid) n y

/-- Never above: no chain of replies lifts a claim above what its own papers give. -/
theorem never_above (y : Nat) :
    (W.opinionAt y cascade).belief ≤ (cascade.opinionAt y).belief
      ∧ (W.opinionAt y star56).belief ≤ (star56.opinionAt y).belief
      ∧ (W.opinionAt y lowering).belief ≤ (lowering.opinionAt y).belief :=
  ⟨World.opinionAt_belief_le W y cascade (by decide +kernel),
    World.opinionAt_belief_le W y star56 (by decide +kernel),
    World.opinionAt_belief_le W y lowering (by decide +kernel)⟩

/-- AM-14. The replies to the Cochrane review undercut that review inside the too-small statement,
which falls from 18/19 to 423/469 (0.902): the other meta-analysis is untouched. Lecanemab's
weight goes from 17/950 to 391/11725, and lowering from 0.4416 to 0.4429. Right direction, almost
nothing. -/
theorem cochrane_replies :
    strengthOf W 2026 "mcid>clarity" = 423 / 469
      ∧ strengthOf (without ["reply>cochrane"]) 2026 "mcid>clarity" = 18 / 19
      ∧ ((without ["reply>cochrane"]).itemTable 2026 lowering).map (fun r => r.2.2.1)
        = [17 / 20, 17 / 950, 17 / 950, 17 / 380, 9 / 10]
      ∧ (without ["reply>cochrane"]).numsAt 2026 lowering = (52175170 / 118142313, 20809943 / 39380771) := by
  decide +kernel

/-- AM-16. `lowering` is a target and also an attacker: it answers the trial argument against the
hypothesis with whatever belief it has left (17/203 in 2021, 22090/41373 in 2023). Without that
reply the hypothesis is at 0.759 in 2023 and 2026; with it, 0.792 and 0.787. Taking the four
too-small attacks away lifts the hypothesis to 0.794: two links down the chain. -/
theorem lowering_as_reply :
    strengthOf W 2021 "success>trialsC" = 17 / 203 ∧ strengthOf W 2023 "success>trialsC" = 22090 / 41373
      ∧ (without ["success>trialsC"]).numsAt 2023 cascade = (443674 / 584539, 80364 / 584539)
      ∧ (without ["success>trialsC"]).numsAt 2026 cascade = (443674 / 584539, 80364 / 584539)
      ∧ W.numsAt 2023 cascade = (24374014742 / 30788180537, 3090436512 / 30788180537)
      ∧ (without ["mcid>clarity", "mcid>trailblazer", "mcid>emerge", "kepp>clarity"]).numsAt 2026 cascade
        = (324005066 / 407980351, 39792776 / 407980351) := by
  decide +kernel

/-! ## Attacks that do too much (AM-04, AM-05, AM-20) -/

/-- The failed trials as the only attack on the hypothesis: contested in 2013 and 2014, unsupported
in 2018, REFUTED in 2020 (22/147 for, 122/147 against). Add the one 2011 review that says the trials
came too late and the hypothesis is ESTABLISHED in every one of those years (2020: 2794/3419, 0.817).
The right answer, contested, is on neither side of that reply. -/
theorem trials_alone_and_one_reply :
    (only ["trials>cascade"]).timeline cascade [2013, 2014, 2018, 2020] =
        [(2013, .contested), (2014, .contested), (2018, .unsupported), (2020, .refuted)]
      ∧ (only ["trials>cascade", "late>trials"]).timeline cascade [2013, 2014, 2018, 2020] =
        [(2013, .established), (2014, .established), (2018, .established), (2020, .established)]
      ∧ (only ["trials>cascade"]).numsAt 2020 cascade = (22 / 147, 122 / 147)
      ∧ (only ["trials>cascade", "late>trials"]).numsAt 2020 cascade = (2794 / 3419, 244 / 3419) := by
  decide +kernel

/-- AM-20. Why. The reply has strength 3/5, so the attack keeps 2/5 of its strength: 122/125 becomes
244/625. But a contradiction enters as evidence against, s / (1 - s): 122/3 (40.7, what the seven
trial papers and one follow-up carry) becomes 244/381 (0.64). One narrative review removes 98.4
percent of it. -/
theorem one_review_against_ten_trials :
    strengthOf (only ["trials>cascade"]) 2020 "trials>cascade" = 122 / 125
      ∧ strengthOf (only ["trials>cascade", "late>trials"]) 2020 "trials>cascade" = 244 / 625
      ∧ neg (Opinion.ofReliability (122 / 125) (by norm_num) (by norm_num) .refutes) = 122 / 3
      ∧ neg (Opinion.ofReliability (244 / 625) (by norm_num) (by norm_num) .refutes) = 244 / 381 := by
  refine ⟨by decide +kernel, by decide +kernel, ?_, ?_⟩ <;> norm_num [neg, Opinion.ofReliability]

/-- AM-05. Three links. 2020: the reply holds, (2794/3419, 244/3419). 2021: two failed preclinical
trials cut the reply to 9/185 and the attack is back at 3278/3515; the hypothesis falls to
(1738/5253, 3278/5253), contested. In the full world the same year reads (0.492, 0.441); without the
preclinical trials' answer it would read 0.763. -/
theorem three_links :
    (only ["trials>cascade", "late>trials", "early>late"]).numsAt 2020 cascade = (2794 / 3419, 244 / 3419)
      ∧ (only ["trials>cascade", "late>trials", "early>late"]).numsAt 2021 cascade = (1738 / 5253, 3278 / 5253)
      ∧ (only ["trials>cascade", "late>trials", "early>late"]).strengths 2021
        = [("trials>cascade", 3278 / 3515), ("late>trials", 9 / 185), ("early>late", 34 / 37)]
      ∧ (without ["early>late"]).numsAt 2021 cascade = (3805802 / 4986467, 661692 / 4986467) := by
  decide +kernel

/-- The trial argument against the hypothesis by year, in the full world: 1/5 once the 2011 reply
exists, back to 0.854 in 2021, 0.253 from the 2022 review, 0.212 today. Against lowering: 122/125 in
2020, 61/155 (0.394) today, all of it from one review. -/
theorem trial_attack_by_year :
    [2011, 2013, 2020, 2021].map (fun y => strengthOf W y "trials>cascade") = [1 / 5, 8 / 23, 244 / 625, 609708 / 713545]
      ∧ strengthOf W 2022 "trials>cascade" = 4280085568 / 16903891225
      ∧ strengthOf W 2026 "trials>cascade" = 8394365932409 / 39608343349650
      ∧ [2020, 2021, 2022, 2026].map (fun y => strengthOf W y "trials>lowering") = [122 / 125, 149 / 152, 332 / 845, 61 / 155] := by
  decide +kernel

/-! ## Leave each attack out in turn (AM-18) -/

/-- The 2026 verdict on the hypothesis changes when any one of six attacks is left out. -/
theorem leave_one_out_cascade : looFlips 2026 cascade =
    [("dissoc>cascade", .established), ("reject>cascade", .established), ("defence>reject", .contested),
      ("trials>cascade", .established), ("early>late", .established), ("early>lowering", .established)] := by
  decide +kernel

/-- Lowering is contested today only because of one review on one side and three preclinical trials
on the other. Without the review: refuted. Without those trials: established. -/
theorem leave_one_out_lowering : looFlips 2026 lowering =
    [("removal>trialsL", .refuted), ("early>lowering", .established)] := by
  decide +kernel

/-- The oligomer claim is `unsupported` today only with every one of these three in place. -/
theorem leave_one_out_star56 : looFlips 2026 star56 =
    [("notice>lesne06", .established), ("notice>reed11", .established), ("zoo>star56", .established)] := by
  decide +kernel

/-- Today's core is fragile too: the hypothesis stops being contested without either review against
it, and lowering without any one of its five supporting papers. -/
theorem leave_one_out_today :
    looItems 2026 cascadeT = [(25231068, .unsupported), (26007212, .unsupported)]
      ∧ looItems 2026 loweringT = [(33720637, .unsupported), (35542991, .unsupported), (36449413, .unsupported),
        (37459141, .unsupported), (36043526, .unsupported)]
      ∧ looItems 2026 star56T = [] := by
  decide +kernel

/-! ## The cycle (AM-17) -/

theorem cycle_found :
    Wm.problems = [] ∧ Wm.cycles = [["trials>lowering", "success>trials"]] ∧ Wm.layered = false
      ∧ Wm.sparesAttackers = true ∧ Wm.spares lowering = true := by
  decide +kernel

/-- The bracket closes: after 6 and 7 rounds the two bounds on belief in lowering are less than
1/100000 apart, and the verdict is contested at every depth tried from 3 up. The cycle treatment
does not matter here. -/
theorem cycle_bracket :
    (Wm.bracketAt 2026 lowering 3).2 - (Wm.bracketAt 2026 lowering 3).1 < 1 / 100000
      ∧ 443 / 1000 < (Wm.bracketAt 2026 lowering 3).1 ∧ (Wm.bracketAt 2026 lowering 3).2 < 444 / 1000
      ∧ [3, 4, 5, 6, 23].map (fun n => (Wm.opinionAtN n 2026 lowering).verdict)
        = [.contested, .contested, .contested, .contested, .contested]
      ∧ [3, 4, 5, 6, 23].map (fun n => (Wm.opinionAtN n 2026 cascade).verdict)
        = [.unsupported, .unsupported, .unsupported, .unsupported, .unsupported] := by
  decide +kernel

/-- Every depth from 6 on lies inside that bracket (the general theorem, used here). -/
theorem cycle_between (m : Nat) (hm : 6 ≤ m) :
    (Wm.opinionAtN 7 2026 lowering).belief ≤ (Wm.opinionAtN m 2026 lowering).belief
      ∧ (Wm.opinionAtN m 2026 lowering).belief ≤ (Wm.opinionAtN 6 2026 lowering).belief :=
  World.opinionAtN_between Wm (by decide +kernel) 2026 (by decide +kernel) 3 m hm

/-! ## Timing and every-year statements -/

/-- No attack touches the oligomer claim before 2012, the year of the first paper against it. -/
theorem star56_untouched_before_2012 (y : Nat) (h : y < 2012) : W.opinionAt y star56 = star56.opinionAt y :=
  World.opinionAt_before W y star56 fun a ha hs e he =>
    lt_of_lt_of_le h
      ((by decide +kernel : ∀ a ∈ W.attacks, a.aimsAt star56 = true → ∀ e ∈ a.stmt.evidence, 2012 ≤ e.year) a ha hs e he)

/-- The oligomer claim is never refuted, in any year: three retractions and a critical review leave
its disbelief below 1/7. -/
theorem star56_never_refuted (year : Nat) : (W.opinionAt year star56).disbelief < 1 / 7 :=
  World.forall_opinionAt W (P := fun o => o.disbelief < 1 / 7) (by decide +kernel) year

/-- The hypothesis is never refuted, in any year. -/
theorem cascade_never_refuted (year : Nat) : (W.opinionAt year cascade).disbelief < 1 / 2 :=
  World.forall_opinionAt W (P := fun o => o.disbelief < 1 / 2) (by decide +kernel) year

/-! ## Review, 2026-11-14 (a second reader, who did not write the case)

Every paper was fetched again from Europe PMC and its abstract read for direction. `W` is left as
its author built it, so the theorems above still describe that world. What the review found is
pinned here as variants of `W`, one change at a time.

* Missing paper. The record of the dispute over the hypothesis stopped at 2016. The most-cited
  critical review written after the antibody trials (Kepp and others 2023, Brain) was not in it.
* A reply applied to some trials and not to others. The 2022 plaque-removal review answers the
  eleven trial papers of `noBenefit` but not the three preclinical trials, although one of them (A4)
  reports in its own abstract that amyloid was not lowered.
* The 2011 "too late" reply answers the trial argument against the hypothesis but not the same
  trials' argument against `lowering`.
* One trial in the wrong statement: DIAN-TU's abstract reports the failure in the symptomatic
  participants; the asymptomatic ones did not decline in either arm.
* The too-small attacks cite meta-analyses that report a small real benefit (AM-13).
* Today's core was marked on a curation in which the failed trials never reach the hypothesis.
-/

/-- Missing from the record. Kepp, Robakis, Høilund-Carlsen, Sensi, Vissel 2023: "we argue that the
data point to Aβ playing a minor aetiological role". No reply to it was found. -/
def postTrialCritique : Statement where
  id := "postTrialCritique"
  text := "After the antibody trials the data point to a minor aetiological role for amyloid-beta"
  claim := .noEffect abeta (.phenotype alzheimer)
  evidence := [{ pmid := 37183523, year := 2023, kind := .review, note := "Kepp and others: updated critical review" }]

/-- A second review of the same year with the same conclusion: "this peptide plays a minor role in
the pathogenesis of AD". -/
def postTrialCritique2 : Statement where
  id := "postTrialCritique2"
  text := "The anti-amyloid trials indicate a minor role for amyloid-beta"
  claim := .noEffect abeta (.phenotype alzheimer)
  evidence := [{ pmid := 37833948, year := 2023, kind := .review, note := "Fedele" }]

/-- A commentary that names Abeta*56 in its title ("the star that never was"). Title and two-line
abstract only; the text was not read, so it is not in `W`. -/
def fraudEssay : Statement where
  id := "fraudEssay"
  text := "Abeta*56: the star that never was"
  claim := .noEffect abeta56 (.process memory)
  evidence := [{ pmid := 38375650, year := 2024, kind := .review, note := "Desai: essay on the fraud report" }]

/-- `W` with the 2023 critical review as one more contradiction of the hypothesis. -/
def WK : World := W.add (.contradict "minor>cascade" postTrialCritique "cascade")
/-- The same with the second 2023 review in the same statement. -/
def WK2 : World :=
  W.add (.contradict "minor>cascade"
    { postTrialCritique with evidence := postTrialCritique.evidence ++ postTrialCritique2.evidence } "cascade")

/-- `W` with the plaque-removal review answering the three preclinical trials as it answers the
other eleven trial papers. Hardy and Mummery 2023 (full text): "most earlier amyloid antibody trials
slowed or prevented amyloid build-up but did not cause amyloid removal". -/
def Wans : World := W.add (.counter "removal>earlyL" removalInsufficient "early>lowering")

/-- The finer version: only the trial in which amyloid was not lowered (A4, solanezumab) is answered
by the review; atabecestat and DIAN-TU are not. -/
def Wsplit : World :=
  { W with attacks := (W.attacks.filter fun a => a.id != "early>lowering") ++ [
      .contradict "earlyOther>lowering"
        { earlyAlsoFails with id := "earlyOther", evidence := earlyAlsoFails.evidence.filter (·.pmid != 37458272) }
        "lowering",
      .contradict "a4>lowering"
        { earlyAlsoFails with id := "a4Fails", evidence := earlyAlsoFails.evidence.filter (·.pmid == 37458272) }
        "lowering",
      .counter "removal>a4" removalInsufficient "a4>lowering"] }

/-- `W` with the 2011 "too late" reply also answering the trial argument against `lowering`, and the
preclinical trials answering that reply, exactly as on the hypothesis. -/
def WlateL : World :=
  (W.add (.counter "late>trialsL" tooLate "trials>lowering")).add (.counter "early>lateL" earlyAlsoFails "late>trialsL")

/-- `W` with DIAN-TU moved from the preclinical statement to the other failed trials. -/
def Wdian : World :=
  { W with attacks := W.attacks.map fun a =>
      if a.stmt.id == "earlyAlsoFails" then
        { a with stmt := { a.stmt with evidence := a.stmt.evidence.filter (·.pmid != 34155411) } }
      else if a.stmt.id == "noBenefit" then
        { a with stmt := { a.stmt with evidence := a.stmt.evidence ++ earlyAlsoFails.evidence.filter (·.pmid == 34155411) } }
      else a }

/-- Today's core with the failed trials also entered against the hypothesis. -/
def cascadeT2 : Statement :=
  { cascadeT with id := "cascadeT2", evidence := cascadeT.evidence ++ refuting (noBenefit.evidence ++ earlyAlsoFails.evidence) }
/-- The same with the positive trials entered for it. -/
def cascadeT3 : Statement := { cascadeT2 with id := "cascadeT3", evidence := cascadeT2.evidence ++ lowering.evidence }

/-! ### One evidence kind, one step -/

def mapS (f : Evidence → Evidence) (s : Statement) : Statement := { s with evidence := s.evidence.map f }
def mapW (f : Evidence → Evidence) (w : World) : World :=
  { w with statements := w.statements.map (mapS f), attacks := w.attacks.map fun a => { a with stmt := mapS f a.stmt } }
def kindOf (p : Nat) (k : EvidenceKind) : Evidence → Evidence := fun e => if e.pmid == p then { e with kind := k } else e
/-- The kinds used here in order of weight: 9/10, 17/20, 4/5, 7/10, 3/5, 1/2, 3/10. `inVitro` stands
on the 1/2 rung. `hypothesis` has no rung. -/
def ladder : List EvidenceKind := [.metaAnalysis, .rct, .curatedDb, .mechanistic, .review, .observational, .textMined]
def rung (k : EvidenceKind) : Option Nat := ladder.findIdx? (· = if k = .inVitro then .observational else k)
def stepKind (up : Bool) (k : EvidenceKind) : Option EvidenceKind :=
  match rung k with
  | none => none
  | some i => if up then (if i = 0 then none else ladder[i - 1]?) else ladder[i + 1]?
/-- Every weighed paper of the case, once. -/
def allItems : List Evidence :=
  ((cascade :: star56 :: lowering :: W.attacks.map (·.stmt)).flatMap (·.evidence)).foldl
    (fun acc e => if acc.any (·.pmid == e.pmid) then acc else acc ++ [e]) []
/-- Move each paper one rung up and one rung down in turn: the moves that change a verdict in `y`. -/
def kindFlips (y : Nat) : List (Nat × EvidenceKind × String × Derivation.Verdict) :=
  allItems.flatMap fun e =>
    [true, false].flatMap fun up =>
      match stepKind up e.kind with
      | none => []
      | some k =>
        let f := kindOf e.pmid k
        [cascade, lowering, star56].filterMap fun s =>
          let v := (mapW f W).verdictAt y (mapS f s)
          if v = W.verdictAt y s then none else some (e.pmid, k, s.id, v)
/-- Each paper of the oligomer claim one rung down: the 2024 and 2025 verdicts. -/
def stepDownStar56 : List (Nat × Derivation.Verdict × Derivation.Verdict) :=
  star56.evidence.filterMap fun e =>
    (stepKind false e.kind).map fun k =>
      (e.pmid, (mapW (kindOf e.pmid k) W).verdictAt 2024 (mapS (kindOf e.pmid k) star56),
        (mapW (kindOf e.pmid k) W).verdictAt 2025 (mapS (kindOf e.pmid k) star56))

/-! ### What the review pins -/

/-- The missing 2023 critical review, un-answered: the hypothesis moves from (0.787, 0.105) to
(0.678, 0.230) and still reads `unsupported`, 0.021 short of `contested`. With a second 2023 review
of the same conclusion it reads `contested` from 2023, (0.595, 0.323) today: the expected answer. -/
theorem missing_critique :
    WK.problems = [] ∧ WK.notes = [] ∧ WK.sidesOK cascade = true
      ∧ WK.timeline cascade [2022, 2023, 2024, 2026] =
        [(2022, .unsupported), (2023, .unsupported), (2024, .unsupported), (2026, .unsupported)]
      ∧ WK.numsAt 2026 cascade = (9613905044510228 / 14180355364998941, 3255463268964591 / 14180355364998941)
      ∧ 1 / 4 - (WK.numsAt 2026 cascade).2 < 21 / 1000
      ∧ WK2.timeline cascade [2022, 2023, 2024, 2026] =
        [(2022, .unsupported), (2023, .contested), (2024, .contested), (2026, .contested)]
      ∧ WK2.numsAt 2026 cascade = (2403476261127557 / 4036708985571281, 2610971923125387 / 8073417971142562) := by
  decide +kernel

/-- The plaque-removal review answering the preclinical trials too: `lowering` is ESTABLISHED from
2023 (0.868, 0.074 today) and the hypothesis ESTABLISHED from 2022 (0.806, 0.084 today). Both
`contested`-or-`unsupported` verdicts of `W` rest on that one review not being applied to three
trials. With only A4 answered (the trial in which amyloid was not lowered) the verdicts of `W`
come back: `lowering` contested (0.523, 0.441), the hypothesis unsupported (0.791, 0.101). -/
theorem preclinical_trials_answered :
    Wans.problems = [] ∧ Wans.notes = [] ∧ Wans.layered = true
      ∧ Wans.timeline lowering [2021, 2022, 2023, 2026] =
        [(2021, .refuted), (2022, .unsupported), (2023, .established), (2026, .established)]
      ∧ Wans.timeline cascade [2021, 2022, 2023, 2026] =
        [(2021, .contested), (2022, .established), (2023, .established), (2026, .established)]
      ∧ Wans.numsAt 2026 lowering = (52817278360 / 60854174313, 1491522287 / 20284724771)
      ∧ Wans.numsAt 2026 cascade = (41388214808647322 / 51361944554530667, 4329882271976892 / 51361944554530667)
      ∧ Wsplit.problems = [] ∧ Wsplit.notes = []
      ∧ Wsplit.verdictAt 2026 lowering = .contested ∧ Wsplit.verdictAt 2026 cascade = .unsupported
      ∧ Wsplit.numsAt 2026 lowering = (124497870420 / 237834615673, 104939826679 / 237834615673)
      ∧ Wsplit.numsAt 2026 cascade = (139437492121141522 / 176243616249513367, 17791920657307092 / 176243616249513367) := by
  decide +kernel

/-- AM-11. `lowering` reads `refuted` from 2013 to 2021 in `W` only because the 2011 "too late"
reply was put on the hypothesis and not on `lowering`. Put on both, with the preclinical trials
answering it on both: `unsupported` until 2021, (0, 244/625) in 2020, and the same `contested`
from 2022. -/
theorem too_late_on_lowering :
    WlateL.problems = [] ∧ WlateL.notes = []
      ∧ WlateL.timeline lowering [2012, 2013, 2020, 2021, 2022, 2026] =
        [(2012, .unsupported), (2013, .unsupported), (2020, .unsupported), (2021, .unsupported),
          (2022, .contested), (2026, .contested)]
      ∧ WlateL.numsAt 2020 lowering = (0, 244 / 625) ∧ WlateL.numsAt 2021 lowering = (1343 / 7544, 1491 / 1886)
      ∧ WlateL.verdictAt 2026 cascade = .unsupported := by
  decide +kernel

/-- DIAN-TU counted with the other failed trials and not as a failure before symptoms: no verdict
of 2020, 2021, 2022 or 2026 changes. The "too late" reply is cut to 9/100 in 2021, not to 9/185. -/
theorem dian_tu_moved :
    Wdian.problems = [] ∧ Wdian.notes = []
      ∧ Wdian.timeline cascade [2020, 2021, 2022, 2026] = W.timeline cascade [2020, 2021, 2022, 2026]
      ∧ Wdian.timeline lowering [2020, 2021, 2022, 2026] = W.timeline lowering [2020, 2021, 2022, 2026]
      ∧ strengthOf Wdian 2021 "late>trials" = 9 / 100 ∧ strengthOf W 2021 "late>trials" = 9 / 185
      ∧ Wdian.numsAt 2021 cascade = (262724 / 486239, 187689 / 486239)
      ∧ Wdian.numsAt 2026 lowering = (4936569330 / 9259547719, 3990025138 / 9259547719) := by
  decide +kernel

/-- AM-13. With the three too-small undercuts left out (their papers report a small real benefit)
no 2026 verdict changes: `lowering` contested (0.534, 0.441), the hypothesis unsupported. -/
theorem too_small_left_out :
    (without ["mcid>clarity", "mcid>trailblazer", "mcid>emerge"]).numsAt 2026 lowering = (22090 / 41373, 6083 / 13791)
      ∧ (without ["mcid>clarity", "mcid>trailblazer", "mcid>emerge"]).verdictAt 2026 lowering = .contested
      ∧ (without ["mcid>clarity", "mcid>trailblazer", "mcid>emerge"]).verdictAt 2026 cascade = .unsupported := by
  decide +kernel

/-- AM-01, AM-04. Today's core when the failed trials are also entered against the hypothesis:
`unsupported` in 2020 at (13/69, 274/345), 0.006 short of `refuted`, and REFUTED from 2021. With
the positive trials entered for it as well: `contested` from 2023, (85/253, 166/253) today. The
`contested` of `today_cascade` in 2020 is a curation in which the trials do not count at all. -/
theorem today_other_curations :
    verdictsOf cascadeT2 [2014, 2020, 2021, 2023, 2026] =
        [(2014, .contested), (2020, .unsupported), (2021, .refuted), (2023, .refuted), (2026, .refuted)]
      ∧ nums cascadeT2 2020 = (13 / 69, 274 / 345) ∧ 4 / 5 - (nums cascadeT2 2020).2 < 6 / 1000
      ∧ verdictsOf cascadeT3 [2014, 2020, 2021, 2023, 2026] =
        [(2014, .contested), (2020, .unsupported), (2021, .unsupported), (2023, .contested), (2026, .contested)]
      ∧ nums cascadeT3 2026 = (85 / 253, 166 / 253) := by
  decide +kernel

/-- AM-07. The `established` of 2024 and 2025 on the oligomer claim does not survive one rung:
any one of its four un-retracted or late-retracted mouse and rat papers entered as `review` (3/5)
instead of `mechanistic` (7/10) makes both years `unsupported`. One of them (Billings 2007) shows
that training lowers Abeta*56 and delays decline, which is a correlation. -/
theorem star56_2024_one_rung :
    stepDownStar56 =
      [(16541076, .established, .established), (17251414, .unsupported, .unsupported),
        (17548355, .unsupported, .unsupported), (20031278, .unsupported, .unsupported),
        (23576130, .established, .unsupported), (28487416, .established, .established),
        (38433923, .unsupported, .unsupported)] := by
  decide +kernel

/-- `W` with the 2024 commentary entered beside the 2012 review in the statement that contradicts
the oligomer claim. -/
def WE : World :=
  { W with attacks := W.attacks.map fun (a : Attack) =>
      if a.id == "zoo>star56" then
        { a with stmt := { a.stmt with evidence := a.stmt.evidence ++ fraudEssay.evidence } }
      else a }

/-- The commentary on the fraud report as one more paper against the claim: `unsupported` in 2024
and 2025 as well, (0.677, 0.243) in 2026, 0.008 short of `contested`. -/
theorem one_more_paper_against_star56 :
    WE.problems = []
      ∧ WE.timeline star56 [2021, 2022, 2024, 2025, 2026] =
        [(2021, .established), (2022, .unsupported), (2024, .unsupported), (2025, .unsupported), (2026, .unsupported)]
      ∧ WE.numsAt 2026 star56 = (125201 / 185057, 44892 / 185057) := by
  decide +kernel

/-- Every weighed paper moved one rung up and one rung down, 55 papers, 2026. Five moves change a
verdict, all towards `established`: Scheuner 1996 up for the hypothesis; Billings, Cheng or Liu up,
or the Benilova review down, for the oligomer claim. No move changes `lowering`, and no move makes
the hypothesis `contested`. -/
theorem kind_one_step_2026 :
    allItems.length = 55
      ∧ kindFlips 2026 =
        [(8705854, .curatedDb, "cascade", .established), (17251414, .curatedDb, "star56", .established),
          (17548355, .curatedDb, "star56", .established), (38433923, .curatedDb, "star56", .established),
          (22286176, .observational, "star56", .established)] := by
  decide +kernel

/-- A paper with two roles. Pang 2023 supports `lowering` and also says the 2021 meta-analysis had
data errors. Entered a second time, as an undercut of that meta-analysis inside `noBenefit`, it
changes no 2026 verdict: ten other trial papers carry the statement. -/
def ackleyErrors : Statement where
  id := "ackleyErrors"
  text := "The 2021 instrumental-variable meta-analysis had data inconsistencies"
  claim := .effect amyloidLowering .neg (.phenotype decline)
  evidence := [{ pmid := 36043526, year := 2023, kind := .metaAnalysis, note := "Pang: second role, the correction" }]

theorem pang_second_role :
    (W.add (.undercut "pang>ackley" ackleyErrors "noBenefit" 33632704)).problems = []
      ∧ [cascade, lowering, star56].map ((W.add (.undercut "pang>ackley" ackleyErrors "noBenefit" 33632704)).verdictAt 2026)
        = [cascade, lowering, star56].map (W.verdictAt 2026) := by
  decide +kernel

/-! ## Tables (`#eval`) -/

def showVerdict (v : Derivation.Verdict) : String := (reprStr v).replace "BioLean.Derivation.Verdict." ""

/-- By year: own evidence, best curation today, and with attacks, as belief/disbelief and verdict. -/
def yearTable (s t : Statement) : String :=
  "\n".intercalate (yrs.map fun y =>
    let o := s.opinionAt y
    let c := t.opinionAt y
    let a := W.opinionAt y s
    s!"{y}  own {o.belief.toDecimal}/{o.disbelief.toDecimal} {showVerdict o.verdict}" ++
      s!"  | today {c.belief.toDecimal}/{c.disbelief.toDecimal} {showVerdict c.verdict}" ++
      s!"  | attacks {a.belief.toDecimal}/{a.disbelief.toDecimal} {showVerdict (W.verdictAt y s)}")

#eval IO.println ("cascade\n" ++ yearTable cascade cascadeT)
#eval IO.println ("star56\n" ++ yearTable star56 star56T)
#eval IO.println ("lowering\n" ++ yearTable lowering loweringT)

-- Per-item original against effective weight at the key years.
#eval IO.println (W.report 2021 star56)
#eval IO.println (W.report 2022 star56)
#eval IO.println (W.report 2024 star56)
#eval IO.println (W.report 2026 star56)
#eval IO.println (W.report 2021 lowering)
#eval IO.println (W.report 2023 lowering)
#eval IO.println (W.report 2026 lowering)
#eval IO.println (W.report 2020 cascade)
#eval IO.println (W.report 2021 cascade)
#eval IO.println (W.report 2026 cascade)
#eval IO.println (W.report 2026 belowMCID)
-- The strength of every attack in 2026.
#eval (W.strengths 2026).map fun p => (p.1, p.2.toDecimal)

end BioLean.Stress.Attack.Amyloid
