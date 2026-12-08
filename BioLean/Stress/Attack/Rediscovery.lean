import BioLean.Proto.Attack

/-!
# Program 11, case study "rediscovery": ideas that were ignored, not attacked

Written by hand. Stress set for the attack prototype (`BioLean/Proto/Attack.lean`); it changes
nothing in the core or in the prototype. Check it with
`lake env lean BioLean/Stress/Attack/Rediscovery.lean`. Tables: `data/stress/11/rediscovery/`
(`record.tsv`, `attacks.tsv`, `cases.tsv`), written by `scripts/stress/attack_rediscovery.py` from
the `OBS` lines this file prints.

Three histories, twelve statements, four attacks in the main world (two more attacks are variants).

* **Rous 1911.** "The Rous fowl sarcoma is caused by a filterable agent." Nine papers, 1911 to
  1970. No paper disputing the filtrate result was found, so nothing is aimed at it. A second
  statement holds the rabbit papilloma virus (1933, 1935): the general idea "viruses cause cancer"
  is what was ignored, and it is not a statement of this world.
* **McClintock 1950.** "Genetic elements transpose in maize." Seven papers, 1950 to 1984, no
  attack. The bacterial work (1969 to 1975) sits on its own statement. Her theory that the
  elements control development is a third statement, entered as `hypothesis` (weight 0) and left
  un-attacked: history says it fell, but no paper attacking it was found.
* **Mendel 1866.** "Inheritance is particulate": Mendel 1866 and the three papers of 1900.
  Weldon 1902 CONTRADICTS the laws; Bateson 1902 answers him (an attack on that attack). Fisher
  1936 ("too good to be true") UNDERCUTS the Mendel 1866 item; Edwards 1986 and Pires and Branco
  2010 are further papers of Fisher's statement. The replies to Fisher (2001, 2007, 2022) are an
  attack on his attack.

Every paper is entered once, with the standard weights. Each pin records what the prototype does,
not what it should do; the marks are in `cases.tsv`. Old papers with no PMID use `pmid := 0` and a
citation in the note; `record.tsv` says how each paper was checked and which were not.

**Reviewed 2026-11-14** by a reader who did not write it. What the review changed, and why:

* The brief calls these ideas "ignored, not attacked". On the published record that is true only
  of Mendel 1866 to 1899. Weldon attacked the laws in print in 1902 (read in full); the first
  version left that paper out, and with it the reply that the verdict turns out to depend on.
* The "ignored" stretches of Rous (1914 to 1927) and of maize transposition (1953 to 1982) were
  gaps in what had been entered, not in the literature. Two papers inside each gap are now
  entered (Rous, Robertson and Oliver 1919, Carrel 1926; Peterson 1970, Greenblatt 1974). Europe
  PMC lists many more. The flat stretches are those of the entered record.
* Monaghan and Corcos 1987 was entered as an undercut of the Tschermak 1900 item. It disputes his
  understanding, not his counts, and his paper (read in translation) reports the 3:1 ratio and
  says it confirms Mendel. The edge is out of the main world and kept as a variant
  (`gloss_costs`), because the prototype accepts it without complaint.
* Edwards 1986 is entered as a second paper of Fisher's statement (direction from the full text
  of Pires and Branco 2010).
* One real attack on Rous was found: Sturm, Gates and Murphy 1932 dispute that the agent is a
  virus. It bears on one term of the claim, not on the filtrate result (`one_word`).

What the file shows:

1. Nothing aimed at a statement: the prototype gives exactly today's core, in every year at every
   depth (`unattacked_is_core`).
2. No decay, proved for any world (section 5): belief is the same in every year of a gap between
   papers (`flat`, `flat_of_not_aimed`), and stays at its last value for ever (`flat_after`,
   `flat_after_last`).
3. Mendel's laws carry a little disbelief from 1902 and stay established in every year from 1900
   (`laws_established`), lowest 672/787 (0.854) in 1986 to 2000. Fisher's attack halves the weight
   of Mendel's own paper; the replies bring it most of the way back and never above its own weight
   (`laws_never_above`, `replies_never_lower`).
4. What goes wrong is pinned in section 7: the verdict rests on one reply (`leave_one_attack_out`:
   without Bateson 1902 the laws read "unsupported" from 1936 to 2000), on a four-paper record
   (`thin_record`), and on the curator not entering a gloss (`gloss_costs`). The debate about the
   data never reads "contested" (`debate_not_visible`), the answer depends on how the reply is
   aimed (`reply_aimed_four_ways`), the kind chosen for a re-analysis is a guess (`fisher_kind`),
   one paper with two findings can only be entered twice (`weldon_two_findings`), and an attack on
   one term of a claim hits the whole claim (`one_word`).
-/

namespace BioLean.Stress.Attack.Rediscovery
open BioLean BioLean.Proto.Attack

/-! ## 1. Entities

CURIEs checked in OLS4 on 2026-11-14, except the `BLN:` placeholders, which have no term. -/

def rousVirus : Entity .taxon := ⟨"NCBITaxon:11886", "Rous sarcoma virus"⟩
def viruses : Entity .taxon := ⟨"NCBITaxon:10239", "Viruses"⟩
def chicken : Entity .taxon := ⟨"NCBITaxon:9031", "Gallus gallus"⟩
def sarcoma : Entity .phenotype := ⟨"HP:0100242", "Sarcoma"⟩
def shopeVirus : Entity .taxon := ⟨"NCBITaxon:10623", "Kappapapillomavirus 2 (Shope papilloma virus)"⟩
def rabbit : Entity .taxon := ⟨"NCBITaxon:9986", "Oryctolagus cuniculus"⟩
def papilloma : Entity .phenotype := ⟨"HP:0012740", "Papilloma"⟩
def transposition : Entity .process := ⟨"GO:0032196", "transposition"⟩
def maize : Entity .taxon := ⟨"NCBITaxon:4577", "Zea mays"⟩
def ecoli : Entity .taxon := ⟨"NCBITaxon:562", "Escherichia coli"⟩
def development : Entity .process := ⟨"GO:0032502", "developmental process"⟩
def heredity : Entity .process := ⟨"BLN:heredity", "transmission of traits to offspring"⟩
def particulateMode : Entity .process := ⟨"BLN:particulate-inheritance", "particulate (Mendelian) inheritance"⟩
def mendelCounts : Entity .process := ⟨"BLN:mendel-1866-counts", "the counts reported in Mendel 1866"⟩
def biasedRecord : Entity .process := ⟨"BLN:biased-record", "a record biased towards its expectation"⟩
def falsifiedRecord : Entity .process := ⟨"BLN:falsified-record", "a deliberately falsified record"⟩
def tschermakCrosses : Entity .process := ⟨"BLN:tschermak-1900-crosses", "the pea crosses reported in Tschermak 1900"⟩
def segregationDemo : Entity .process := ⟨"BLN:demonstration-of-segregation", "a demonstration of Mendelian segregation"⟩
def weldonObjections : Entity .process := ⟨"BLN:weldon-1902-objections", "the objections to Mendel's laws in Weldon 1902"⟩
def soundObjection : Entity .process := ⟨"BLN:sound-objection", "an objection that survives a check against the original records"⟩

/-! ## 2. Statements -/

/-- Rous: the fowl sarcoma is caused by an agent that passes a filter. -/
def rsv : Statement where
  id := "rous-sarcoma-agent"
  text := "the Rous fowl sarcoma is caused by a filterable agent (Rous sarcoma virus)"
  claim := .effect rousVirus .pos (.phenotype (sarcoma.refine Rel.inTaxon chicken))
  evidence := [
    { pmid := 19867421, year := 1911, kind := .mechanistic, note := "Rous 1911 J Exp Med 13:397: a cell-free Berkefeld filtrate transmits the sarcoma" },
    { pmid := 19867749, year := 1914, kind := .mechanistic, note := "Rous & Murphy 1914 J Exp Med 19:52: filterable agents from three distinct chicken tumours" },
    { pmid := 19868320, year := 1919, kind := .mechanistic, note := "Rous, Robertson & Oliver 1919 J Exp Med 29:305: goose antisera stop the tumour-producing agent; antibodies to chicken tissue do not" },
    { pmid := 19869151, year := 1926, kind := .mechanistic, note := "Carrel 1926 J Exp Med 43:647: the agent of filtered sarcoma extract multiplies in culture only with fresh tissue, and gives tumours" },
    { pmid := 19869489, year := 1928, kind := .mechanistic, note := "Mueller 1928 J Exp Med 48:343: candle filtrates are infectious; cysteine keeps them so" },
    { pmid := 19870986, year := 1940, kind := .mechanistic, note := "Claude & Rothen 1940 J Exp Med 71:619: tumour-producing activity follows a purified ribonucleoprotein fraction" },
    { pmid := 13769267, year := 1960, kind := .observational, note := "Mellors & Munroe 1960 J Exp Med 112:963: viral antigens in sarcoma cells 4 days after inoculation" },
    { pmid := 19867215, year := 1962, kind := .mechanistic, note := "Morgan & Andrese 1962 J Exp Med 116:329: fibroblasts infected in vitro give sarcomas in chicks" },
    { pmid := 4317808, year := 1970, kind := .mechanistic, note := "Martin 1970 Nature 227:1021: a temperature-sensitive mutant; part of the viral genome is needed for transformation" }]

/-- Sturm, Gates and Murphy 1932, from Rous's own institute: the agent is not of the chemical
character of a virus. Used only in `one_word`; it disputes one term of `rsv`, not the filtrate. -/
def murphyEv : Evidence :=
  { pmid := 19870002, year := 1932, kind := .mechanistic, note := "Sturm, Gates & Murphy 1932 J Exp Med 55:441: ultra-violet inactivation of the tumour agent differs from that of bacteria, virus and phage" }

def notVirus : Statement where
  id := "rous-agent-not-a-virus"
  text := "the tumour-producing agent of Chicken Tumor I is of a different chemical character from viruses"
  claim := .notRel Rel.isA rousVirus viruses
  evidence := [murphyEv]

/-- The rabbit case, 1933 to 1935. Rous 1911 is not evidence for it. -/
def rabbitVirus : Statement where
  id := "rabbit-papilloma-virus"
  text := "a filterable virus causes papillomas, which progress to carcinoma, in rabbits"
  claim := .effect shopeVirus .pos (.phenotype (papilloma.refine Rel.inTaxon rabbit))
  evidence := [
    { pmid := 19870219, year := 1933, kind := .mechanistic, note := "Shope & Hurst 1933 J Exp Med 58:607: the papilloma agent is a filtrable virus" },
    { pmid := 19870432, year := 1935, kind := .mechanistic, note := "Rous & Beard 1935 J Exp Med 62:523: the virus is the primary cause of the carcinomas that follow" }]

/-- McClintock: genetic elements change position in the maize genome. -/
def maizeTE : Statement where
  id := "maize-transposition"
  text := "genetic elements transpose to new chromosomal positions in maize"
  claim := .rel Rel.capableOf maize transposition
  evidence := [
    { pmid := 15430309, year := 1950, kind := .mechanistic, note := "McClintock 1950 PNAS 36:344: transposition of Ds" },
    { pmid := 17247408, year := 1952, kind := .mechanistic, note := "Brink & Nilan 1952 Genetics 37:519: Modulator is transposed from the P locus (independent laboratory)" },
    { pmid := 17247459, year := 1953, kind := .mechanistic, note := "McClintock 1953 Genetics 38:579: transposition of Ds and Ac to selected loci" },
    { pmid := 24435949, year := 1970, kind := .mechanistic, note := "Peterson 1970 Theor Appl Genet 40:367: En transposes away from the a1 locus to linked and unlinked sites" },
    { pmid := 17248659, year := 1974, kind := .mechanistic, note := "Greenblatt 1974 Genetics 77:671: two predictions of the model of Modulator movement are met" },
    { pmid := 6313225, year := 1983, kind := .mechanistic, note := "Fedoroff, Wessler & Shure 1983 Cell 35:235: Ac and Ds cloned as insertions at Waxy" },
    { pmid := 6327080, year := 1984, kind := .mechanistic, note := "Pohlman, Fedoroff & Messing 1984 Cell 37:635: sequence of Ac; an ORF needed for transposition" }]

/-- The bacterial work of 1969 to 1975: a different organism, so a different statement. -/
def bactTE : Statement where
  id := "ecoli-transposition"
  text := "genetic elements insert at new sites in Escherichia coli and its plasmids"
  claim := .rel Rel.capableOf ecoli transposition
  evidence := [
    { pmid := 4903362, year := 1969, kind := .mechanistic, note := "Shapiro 1969 J Mol Biol 40:93: gal mutations caused by inserted DNA (direction from the title only)" },
    { pmid := 4609125, year := 1974, kind := .mechanistic, note := "Hedges & Jacob 1974 Mol Gen Genet 132:31: ampicillin resistance transposes from RP4 to other replicons" },
    { pmid := 1102715, year := 1975, kind := .mechanistic, note := "Kleckner et al. 1975 J Mol Biol 97:561: mutagenesis by insertion of a drug-resistance element (direction from the title only)" }]

/-- McClintock's theory that the elements control development. Entered as `hypothesis`: the papers
propose it; their data show transposition and changed gene action at single loci. -/
def control : Statement where
  id := "controlling-elements"
  text := "transposable controlling elements are the system that controls gene action in development"
  claim := .rel Rel.involvedIn (transposition.refine Rel.inTaxon maize) development
  evidence := [
    { pmid := 14942727, year := 1951, kind := .hypothesis, note := "McClintock 1951 Cold Spring Harb Symp Quant Biol 16:13: chromosome organization and genic expression" },
    { pmid := 13433592, year := 1956, kind := .hypothesis, note := "McClintock 1956 Cold Spring Harb Symp Quant Biol 21:197: controlling elements and the gene" }]

/-- The same two papers entered as data, to see what the other curation choice gives. -/
def controlAsData : Statement :=
  { control with evidence := control.evidence.map fun e => { e with kind := .mechanistic } }

def mendelNote : String := "Mendel 1866, Versuche ueber Pflanzen-Hybriden, doi:10.5962/bhl.title.61004"
def deVriesNote : String := "de Vries 1900 Ber Dtsch Bot Ges 18:83, doi:10.1111/j.1438-8677.1900.tb04884.x"
def corrensNote : String := "Correns 1900 Ber Dtsch Bot Ges 18:158, doi:10.1111/j.1438-8677.1900.tb04893.x"
def tschermakNote : String := "Tschermak 1900 Ber Dtsch Bot Ges 18:232, doi:10.1111/j.1438-8677.1900.tb04903.x"
def weldonNote : String := "Weldon 1902 Biometrika 1:228, doi:10.1093/biomet/1.2.228"
def batesonNote : String := "Bateson 1902, Mendel's Principles of Heredity: A Defence (Cambridge University Press)"
def fisherNote : String := "Fisher 1936 Ann Sci 1:115, doi:10.1080/00033793600200111"
def piresNote : String := "Pires & Branco 2010 Stat Sci 25:545, doi:10.1214/10-STS342"

/-- Mendel's laws, with the same four items as program 03 (case R12, the `data` variant). -/
def particulate : Statement where
  id := "particulate"
  text := "inheritance is particulate: factors segregate (Mendel's laws)"
  claim := .rel Rel.isA heredity particulateMode
  evidence := [
    { pmid := 0, year := 1866, kind := .mechanistic, note := mendelNote },
    { pmid := 0, year := 1900, kind := .mechanistic, note := deVriesNote },
    { pmid := 0, year := 1900, kind := .mechanistic, note := corrensNote },
    { pmid := 0, year := 1900, kind := .mechanistic, note := tschermakNote }]

/-- Weldon 1902. His own observations of graded seed colour and wrinkling in pea varieties, a
reading of other hybridisers, and the first test of fit of Mendel's counts. `observational`. -/
def weldonEv : Evidence := { pmid := 0, year := 1902, kind := .observational, note := weldonNote }

/-- Weldon's statement: the laws do not hold generally. It is the negation of `particulate`. -/
def lawsNotGeneral : Statement where
  id := "mendel-laws-not-general"
  text := "Mendel's laws do not hold generally, even for his own characters of peas; ancestry must be taken into account"
  claim := .notRel Rel.isA heredity particulateMode
  evidence := [weldonEv]

/-- Bateson's reply of the same year. -/
def defence : Statement where
  id := "weldon-objections-baseless"
  text := "Weldon's objections to Mendel's laws do not survive a check against the original records"
  claim := .notRel Rel.isA weldonObjections soundObjection
  evidence := [{ pmid := 0, year := 1902, kind := .review, note := batesonNote }]

/-- Fisher's statement about the DATA, not about the laws. All three papers are re-analyses of
published counts; `observational` is the nearest standard kind (see `fisher_kind`). -/
def tooGood : Statement where
  id := "mendel-data-too-good"
  text := "the counts in Mendel 1866 agree with expectation more closely than chance allows"
  claim := .rel Rel.isA mendelCounts biasedRecord
  evidence := [
    { pmid := 0, year := 1936, kind := .observational, note := fisherNote },
    { pmid := 3542070, year := 1986, kind := .observational, note := "Edwards 1986 Biol Rev 61:295: finds the fit too good; the results were adjusted, not censored (as described by Pires & Branco 2010)" },
    { pmid := 0, year := 2010, kind := .observational, note := piresNote }]

/-- The replies to Fisher. -/
def noFraud : Statement where
  id := "mendel-no-fraud"
  text := "Mendel did not falsify his data; Fisher's charge does not impeach the experiments"
  claim := .notRel Rel.isA mendelCounts falsifiedRecord
  evidence := [
    { pmid := 11353700, year := 2001, kind := .review, note := "Fairbanks & Rytting 2001 Am J Bot 88:737: Mendel did not fabricate his data" },
    { pmid := 17384156, year := 2007, kind := .review, note := "Hartl & Fairbanks 2007 Genetics 175:975: the allegation of deliberate falsification is unsupported" },
    { pmid := 35414696, year := 2022, kind := .review, note := "Fairbanks 2022 Heredity 129:4: 'falsified data' listed among the unfounded suppositions" }]

/-- Monaghan and Corcos on Tschermak. A statement of its own; aimed at nothing in the main world. -/
def notRediscoverer : Statement where
  id := "tschermak-not-rediscoverer"
  text := "Tschermak's 1900 papers do not show that he found or understood segregation"
  claim := .notRel Rel.isA tschermakCrosses segregationDemo
  evidence := [
    { pmid := 3302014, year := 1987, kind := .review, note := "Monaghan & Corcos 1987 J Hered 78:208: Tschermak was not a rediscoverer of Mendelism" }]

/-! ## 3. Attacks and worlds -/

/-- Weldon 1902 contradicts the laws as a whole. -/
def aWeldon : Attack := .contradict "weldon" lawsNotGeneral "particulate"
/-- Bateson 1902 says Weldon's attack does not apply. -/
def aBateson : Attack := .counter "bateson" defence "weldon"
/-- Fisher 1936 (with Edwards 1986 and Pires and Branco 2010) undercuts the Mendel 1866 item. -/
def aFisher : Attack := .undercut "fisher" tooGood "particulate" 0 mendelNote
/-- The replies say Fisher's attack does not apply. -/
def aReplies : Attack := .counter "replies" noFraud "fisher"
/-- NOT in the main world. Monaghan and Corcos 1987 entered as an undercut of the Tschermak 1900
item: a gloss, since the paper disputes his understanding and not his counts (`gloss_costs`). -/
def aMonaghan : Attack := .undercut "monaghan" notRediscoverer "particulate" 0 tschermakNote

def listed : List Statement := [rsv, rabbitVirus, maizeTE, bactTE, control, particulate]

/-- Today's core read through the prototype: no attacks. -/
def w0 : World where
  statements := listed

/-- Before the replies to Fisher. -/
def w1 : World where
  statements := listed
  attacks := [aWeldon, aBateson, aFisher]

/-- The whole record. -/
def w : World := w1.add aReplies

/-- Today's core can state Weldon 1902: a refuting item of the laws. It cannot state Bateson's
reply, Fisher's undercut or the replies to Fisher. -/
def particulateToday : Statement :=
  { particulate with evidence := particulate.evidence ++ [{ weldonEv with polarity := .refutes }] }

/-! ## 4. Printing -/

def vname : Derivation.Verdict → String
  | .established => "established"
  | .contested => "contested"
  | .refuted => "refuted"
  | .unsupported => "unsupported"

def cell (y : Nat) (o : Opinion) : String := s!"{y}: {vname o.verdict} ({o.belief}, {o.disbelief})"

/-- Today's core: the statement's own evidence, no attacks. -/
def todayAt (s : Statement) (ys : List Nat) : String :=
  "; ".intercalate (ys.map fun y => cell y (s.opinionAt y))

/-- The prototype. -/
def attackAt (w : World) (s : Statement) (ys : List Nat) : String :=
  "; ".intercalate (ys.map fun y => cell y (w.opinionAt y s))

/-- Original and effective weight of item `i` of `s`, by year. -/
def itemAt (w : World) (s : Statement) (i : Nat) (ys : List Nat) : String :=
  "; ".intercalate (ys.map fun y =>
    match (w.itemTable y s)[i]? with
    | some (_, o, e, by_) => s!"{y}: {o} -> {e}" ++ (if by_.isEmpty then "" else s!" (undercut by {", ".intercalate by_})")
    | none => s!"{y}: not published")

def strengthsAt (w : World) (ys : List Nat) : String :=
  "; ".intercalate (ys.map fun y =>
    s!"{y}: " ++ ", ".intercalate ((w.strengths y).map fun (id, b) => s!"{id} {b}"))

/-! ## 5. No decay, in general

Three small theorems about the prototype, true for any world and any weights. The evaluator reads
a statement only through `Statement.asOf`, so a year in which nothing new was published anywhere in
the world changes nothing: not for an un-attacked statement, not for an attacked one, not in a
cycle. There is no clock in the evaluator. -/

/-- A statement as of `y` is the statement as of `a` when none of its items falls in `(a, b]` and
`a ≤ y ≤ b`. -/
theorem asOf_gap (s : Statement) {a b y : Nat} (h : ∀ e ∈ s.evidence, e.year ≤ a ∨ b < e.year)
    (ha : a ≤ y) (hb : y ≤ b) : s.asOf y = s.asOf a := by
  simp only [Statement.asOf, Statement.mk.injEq, true_and]
  refine List.filter_congr fun e he => ?_
  rcases h e he with h' | h'
  · simp [h', le_trans h' ha]
  · have h1 : ¬ e.year ≤ y := by omega
    have h2 : ¬ e.year ≤ a := by omega
    simp [h1, h2]

theorem effOn_congr_year (st : State) {y y' : Nat} {s : Statement} (h : s.asOf y = s.asOf y') :
    effOn st y s = effOn st y' s := by
  simp only [effOn, h]

theorem state_congr_year (w : World) {y y' : Nat}
    (h : ∀ a ∈ w.attacks, a.stmt.asOf y = a.stmt.asOf y') (n : Nat) : w.state y n = w.state y' n := by
  induction n with
  | zero => rfl
  | succ n ih =>
    show w.step y (w.state y n) = w.step y' (w.state y' n)
    rw [ih]
    refine List.map_congr_left fun a ha => ?_
    simp only [attackOpinion, effOn_congr_year _ (h a ha)]

/-- Two years in which every statement of the world has the same published evidence give the same
opinion. -/
theorem opinionAt_congr_year (w : World) {y y' : Nat} {s : Statement} (hs : s.asOf y = s.asOf y')
    (h : ∀ a ∈ w.attacks, a.stmt.asOf y = a.stmt.asOf y') : w.opinionAt y s = w.opinionAt y' s := by
  simp only [World.opinionAt, World.opinionAtN, state_congr_year w h, effOn_congr_year _ hs]

/-- NO DECAY. If no item of `s` or of any attacking statement appears in `(a, b]`, the opinion on
`s` is the same in every year from `a` to `b`. -/
theorem flat (w : World) (s : Statement) {a b y : Nat}
    (hgap : ∀ t ∈ s :: w.attacks.map (·.stmt), ∀ e ∈ t.evidence, e.year ≤ a ∨ b < e.year)
    (ha : a ≤ y) (hb : y ≤ b) : w.opinionAt y s = w.opinionAt a s :=
  opinionAt_congr_year w (asOf_gap s (hgap s (by simp)) ha hb) fun x hx =>
    asOf_gap x.stmt (hgap x.stmt (List.mem_cons_of_mem _ (List.mem_map_of_mem hx))) ha hb

/-- NO DECAY, for ever. After the last item of `s` and of every attacking statement, the opinion on
`s` never changes again. -/
theorem flat_after (w : World) (s : Statement) {a y : Nat}
    (hlast : ∀ t ∈ s :: w.attacks.map (·.stmt), ∀ e ∈ t.evidence, e.year ≤ a) (ha : a ≤ y) :
    w.opinionAt y s = w.opinionAt a s :=
  flat w s (b := y) (fun t ht e he => Or.inl (hlast t ht e he)) ha le_rfl

/-- NO DECAY for a statement nothing is aimed at: only its own papers matter, whatever else the
world holds. -/
theorem flat_of_not_aimed (w : World) (s : Statement) (hw : ∀ a ∈ w.attacks, a.aimsAt s = false)
    {a b y : Nat} (hgap : ∀ e ∈ s.evidence, e.year ≤ a ∨ b < e.year) (ha : a ≤ y) (hb : y ≤ b) :
    w.opinionAt y s = w.opinionAt a s := by
  unfold World.opinionAt
  rw [World.opinionAtN_of_not_aimed w _ y s hw, World.opinionAtN_of_not_aimed w _ a s hw]
  simp only [Statement.opinionAt, asOf_gap s hgap ha hb]

/-- The same, after the statement's last paper: it stays as it is, which is what lets an ignored
idea be found again. -/
theorem flat_after_last (w : World) (s : Statement) (hw : ∀ a ∈ w.attacks, a.aimsAt s = false)
    {a y : Nat} (hlast : ∀ e ∈ s.evidence, e.year ≤ a) (ha : a ≤ y) :
    w.opinionAt y s = w.opinionAt a s :=
  flat_of_not_aimed w s hw (b := y) (fun e he => Or.inl (hlast e he)) ha le_rfl

/-! ## 6. The pins -/

/-- The data is clean: every aim resolves, nothing is entered twice, no cycle. -/
theorem clean : w.problems = [] ∧ w.notes = [] ∧ w.cycles = [] ∧ w.layered = true ∧ w1.problems = [] := by
  decide +kernel

/-- Nothing is aimed at the Rous, rabbit, maize, bacterial or control statements. -/
theorem not_aimed :
    ∀ s ∈ [rsv, rabbitVirus, maizeTE, bactTE, control], ∀ a ∈ w.attacks, a.aimsAt s = false := by
  decide +kernel

/-- With nothing aimed at it, a statement has exactly today's opinion: every year, every depth. -/
theorem unattacked_is_core (n y : Nat) :
    ∀ s ∈ [rsv, rabbitVirus, maizeTE, bactTE, control], w.opinionAtN n y s = s.opinionAt y :=
  fun s hs => World.opinionAtN_of_not_aimed w n y s (not_aimed s hs)

/-- The five statements nothing is aimed at have no disbelief in any year: never contested, never
refuted. -/
theorem never_disputed (year : Nat) :
    ∀ s ∈ [rsv, rabbitVirus, maizeTE, bactTE, control], (w.opinionAt year s).disbelief = 0 := by
  intro s hs
  simp only [List.mem_cons, List.not_mem_nil, or_false] at hs
  rcases hs with rfl | rfl | rfl | rfl | rfl <;>
    exact World.forall_opinionAt w (P := (·.disbelief = 0)) (by decide +kernel) year

/-! ### Rous 1911 -/

/-- The verdict by year. One paper is not enough (1911 to 1913); the second establishes it (1914). -/
theorem rsv_timeline :
    w.timeline rsv [1910, 1911, 1913, 1914, 1918, 1919, 1925, 1926, 1928, 1940, 1960, 1962, 1965, 1966, 1970, 2026] =
      [(1910, .unsupported), (1911, .unsupported), (1913, .unsupported), (1914, .established),
        (1918, .established), (1919, .established), (1925, .established), (1926, .established),
        (1928, .established), (1940, .established), (1960, .established), (1962, .established),
        (1965, .established), (1966, .established), (1970, .established), (2026, .established)] := by
  decide +kernel

/-- Belief in each year a paper appeared. Later work adds; nothing subtracts. -/
theorem rsv_nums :
    [1911, 1914, 1919, 1926, 1928, 1940, 1960, 1962, 1970].map (w.numsAt · rsv) =
      [(7 / 10, 0), (14 / 17, 0), (7 / 8, 0), (28 / 31, 0), (35 / 38, 0), (14 / 15, 0), (15 / 16, 0),
        (52 / 55, 0), (59 / 62, 0)] := by
  decide +kernel

/-- 1914 to 1918: 14/17 in every year. The stretch ends when Rous himself publishes again. -/
theorem rsv_flat_1914_1918 (y : Nat) (h1 : 1914 ≤ y) (h2 : y ≤ 1918) : w.numsAt y rsv = (14 / 17, 0) := by
  have h := flat_of_not_aimed w rsv (not_aimed rsv (by simp)) (a := 1914) (b := 1918) (by decide +kernel) h1 h2
  simp only [World.numsAt, h]
  decide +kernel

/-- 1919 to 1925: 7/8 in every year. -/
theorem rsv_flat_1919_1925 (y : Nat) (h1 : 1919 ≤ y) (h2 : y ≤ 1925) : w.numsAt y rsv = (7 / 8, 0) := by
  have h := flat_of_not_aimed w rsv (not_aimed rsv (by simp)) (a := 1919) (b := 1925) (by decide +kernel) h1 h2
  simp only [World.numsAt, h]
  decide +kernel

/-- 1940 to 1959, the longest gap in the entered record: 14/15 in every year. -/
theorem rsv_flat_1940_1959 (y : Nat) (h1 : 1940 ≤ y) (h2 : y ≤ 1959) : w.numsAt y rsv = (14 / 15, 0) := by
  have h := flat_of_not_aimed w rsv (not_aimed rsv (by simp)) (a := 1940) (b := 1959) (by decide +kernel) h1 h2
  simp only [World.numsAt, h]
  decide +kernel

/-- From 1970 on, for ever: 59/62. The 1966 Nobel prize is not an item and changes nothing. -/
theorem rsv_flat_from_1970 (y : Nat) (h : 1970 ≤ y) : w.numsAt y rsv = (59 / 62, 0) := by
  have h' := flat_after_last w rsv (not_aimed rsv (by simp)) (a := 1970) (by decide +kernel) h
  simp only [World.numsAt, h']
  decide +kernel

/-- The rabbit statement: nothing before 1933. Rous 1911 is evidence about a fowl tumour and does not
count here. -/
theorem rabbit_timeline :
    w.timeline rabbitVirus [1911, 1932, 1933, 1935, 1950] =
      [(1911, .unsupported), (1932, .unsupported), (1933, .unsupported), (1935, .established), (1950, .established)]
      ∧ [1932, 1933, 1935].map (w.numsAt · rabbitVirus) = [(0, 0), (7 / 10, 0), (14 / 17, 0)] := by
  decide +kernel

/-! ### McClintock 1950 -/

theorem maize_timeline :
    w.timeline maizeTE [1949, 1950, 1951, 1952, 1953, 1965, 1969, 1970, 1974, 1982, 1983, 1984, 2026] =
      [(1949, .unsupported), (1950, .unsupported), (1951, .unsupported), (1952, .established),
        (1953, .established), (1965, .established), (1969, .established), (1970, .established),
        (1974, .established), (1982, .established), (1983, .established), (1984, .established),
        (2026, .established)] := by
  decide +kernel

theorem maize_nums :
    [1950, 1952, 1953, 1970, 1974, 1983, 1984].map (w.numsAt · maizeTE) =
      [(7 / 10, 0), (14 / 17, 0), (7 / 8, 0), (28 / 31, 0), (35 / 38, 0), (14 / 15, 0), (49 / 52, 0)] := by
  decide +kernel

/-- 1953 to 1969, the longest gap in the entered record: 7/8 in every year. The bacterial paper of
1969 is not an item of this statement. -/
theorem maize_flat_1953_1969 (y : Nat) (h1 : 1953 ≤ y) (h2 : y ≤ 1969) : w.numsAt y maizeTE = (7 / 8, 0) := by
  have h := flat_of_not_aimed w maizeTE (not_aimed maizeTE (by simp)) (a := 1953) (b := 1969) (by decide +kernel) h1 h2
  simp only [World.numsAt, h]
  decide +kernel

/-- 1974 to 1982: 35/38 in every year. The bacterial paper of 1975 changes nothing here. -/
theorem maize_flat_1974_1982 (y : Nat) (h1 : 1974 ≤ y) (h2 : y ≤ 1982) : w.numsAt y maizeTE = (35 / 38, 0) := by
  have h := flat_of_not_aimed w maizeTE (not_aimed maizeTE (by simp)) (a := 1974) (b := 1982) (by decide +kernel) h1 h2
  simp only [World.numsAt, h]
  decide +kernel

theorem maize_flat_from_1984 (y : Nat) (h : 1984 ≤ y) : w.numsAt y maizeTE = (49 / 52, 0) := by
  have h' := flat_after_last w maizeTE (not_aimed maizeTE (by simp)) (a := 1984) (by decide +kernel) h
  simp only [World.numsAt, h']
  decide +kernel

/-- The bacterial statement rises on its own papers. -/
theorem bact_timeline :
    w.timeline bactTE [1968, 1969, 1974, 1975] =
      [(1968, .unsupported), (1969, .unsupported), (1974, .established), (1975, .established)]
      ∧ [1969, 1974, 1975].map (w.numsAt · bactTE) = [(7 / 10, 0), (14 / 17, 0), (7 / 8, 0)] := by
  decide +kernel

/-- The control theory, entered as proposed: belief 0 in every year. It is never established and
never refuted; "discarded" (after the operon, 1961) cannot be said without an attacking paper. -/
theorem control_never_moves (year : Nat) :
    (w.opinionAt year control).belief = 0 ∧ w.verdictAt year control = .unsupported :=
  World.forall_opinionAt w (P := fun o => o.belief = 0 ∧ o.verdict = .unsupported) (by decide +kernel) year

/-- The other curation choice: the same two papers entered as data establish the theory in 1956,
and with no attack it stays established for ever. -/
theorem control_as_data :
    [1951, 1956, 1965, 2026].map (fun y => ((controlAsData.opinionAt y).verdict, (controlAsData.opinionAt y).belief)) =
      [(.unsupported, 7 / 10), (.established, 14 / 17), (.established, 14 / 17), (.established, 14 / 17)] := by
  decide +kernel

/-! ### Mendel 1866, Weldon 1902, Fisher 1936 and the replies -/

/-- The verdict on the laws by year. Weldon, Fisher, Edwards, the replies and Pires and Branco move
the number and never the verdict. -/
theorem laws_timeline :
    w.timeline particulate [1865, 1866, 1899, 1900, 1901, 1902, 1935, 1936, 1986, 2000, 2001, 2007, 2010, 2022, 2026] =
      [(1865, .unsupported), (1866, .unsupported), (1899, .unsupported), (1900, .established),
        (1901, .established), (1902, .established), (1935, .established), (1936, .established),
        (1986, .established), (2000, .established), (2001, .established), (2007, .established),
        (2010, .established), (2022, .established), (2026, .established)] := by
  decide +kernel

/-- Belief and disbelief in the laws in each year something was published. Un-attacked: 28/31
(0.903) in 1900. Weldon, answered by Bateson: 0.882, with disbelief 0.024. Fisher: 0.858. Edwards
1986: 0.854, the lowest. The replies of 2001 and 2007: 0.866, 0.870. Pires and Branco 2010 take a
little back: 0.869. 2022: 0.872. -/
theorem laws_nums :
    [1866, 1900, 1902, 1936, 1986, 2001, 2007, 2010, 2022].map (w.numsAt · particulate) =
      [(7 / 10, 0), (28 / 31, 0), (112 / 127, 3 / 127), (392 / 457, 13 / 457), (672 / 787, 23 / 787),
        (2352 / 2717, 73 / 2717), (168 / 193, 5 / 193), (2296 / 2641, 69 / 2641), (2968 / 3403, 87 / 3403)] := by
  decide +kernel

/-- Today's core, for comparison. Weldon 1902 is a refuting item; nothing else can be stated. The
laws sit at 14/17 (0.824) with disbelief 3/34 from 1902, for ever. -/
theorem laws_today :
    [1866, 1899, 1900, 1901, 1902, 1936, 2022].map (fun y => ((particulateToday.opinionAt y).verdict,
        (particulateToday.opinionAt y).belief, (particulateToday.opinionAt y).disbelief)) =
      [(.unsupported, 7 / 10, 0), (.unsupported, 7 / 10, 0), (.established, 28 / 31, 0), (.established, 28 / 31, 0),
        (.established, 14 / 17, 3 / 34), (.established, 14 / 17, 3 / 34), (.established, 14 / 17, 3 / 34)] := by
  decide +kernel

/-- The strength of each attack by year. Weldon's is 1/5 from its first day: Bateson's reply is of
the same year. Fisher's is 1/2, then 2/3 with Edwards, 4/15 and 1/6 after the replies, 3/16 with
Pires and Branco, 3/22 after the 2022 reply. -/
theorem strengths_by_year :
    [1901, 1902, 1936, 1986, 2001, 2007, 2010, 2022].map w.strengths =
      [[("weldon", 0), ("bateson", 0), ("fisher", 0), ("replies", 0)],
        [("weldon", 1 / 5), ("bateson", 3 / 5), ("fisher", 0), ("replies", 0)],
        [("weldon", 1 / 5), ("bateson", 3 / 5), ("fisher", 1 / 2), ("replies", 0)],
        [("weldon", 1 / 5), ("bateson", 3 / 5), ("fisher", 2 / 3), ("replies", 0)],
        [("weldon", 1 / 5), ("bateson", 3 / 5), ("fisher", 4 / 15), ("replies", 3 / 5)],
        [("weldon", 1 / 5), ("bateson", 3 / 5), ("fisher", 1 / 6), ("replies", 3 / 4)],
        [("weldon", 1 / 5), ("bateson", 3 / 5), ("fisher", 3 / 16), ("replies", 3 / 4)],
        [("weldon", 1 / 5), ("bateson", 3 / 5), ("fisher", 3 / 22), ("replies", 9 / 11)]] := by
  decide +kernel

/-- Per item: PMID, original weight, effective weight, undercut by. Rows are Mendel 1866, de Vries,
Correns, Tschermak. An attack is listed from the start; its strength is 0 until its paper appears.
A contradiction touches no item. -/
theorem laws_items_1936 :
    w.itemTable 1936 particulate =
      [(0, 7 / 10, 7 / 20, ["fisher"]), (0, 7 / 10, 7 / 10, []), (0, 7 / 10, 7 / 10, []),
        (0, 7 / 10, 7 / 10, [])] := by
  decide +kernel

theorem laws_items_1986 :
    w.itemTable 1986 particulate =
      [(0, 7 / 10, 7 / 30, ["fisher"]), (0, 7 / 10, 7 / 10, []), (0, 7 / 10, 7 / 10, []),
        (0, 7 / 10, 7 / 10, [])] := by
  decide +kernel

theorem laws_items_2007 :
    w.itemTable 2007 particulate =
      [(0, 7 / 10, 7 / 12, ["fisher"]), (0, 7 / 10, 7 / 10, []), (0, 7 / 10, 7 / 10, []),
        (0, 7 / 10, 7 / 10, [])] := by
  decide +kernel

theorem laws_items_2022 :
    w.itemTable 2022 particulate =
      [(0, 7 / 10, 133 / 220, ["fisher"]), (0, 7 / 10, 7 / 10, []), (0, 7 / 10, 7 / 10, []),
        (0, 7 / 10, 7 / 10, [])] := by
  decide +kernel

/-- The weight of Mendel's own paper by year: 7/10, halved by Fisher, a third after Edwards, most of
the way back after the replies, a little down again in 2010. -/
theorem mendel_item_by_year :
    [1935, 1936, 1986, 2001, 2007, 2010, 2022].map (fun y => ((w.itemTable y particulate)[0]?).map (·.2.2.1)) =
      [some (7 / 10), some (7 / 20), some (7 / 30), some (77 / 150), some (7 / 12), some (91 / 160),
        some (133 / 220)] := by
  decide +kernel

/-- 1866 to 1899, the thirty-four ignored years: 7/10 in every one. This is the one gap that is a
gap in the literature and not in what was entered. -/
theorem laws_flat_1866_1899 (y : Nat) (h1 : 1866 ≤ y) (h2 : y ≤ 1899) : w.numsAt y particulate = (7 / 10, 0) := by
  have h := flat w particulate (a := 1866) (b := 1899) (by decide +kernel) h1 h2
  simp only [World.numsAt, h]
  decide +kernel

/-- 1902 to 1935: 112/127, with disbelief 3/127, in every year. A disputed statement does not
drift either. -/
theorem laws_flat_1902_1935 (y : Nat) (h1 : 1902 ≤ y) (h2 : y ≤ 1935) :
    w.numsAt y particulate = (112 / 127, 3 / 127) := by
  have h := flat w particulate (a := 1902) (b := 1935) (by decide +kernel) h1 h2
  simp only [World.numsAt, h]
  decide +kernel

/-- Timing with no date field: before 1902 the laws have exactly today's opinion. -/
theorem laws_before_weldon (y : Nat) (h : y < 1902) : w.opinionAt y particulate = particulate.opinionAt y :=
  World.opinionAt_before w y particulate fun a ha hs e he =>
    lt_of_lt_of_le h
      ((by decide +kernel : ∀ a ∈ w.attacks, a.aimsAt particulate = true → ∀ e ∈ a.stmt.evidence, 1902 ≤ e.year)
        a ha hs e he)

theorem laws_1900_2021 : ∀ y ∈ List.range' 1900 122, w.verdictAt y particulate = .established := by
  decide +kernel

/-- From 2022 on, for ever: nothing in this world changes again. -/
theorem laws_flat_from_2022 (y : Nat) (h : 2022 ≤ y) :
    w.numsAt y particulate = (2968 / 3403, 87 / 3403) := by
  have h' := flat_after w particulate (a := 2022) (by decide +kernel) h
  simp only [World.numsAt, h']
  decide +kernel

/-- The laws are established in every year from 1900, through Weldon, Fisher, the replies and
after. -/
theorem laws_established (y : Nat) (h : 1900 ≤ y) : w.verdictAt y particulate = .established := by
  rcases Nat.lt_or_ge y 2022 with h' | h'
  · exact laws_1900_2021 y (List.mem_range'_1.2 ⟨h, by omega⟩)
  · have h'' := flat_after w particulate (a := 2022) (by decide +kernel) h'
    simp only [World.verdictAt, h'']
    decide +kernel

/-- Weldon's contradiction, answered, never comes near the floor at which a dispute counts: the
disbelief in the laws is below 1/20 in every year. -/
theorem laws_disbelief_small (year : Nat) : (w.opinionAt year particulate).disbelief < 1 / 20 :=
  World.forall_opinionAt w (P := (·.disbelief < 1 / 20)) (by decide +kernel) year

/-- Never above: no chain of replies lifts the laws above what their own four papers give. -/
theorem laws_never_above (y : Nat) : (w.opinionAt y particulate).belief ≤ (particulate.opinionAt y).belief :=
  World.opinionAt_belief_le w y particulate (by decide +kernel)

/-- The replies to Fisher are on the side of the laws: adding them never lowers the laws, any year,
any depth. -/
theorem replies_never_lower (n y : Nat) :
    (w1.opinionAtN n y particulate).belief ≤ (w.opinionAtN n y particulate).belief :=
  World.reinstate_of_defends w1 aReplies particulate (by decide +kernel) n y

/-- A world on one variant of the laws statement. -/
def mk (p : Statement) (atks : List Attack) : World where
  statements := [p]
  attacks := atks

/-- Bateson's reply is on the side of the laws too. -/
theorem bateson_never_lowers (n y : Nat) :
    ((mk particulate [aWeldon, aFisher, aReplies]).opinionAtN n y particulate).belief ≤
      (((mk particulate [aWeldon, aFisher, aReplies]).add aBateson).opinionAtN n y particulate).belief :=
  World.reinstate_of_defends _ aBateson particulate (by decide +kernel) n y

/-- No cycle, so the answer does not depend on the number of rounds. -/
theorem depth_free (n : Nat) (hn : 4 ≤ n) (y : Nat) : w.opinionAtN n y particulate = w.opinionAt y particulate :=
  World.opinionAtN_of_layered w (by decide +kernel) y n hn particulate

/-- A supporting paper added to an attacker lowers the target: Edwards 1986 and Pires and Branco
2010 each take a little from the laws. -/
theorem attacker_papers_lower :
    (w.opinionAt 1986 particulate).belief < (w.opinionAt 1985 particulate).belief
      ∧ (w.opinionAt 2010 particulate).belief < (w.opinionAt 2009 particulate).belief := by
  decide +kernel

/-! ## 7. What goes wrong -/

def without (s : Statement) (note : String) : Statement :=
  { s with evidence := s.evidence.filter (·.note != note) }

def withoutPmid (s : Statement) (pmid : Nat) : Statement :=
  { s with evidence := s.evidence.filter (·.pmid != pmid) }

def asKind (s : Statement) (k : EvidenceKind) : Statement :=
  { s with evidence := s.evidence.map fun e => { e with kind := k } }

def keyYears : List Nat := [1902, 1936, 1986, 2001, 2007, 2010, 2022]

def verdictsAt (w : World) (s : Statement) (ys : List Nat) : List (Derivation.Verdict × ℚ) :=
  ys.map fun y => (w.verdictAt y s, (w.opinionAt y s).belief)

def full : List Attack := [aWeldon, aBateson, aFisher, aReplies]

/-- LEAVE EACH ATTACK OUT IN TURN. Rows: no attack; Fisher out (and the replies to him, which then
answer nothing); the replies to Fisher out; Weldon out (and Bateson); BATESON OUT; all in. Five rows
are established in every cell. With Bateson's reply left out the laws read "unsupported" in 1936
(49/62, 0.790) and 1986 (84/107, 0.785), and come back in 2001 only because the replies to Fisher
arrive. The verdict on Mendel's laws for sixty-five years rests on one polemic of 1902. -/
theorem leave_one_attack_out :
    [mk particulate [], mk particulate [aWeldon, aBateson], mk particulate [aWeldon, aBateson, aFisher],
        mk particulate [aFisher, aReplies], mk particulate [aWeldon, aFisher, aReplies], mk particulate full].map
        (fun v => verdictsAt v particulate keyYears) =
      [[(.established, 28 / 31), (.established, 28 / 31), (.established, 28 / 31), (.established, 28 / 31),
          (.established, 28 / 31), (.established, 28 / 31), (.established, 28 / 31)],
        [(.established, 112 / 127), (.established, 112 / 127), (.established, 112 / 127), (.established, 112 / 127),
          (.established, 112 / 127), (.established, 112 / 127), (.established, 112 / 127)],
        [(.established, 112 / 127), (.established, 392 / 457), (.established, 672 / 787), (.established, 672 / 787),
          (.established, 672 / 787), (.established, 952 / 1117), (.established, 952 / 1117)],
        [(.established, 28 / 31), (.established, 98 / 111), (.established, 168 / 191), (.established, 588 / 661),
          (.established, 42 / 47), (.established, 574 / 643), (.established, 742 / 829)],
        [(.established, 14 / 17), (.unsupported, 49 / 62), (.unsupported, 84 / 107), (.established, 294 / 367),
          (.established, 21 / 26), (.established, 287 / 356), (.established, 371 / 458)],
        [(.established, 112 / 127), (.established, 392 / 457), (.established, 672 / 787), (.established, 2352 / 2717),
          (.established, 168 / 193), (.established, 2296 / 2641), (.established, 2968 / 3403)]] := by
  decide +kernel

/-- Leave each paper of the Fisher debate out in turn (the 2001, 2007 and 2022 replies, then Edwards
1986, then Pires and Branco 2010): belief in the laws in 2022 moves in the third decimal place and
the verdict not at all. -/
theorem leave_one_debate_paper_out :
    [mk particulate [aWeldon, aBateson, aFisher, .counter "replies" (withoutPmid noFraud 11353700) "fisher"],
        mk particulate [aWeldon, aBateson, aFisher, .counter "replies" (withoutPmid noFraud 17384156) "fisher"],
        mk particulate [aWeldon, aBateson, aFisher, .counter "replies" (withoutPmid noFraud 35414696) "fisher"],
        mk particulate [aWeldon, aBateson, .undercut "fisher" (withoutPmid tooGood 3542070) "particulate" 0 mendelNote, aReplies],
        mk particulate [aWeldon, aBateson, .undercut "fisher" (without tooGood piresNote) "particulate" 0 mendelNote, aReplies]].map
        (fun v => (v.verdictAt 2022 particulate, (v.opinionAt 2022 particulate).belief)) =
      [(.established, 2296 / 2641), (.established, 2296 / 2641), (.established, 2296 / 2641),
        (.established, 4368 / 5003), (.established, 4368 / 5003)] := by
  decide +kernel

def thinYears : List Nat := [1900, 1902, 1936, 1986, 2000, 2001, 2022]

/-- A THIN RECORD. Leave one paper of 1900 out of the laws statement (de Vries, Correns, Tschermak in
turn) and the laws read "unsupported" from 1986 to 2000: 1372/1717 (0.7991, short of 4/5 by one part
in a thousand). Today's core, with the same paper left out and Weldon as a refuting item, is worse:
7/9 (0.778), "unsupported" from 1902 for ever. The record stops at 1900 on the supporting side. -/
theorem thin_record :
    [without particulate deVriesNote, without particulate corrensNote, without particulate tschermakNote].map
        (fun p => verdictsAt (mk p full) p thinYears) =
      List.replicate 3 [(.established, 7 / 8), (.established, 28 / 33), (.established, 812 / 1007),
          (.unsupported, 1372 / 1717), (.unsupported, 1372 / 1717), (.established, 5012 / 6107),
          (.established, 2156 / 2591)]
      ∧ (mk (without particulate deVriesNote) full).problems = []
      ∧ [1900, 1902, 1990, 2022].map (fun y => (((without particulateToday deVriesNote).opinionAt y).verdict,
          ((without particulateToday deVriesNote).opinionAt y).belief, ((without particulateToday deVriesNote).opinionAt y).disbelief)) =
        [(.established, 7 / 8, 0), (.unsupported, 7 / 9, 1 / 9), (.unsupported, 7 / 9, 1 / 9), (.unsupported, 7 / 9, 1 / 9)] := by
  decide +kernel

/-- Leaving out Mendel 1866 itself (with Fisher, who then has no target) does not flip anything. -/
theorem thin_record_other :
    verdictsAt (mk (without particulate mendelNote) [aWeldon, aBateson]) (without particulate mendelNote) [1900, 1902, 2022] =
      [(.established, 7 / 8), (.established, 28 / 33), (.established, 28 / 33)] := by
  decide +kernel

/-- The main world with Monaghan and Corcos 1987 entered as an undercut of the Tschermak item. -/
def wGloss : World := mk particulate (full ++ [aMonaghan])

/-- A GLOSS COSTS, AND NOTHING REPORTS IT. Monaghan and Corcos dispute Tschermak's understanding of
his crosses. His paper reports the 3:1 ratio and nobody disputes the counts. Entered as an undercut
of the item anyway, the world is clean (`problems` and `notes` empty), a review that is itself
"unsupported" (3/5) removes three fifths of the paper (7/10 to 7/25), the laws fall from 0.854 to
0.811 in 1987, and on the thin record they read "unsupported" from 1986 to 2022 and for ever. The
prototype checks that an aim resolves, not what the attacking paper disputes. -/
theorem gloss_costs :
    wGloss.problems = [] ∧ wGloss.notes = []
      ∧ wGloss.verdictAt 1990 notRediscoverer = .unsupported ∧ wGloss.numsAt 1990 notRediscoverer = (3 / 5, 0)
      ∧ wGloss.itemTable 1987 particulate =
        [(0, 7 / 10, 7 / 30, ["fisher"]), (0, 7 / 10, 7 / 10, []), (0, 7 / 10, 7 / 10, []),
          (0, 7 / 10, 7 / 25, ["monaghan"])]
      ∧ verdictsAt wGloss particulate [1986, 1987, 2001, 2022] =
        [(.established, 672 / 787), (.established, 4438 / 5473), (.established, 16058 / 19343),
          (.established, 6874 / 8179)]
      ∧ verdictsAt (mk (without particulate deVriesNote) (full ++ [aMonaghan])) (without particulate deVriesNote)
          [1986, 1987, 2001, 2007, 2010, 2022] =
        [(.unsupported, 1372 / 1717), (.unsupported, 2506 / 3541), (.unsupported, 9926 / 13211),
          (.unsupported, 742 / 967), (.unsupported, 3346 / 4381), (.unsupported, 4438 / 5743)] := by
  decide +kernel

/-- WEAK ATTACKERS DO A LOT. In 1990 both attacking statements are themselves "unsupported" (two
re-analyses, 2/3; one set of observations, 1/2), yet the first removes two thirds of Mendel's paper.
The verdict thresholds are not applied to an attacker; its belief is used as it is. -/
theorem weak_attackers_do_much :
    w.verdictAt 1990 tooGood = .unsupported ∧ w.numsAt 1990 tooGood = (2 / 3, 0)
      ∧ w.verdictAt 1990 lawsNotGeneral = .unsupported ∧ w.numsAt 1990 lawsNotGeneral = (1 / 2, 0)
      ∧ w.strengths 1990 = [("weldon", 1 / 5), ("bateson", 3 / 5), ("fisher", 2 / 3), ("replies", 0)]
      ∧ w.itemTable 1990 particulate =
        [(0, 7 / 10, 7 / 30, ["fisher"]), (0, 7 / 10, 7 / 10, []), (0, 7 / 10, 7 / 10, []),
          (0, 7 / 10, 7 / 10, [])] := by
  decide +kernel

/-- Fisher's world with the three re-analyses given another kind. -/
def wKind (k : EvidenceKind) : World :=
  mk particulate [aWeldon, aBateson, .undercut "fisher" (asKind tooGood k) "particulate" 0 mendelNote, aReplies]

/-- THE KIND IS A GUESS. No standard kind fits a statistical re-analysis of published counts. Entered
as observational (the choice here), review, mechanistic or meta-analysis, Fisher leaves Mendel's paper
7/20, 7/25, 21/100 or 7/100 of its 7/10 in 1936. The laws stay established under all four, lowest in
1986: 0.854, 0.852, 0.851, 0.849. -/
theorem fisher_kind :
    [EvidenceKind.observational, .review, .mechanistic, .metaAnalysis].map
        (fun k => (((wKind k).itemTable 1936 particulate)[0]?.map (·.2.2.1), verdictsAt (wKind k) particulate [1936, 1986, 2022])) =
      [(some (7 / 20), [(.established, 392 / 457), (.established, 672 / 787), (.established, 2968 / 3403)]),
        (some (7 / 25), [(.established, 266 / 311), (.established, 952 / 1117), (.established, 16576 / 19021)]),
        (some (21 / 100), [(.established, 2296 / 2691), (.established, 4256 / 5001), (.established, 6104 / 7009)]),
        (some (7 / 100), [(.established, 2632 / 3097), (.established, 5152 / 6067), (.established, 3112 / 3577)])] := by
  decide +kernel

/-- Weldon's and Bateson's papers with other kinds. -/
def wWB (kw kb : EvidenceKind) : World :=
  mk particulate [.contradict "weldon" (asKind lawsNotGeneral kw) "particulate",
    .counter "bateson" (asKind defence kb) "weldon", aFisher, aReplies]

/-- The kinds of Weldon's and Bateson's papers are guesses too. Rows: as entered (observational,
review); Weldon as review; Weldon as mechanistic; Bateson as observational; Bateson as mechanistic;
Weldon one step up and Bateson one step down together. Established in every cell, lowest 588/703
(0.836). -/
theorem weldon_bateson_kind :
    [(EvidenceKind.observational, EvidenceKind.review), (.review, .review), (.mechanistic, .review),
        (.observational, .observational), (.observational, .mechanistic), (.review, .observational)].map
        (fun (kw, kb) => verdictsAt (wWB kw kb) particulate [1902, 1936, 1986, 2022]) =
      [[(.established, 112 / 127), (.established, 392 / 457), (.established, 672 / 787), (.established, 2968 / 3403)],
        [(.established, 532 / 607), (.established, 1862 / 2187), (.established, 3192 / 3767), (.established, 14098 / 16273)],
        [(.established, 168 / 193), (.established, 1764 / 2089), (.established, 3024 / 3599), (.established, 4452 / 5177)],
        [(.established, 7 / 8), (.established, 147 / 173), (.established, 126 / 149), (.established, 371 / 429)],
        [(.established, 119 / 134), (.established, 833 / 963), (.established, 714 / 829), (.established, 6307 / 7177)],
        [(.established, 98 / 113), (.established, 343 / 408), (.established, 588 / 703), (.established, 2597 / 3032)]] := by
  decide +kernel

/-- One step up and one step down on the ladder of standard weights (3/10, 1/2, 3/5, 7/10, 4/5). -/
def stepKinds : EvidenceKind → List EvidenceKind
  | .observational => [.textMined, .review]
  | .review => [.observational, .mechanistic]
  | .mechanistic => [.review, .curatedDb]
  | _ => []

def setKindAt : List Evidence → Nat → EvidenceKind → List Evidence
  | [], _, _ => []
  | e :: es, 0, k => { e with kind := k } :: es
  | e :: es, i + 1, k => e :: setKindAt es i k

def setKind (s : Statement) (i : Nat) (k : EvidenceKind) : Statement :=
  { s with evidence := setKindAt s.evidence i k }

/-- Every (item, new kind) pair one step away, for one statement. -/
def steps (s : Statement) : List (Nat × EvidenceKind) :=
  (List.range s.evidence.length).flatMap fun i =>
    match s.evidence[i]? with
    | some e => (stepKinds e.kind).map fun k => (i, k)
    | none => []

/-- The main world rebuilt from five statements. -/
def build (p tg nf lw df : Statement) : World :=
  mk p [.contradict "weldon" lw "particulate", .counter "bateson" df "weldon",
    .undercut "fisher" tg "particulate" 0 mendelNote, .counter "replies" nf "fisher"]

/-- Every world that differs from the main one by the kind of one evidence item, moved one step. -/
def oneStep : List (World × Statement) :=
  (steps particulate).map (fun (i, k) => (build (setKind particulate i k) tooGood noFraud lawsNotGeneral defence, setKind particulate i k)) ++
  (steps tooGood).map (fun (i, k) => (build particulate (setKind tooGood i k) noFraud lawsNotGeneral defence, particulate)) ++
  (steps noFraud).map (fun (i, k) => (build particulate tooGood (setKind noFraud i k) lawsNotGeneral defence, particulate)) ++
  (steps lawsNotGeneral).map (fun (i, k) => (build particulate tooGood noFraud (setKind lawsNotGeneral i k) defence, particulate)) ++
  (steps defence).map (fun (i, k) => (build particulate tooGood noFraud lawsNotGeneral (setKind defence i k), particulate))

/-- ONE KIND, ONE STEP. All twelve evidence items of the five statements, each moved one step up and
one step down: twenty-four worlds. The laws are established in every one, in 1900, 1902, 1936, 1986
and 2022. On the full record no single kind decides the verdict. (The lowest is 0.838, with one
paper of 1900 entered as a review.) -/
theorem kind_one_step :
    oneStep.length = 24
      ∧ oneStep.all (fun (v, p) => [1900, 1902, 1936, 1986, 2022].all fun y => v.verdictAt y p == .established) = true := by
  decide +kernel

/-- The replies entered on Fisher's statement itself, as refuting items: no attack on the attack. -/
def tooGoodDisputed : Statement :=
  { tooGood with evidence := tooGood.evidence ++ noFraud.evidence.map fun e => { e with polarity := .refutes } }

/-- A: the replies say the attack does not apply (the encoding used above). -/
def wA : World := mk particulate full
/-- B: the replies contradict Fisher's statement as a whole. -/
def wB : World := mk particulate [aWeldon, aBateson, aFisher, .contradict "replies" noFraud "mendel-data-too-good"]
/-- C: the replies undercut the Fisher 1936 paper, and so leave the 1986 and 2010 papers alone. -/
def wC : World := mk particulate [aWeldon, aBateson, aFisher, .undercut "replies" noFraud "mendel-data-too-good" 0 fisherNote]
/-- D: the replies are refuting items of Fisher's statement. -/
def wD : World := mk particulate [aWeldon, aBateson, .undercut "fisher" tooGoodDisputed "particulate" 0 mendelNote]

def fisherStrength (v : World) (y : Nat) : Option ℚ := List.lookup "fisher" (v.strengths y)

/-- THE AIM OF THE REPLY MATTERS. Strength of Fisher's attack in 2007, 2010 and 2022, then the weight
of Mendel's paper in the same years.

* A (on the attack): 1/6, 3/16, 3/22. The replies of 2001 and 2007 also discount the 2010 paper, which
  was written after them and in answer to them.
* B (contradiction) and D (refuting items) agree exactly: 1/3, 3/7, 6/17.
* C (on the 1936 paper): 8/15, 15/22, 21/31. The 1986 and 2010 papers are untouched, so the attack
  is stronger than Fisher alone ever was (1/2) and Mendel's paper stays below its 1936 weight.

All four are clean, and every one keeps the laws established. -/
theorem reply_aimed_four_ways :
    [wA, wB, wC, wD].map (fun v => ([2007, 2010, 2022].map (fisherStrength v),
        [2007, 2010, 2022].map fun y => ((v.itemTable y particulate)[0]?).map (·.2.2.1))) =
      [([some (1 / 6), some (3 / 16), some (3 / 22)], [some (7 / 12), some (91 / 160), some (133 / 220)]),
        ([some (1 / 3), some (3 / 7), some (6 / 17)], [some (7 / 15), some (2 / 5), some (77 / 170)]),
        ([some (8 / 15), some (15 / 22), some (21 / 31)], [some (49 / 150), some (49 / 220), some (7 / 31)]),
        ([some (1 / 3), some (3 / 7), some (6 / 17)], [some (7 / 15), some (2 / 5), some (77 / 170)])]
      ∧ [wA, wB, wC, wD].map (fun v => (v.problems, v.notes)) = [([], []), ([], []), ([], []), ([], [])]
      ∧ [wA, wB, wC, wD].map (fun v => v.timeline particulate keyYears) =
        List.replicate 4 (keyYears.map fun y => (y, Derivation.Verdict.established)) := by
  decide +kernel

/-- Each form of the reply is on the side of the laws (the reinstatement check holds for all three). -/
theorem every_reply_defends :
    w1.defends aReplies particulate = true
      ∧ w1.defends (.contradict "replies" noFraud "mendel-data-too-good") particulate = true
      ∧ w1.defends (.undercut "replies" noFraud "mendel-data-too-good" 0 fisherNote) particulate = true := by
  decide +kernel

/-- THE DEBATE IS NOT VISIBLE. Under A, the encoding the design asks for, nothing ever reads
"contested": Fisher's statement is "unsupported" (3/4, 0) and the replies' statement is "established"
(9/11, 0) in 2022, on three reviews that share an author. Under B the same papers give Fisher's
statement contested in every year from 2001. -/
theorem debate_not_visible :
    [2001, 2007, 2010, 2022].map (fun y => (w.verdictAt y tooGood, w.numsAt y tooGood)) =
        [(.unsupported, 2 / 3, 0), (.unsupported, 2 / 3, 0), (.unsupported, 3 / 4, 0), (.unsupported, 3 / 4, 0)]
      ∧ [2001, 2007, 2010, 2022].map (fun y => (w.verdictAt y noFraud, w.numsAt y noFraud)) =
        [(.unsupported, 3 / 5, 0), (.unsupported, 3 / 4, 0), (.unsupported, 3 / 4, 0), (.established, 9 / 11, 0)]
      ∧ [2001, 2007, 2010, 2022].map (fun y => (wB.verdictAt y tooGood, wB.numsAt y tooGood)) =
        [(.contested, 4 / 9, 1 / 3), (.contested, 1 / 3, 1 / 2), (.contested, 3 / 7, 3 / 7),
          (.contested, 6 / 17, 9 / 17)] := by
  decide +kernel

/-- Today's core can say the debate is contested, with no attack at all: enter the replies as refuting
items of Fisher's statement. It gives the numbers of B and D. What today's core cannot say is that
this bears on the weight of Mendel's paper. -/
theorem today_says_contested :
    [2001, 2007, 2010, 2022].map (fun y => ((tooGoodDisputed.opinionAt y).verdict,
        (tooGoodDisputed.opinionAt y).belief, (tooGoodDisputed.opinionAt y).disbelief)) =
      [(.contested, 4 / 9, 1 / 3), (.contested, 1 / 3, 1 / 2), (.contested, 3 / 7, 3 / 7),
        (.contested, 6 / 17, 9 / 17)] := by
  decide +kernel

/-- Weldon 1902 entered a second time, as the first paper of the too-good statement. -/
def tooGood1902 : Statement := { tooGood with evidence := weldonEv :: tooGood.evidence }

def wTwo : World := mk particulate [aWeldon, aBateson, .undercut "fisher" tooGood1902 "particulate" 0 mendelNote, aReplies]

/-- ONE PAPER, TWO FINDINGS. Weldon 1902 also holds the first test of fit of Mendel's counts ("the
odds against a result as good as this or better are 20 to 1"), thirty-four years before Fisher. The
main world enters the paper once, as the contradiction, so the weight of Mendel's paper starts to
fall in 1936. Entered a second time, as a paper of the too-good statement, the fall starts in 1902
(7/10 to 7/20), reaches 7/40 in 1986, and the paper counts twice against the laws: once as
disbelief, once as lost support. The world is clean, nothing reports it, and the laws stay
established (lowest 952/1117, 0.852). -/
theorem weldon_two_findings :
    [1901, 1902, 1936, 1986, 2022].map (fun y => ((wTwo.itemTable y particulate)[0]?).map (·.2.2.1)) =
        [some (7 / 10), some (7 / 20), some (7 / 30), some (7 / 40), some (329 / 550)]
      ∧ verdictsAt wTwo particulate [1902, 1936, 1986, 2022] =
        [(.established, 392 / 457), (.established, 672 / 787), (.established, 952 / 1117), (.established, 7504 / 8609)]
      ∧ wTwo.problems = [] ∧ wTwo.notes = [] := by
  decide +kernel

/-- Sturm, Gates and Murphy 1932 as a contradiction of the Rous statement. -/
def wWord : World := mk rsv [.contradict "murphy" notVirus "rous-sarcoma-agent"]

/-- Today's core says the same thing with a refuting item. -/
def rsvDisputedToday : Statement :=
  { rsv with evidence := rsv.evidence ++ [{ murphyEv with polarity := .refutes }] }

/-- AN ATTACK ON ONE TERM HITS THE WHOLE CLAIM. The 1932 paper disputes that the agent is a virus,
not that a cell-free filtrate transmits the tumour. The claim of `rsv` names the virus as its
subject, and an aim can only pick out a statement or one of its papers. Entered as a contradiction
(or, today, as a refuting item: the same numbers), the filtrate result reads "unsupported" from 1932
to 1939 (7/9, with disbelief 7/45) and is established again in 1940. Nobody doubted the filtrate
result in those years. Left out, the dispute is not said at all. -/
theorem one_word :
    [1931, 1932, 1939, 1940, 1970].map (fun y => (wWord.verdictAt y rsv, wWord.numsAt y rsv)) =
        [(.established, 35 / 38, 0), (.unsupported, 7 / 9, 7 / 45), (.unsupported, 7 / 9, 7 / 45),
          (.established, 21 / 26, 7 / 52), (.established, 59 / 69, 7 / 69)]
      ∧ [1931, 1932, 1939, 1940, 1970].map (fun y => ((rsvDisputedToday.opinionAt y).verdict,
          (rsvDisputedToday.opinionAt y).belief, (rsvDisputedToday.opinionAt y).disbelief)) =
        [(.established, 35 / 38, 0), (.unsupported, 7 / 9, 7 / 45), (.unsupported, 7 / 9, 7 / 45),
          (.established, 21 / 26, 7 / 52), (.established, 59 / 69, 7 / 69)]
      ∧ wWord.problems = [] ∧ wWord.notes = [] := by
  decide +kernel

/-! ## 8. Tables and the lines the script reads

`OBS <case> <column> <text>`: `scripts/stress/attack_rediscovery.py` joins these with the case
descriptions. Every number printed here is also pinned above. -/

def obs (case col text : String) : String := s!"OBS\t{case}\t{col}\t{text}"

def bothCols (case : String) (s : Statement) (ys : List Nat) : List String :=
  [obs case "today" (todayAt s ys), obs case "attack" (attackAt w s ys)]

/-- The laws: today's core holds Weldon 1902 as a refuting item, the prototype holds the attacks. -/
def lawsCols (case : String) (ys : List Nat) : List String :=
  [obs case "today" (todayAt particulateToday ys), obs case "attack" (attackAt w particulate ys)]

def obsLines : List String :=
  bothCols "R1" rsv [1910, 1911, 1913] ++
  bothCols "R2" rsv [1914, 1918, 1919, 1925, 1926, 1927] ++
  bothCols "R3" rsv [1927, 1928, 1940, 1960, 1962, 1965, 1966, 1970, 2026] ++
  bothCols "R4" rsv [1911, 1914, 1919, 1926, 1928, 1940, 1960, 1962, 1970] ++
  [obs "R5" "today" ("fowl: " ++ todayAt rsv [1950] ++ "; rabbit: " ++ todayAt rabbitVirus [1932, 1935, 1950]),
    obs "R5" "attack" ("fowl: " ++ attackAt w rsv [1950] ++ "; rabbit: " ++ attackAt w rabbitVirus [1932, 1935, 1950]),
    obs "R6" "today" ("the 1932 paper as a refuting item of the statement: " ++ todayAt rsvDisputedToday [1931, 1932, 1939, 1940, 1970] ++
      "; left out: " ++ todayAt rsv [1932]),
    obs "R6" "attack" ("the 1932 paper as a contradiction of the statement: " ++ attackAt wWord rsv [1931, 1932, 1939, 1940, 1970] ++
      "; left out: " ++ attackAt w rsv [1932])] ++
  bothCols "M1" maizeTE [1949, 1950, 1951, 1952, 1953] ++
  bothCols "M2" maizeTE [1953, 1965, 1969, 1970, 1973, 1974, 1982] ++
  bothCols "M3" maizeTE [1982, 1983, 1984, 2026] ++
  [obs "M4" "today" ("maize: " ++ todayAt maizeTE [1968, 1969, 1974, 1975] ++ "; E. coli: " ++ todayAt bactTE [1968, 1969, 1974, 1975]),
    obs "M4" "attack" ("maize: " ++ attackAt w maizeTE [1968, 1969, 1974, 1975] ++ "; E. coli: " ++ attackAt w bactTE [1968, 1969, 1974, 1975])] ++
  [obs "M5" "today" ("as hypothesis: " ++ todayAt control [1951, 1956, 1965, 2026] ++ "; as data: " ++ todayAt controlAsData [1951, 1956, 1965, 2026]),
    obs "M5" "attack" ("as hypothesis: " ++ attackAt w control [1951, 1956, 1965, 2026] ++ "; as data: " ++
      attackAt (mk controlAsData []) controlAsData [1951, 1956, 1965, 2026])] ++
  lawsCols "G1" [1865, 1866, 1880, 1899] ++
  lawsCols "G2" [1899, 1900] ++
  lawsCols "G3" [1935, 1936, 1990] ++
  [obs "G4" "attack" ("weight of the Mendel 1866 item, " ++ itemAt w particulate 0 [1935, 1936, 1985, 1986]),
    obs "G5" "attack" ("weight of the Mendel 1866 item, " ++ itemAt w particulate 0 [1986, 2000, 2001, 2007] ++
      "; strengths, " ++ strengthsAt (mk particulate [aFisher, aReplies]) [1986, 2001, 2007]),
    obs "G6" "attack" ("weight of the Mendel 1866 item, " ++ itemAt w particulate 0 [2007, 2009, 2010, 2022] ++
      "; laws: " ++ attackAt w particulate [2009, 2010]),
    obs "G7" "today" ("Fisher's statement with the replies as refuting items: " ++ todayAt tooGoodDisputed [2001, 2007, 2010, 2022]),
    obs "G7" "attack" ("Fisher's statement: " ++ attackAt w tooGood [2010, 2022] ++ "; the replies' statement: " ++
      attackAt w noFraud [2010, 2022] ++ "; with the replies as a contradiction instead: " ++ attackAt wB tooGood [2010, 2022]),
    obs "G8" "today" ("laws: " ++ todayAt particulateToday [1986, 1987] ++ "; Monaghan and Corcos's statement, held on its own: " ++
      todayAt notRediscoverer [1986, 1987]),
    obs "G8" "attack" ("aimed at nothing: laws: " ++ attackAt w particulate [1986, 1987] ++ "; weight of the Tschermak 1900 item, " ++
      itemAt w particulate 3 [1986, 1987] ++ "; their statement: " ++ attackAt w notRediscoverer [1986, 1987] ++
      " | if entered as an undercut of the Tschermak item: weight " ++ itemAt wGloss particulate 3 [1986, 1987] ++
      "; laws: " ++ attackAt wGloss particulate [1986, 1987, 2022]),
    obs "G9" "today" ("Weldon in: " ++ todayAt particulateToday [1936, 1986, 2022] ++ "; Weldon out: " ++ todayAt particulate [1936, 1986, 2022]),
    obs "G9" "attack" ("no attack: " ++ attackAt (mk particulate []) particulate [1936, 1986, 2022] ++
      "; Fisher out: " ++ attackAt (mk particulate [aWeldon, aBateson]) particulate [1936, 1986, 2022] ++
      "; replies to Fisher out: " ++ attackAt (mk particulate [aWeldon, aBateson, aFisher]) particulate [1936, 1986, 2022] ++
      "; Weldon out: " ++ attackAt (mk particulate [aFisher, aReplies]) particulate [1936, 1986, 2022] ++
      "; Bateson out: " ++ attackAt (mk particulate [aWeldon, aFisher, aReplies]) particulate [1936, 1986, 2000, 2001, 2022] ++
      "; all in: " ++ attackAt w particulate [1936, 1986, 2022]),
    obs "G10" "today" ("de Vries 1900 left out: " ++ todayAt (without particulateToday deVriesNote) [1900, 1902, 1990, 2022]),
    obs "G10" "attack" ("de Vries 1900 left out: " ++
      attackAt (mk (without particulate deVriesNote) full) (without particulate deVriesNote)
        [1900, 1902, 1936, 1986, 1990, 2000, 2001, 2022]),
    obs "G11" "today" ("Weldon 1902 as a refuting item: " ++ todayAt particulateToday [1901, 1902, 1910]),
    obs "G11" "attack" (attackAt w particulate [1901, 1902, 1910] ++ "; strengths, " ++ strengthsAt (mk particulate [aWeldon, aBateson]) [1901, 1902] ++
      "; without Bateson's reply: " ++ attackAt (mk particulate [aWeldon]) particulate [1902])]

#eval IO.println ("\n".intercalate obsLines)

/-- Per item, original against effective weight, at the key years. -/
def itemRows (y : Nat) : String :=
  s!"{y}\n" ++ "\n".intercalate ((w.itemTable y particulate).zip particulate.evidence |>.map fun ((_, o, e, by_), ev) =>
    s!"  {o.toDecimal} -> {e.toDecimal}  {(ev.note.splitOn ",").head!}" ++
      (if by_.isEmpty then "" else s!"  (undercut by {", ".intercalate by_})"))

#eval IO.println ("ITEMS of 'inheritance is particulate': original -> effective weight\n" ++
  "\n".intercalate ([1935, 1936, 1986, 2001, 2007, 2010, 2022].map itemRows))

#eval IO.println ("STRENGTHS " ++ strengthsAt w [1901, 1902, 1936, 1986, 2001, 2007, 2010, 2022])

#eval IO.println (w.report 1990 particulate)
#eval IO.println (w.report 2022 particulate)
#eval IO.println (w.report 1920 rsv)
#eval IO.println (w.report 1965 maizeTE)

end BioLean.Stress.Attack.Rediscovery
