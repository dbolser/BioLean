import BioLean.Evidence

/-!
# Reactome probe (task G2.6): nine sampled immune reactions on the core as it is

Nine of the 100 reactions drawn by `scripts/immunology/probe_reactome.py` (seed 20261212, Reactome
release 98), written by hand from Reactome's own records, to fix what "stated in full", "stated with
loss" and "not stated" mean in `data/immunology/reactome_probe_sample.tsv`. No core change is used.
Reasoning and counts: `docs/g2-reactome-probe.md`.

How each part of a Reactome reaction is said:

| Reactome says | here |
|---|---|
| the reaction | a process named by its Reactome id |
| input, output | `has_input`, `has_output` |
| stoichiometry of the reaction | `Claim.consumes`, `Claim.produces` |
| compartment | the participant refined by `located_in` a GO component; the reaction `occurs_in` it |
| complex | a `component` named by its Reactome id (GO files complexes under components), `has_part` each member, `Claim.count` for copies |
| defined set ("any of") | a class named by its Reactome id; each member `is_a` the set |
| catalysis | the active unit `enables` the reaction; the reaction `is_a` the GO function |
| regulation | a signed `effect` of the regulator on the reaction |
| modified residue | the protein refined by `has_part` a PSI-MOD residue |
| paper | one evidence item per PMID |

What cannot be said, and so is lost: the **position** of a modified residue (p-S407 and p-S172 of one
protein would be one class), the **range** of a fragment (both caspase-1 subunits are UniProt P29466),
a **candidate** member of a set (Reactome is unsure; we have no "may be"), and an entity that has
**no id** outside Reactome (a name only).
-/

namespace BioLean.ReactomeProbe
open BioLean

abbrev E := Entity
def release : String := "Reactome release 98"

/-- One Reactome literature reference. Reactome does not say what the paper shows, so each is taken as
an author statement with a traceable reference (GO code TAS, ECO:0000304, kind `review` in
`data/evidence/evidence_codes.tsv`): the code Reactome's own GO annotation export uses. -/
def ref (pmid year : Nat) : Evidence :=
  { pmid, year, kind := .review, eco := some "ECO:0000304", note := s!"Reactome literature reference, {release}" }

/-- A reaction, a complex and a set are named by their Reactome ids. -/
def rxn (id label : String) : E .process := ⟨s!"Reactome:{id}", label⟩
def cplx (id label : String) : E .component := ⟨s!"Reactome:{id}", label⟩

def at_ {k : Kind} (e : E k) (c : E .component) : E k := e.inCtx { component := c }

structure Reaction where
  id : E .process
  papers : List Evidence
  claims : List Claim

def Reaction.statements (r : Reaction) : List Statement :=
  r.claims.map fun c => { id := s!"{r.id.curie}:{c}", text := toString c, claim := c, evidence := r.papers }

-- Relation and kinds are fixed by the helper, so `Rel.accepts` is decided once per helper.
def inP (r : E .process) (x : E .protein) : Claim := .rel Rel.hasInput r x
def inC (r : E .process) (x : E .chemical) : Claim := .rel Rel.hasInput r x
def inX (r : E .process) (x : E .component) : Claim := .rel Rel.hasInput r x
def inG (r : E .process) (x : E .gene) : Claim := .rel Rel.hasInput r x
def outP (r : E .process) (x : E .protein) : Claim := .rel Rel.hasOutput r x
def outC (r : E .process) (x : E .chemical) : Claim := .rel Rel.hasOutput r x
def outX (r : E .process) (x : E .component) : Claim := .rel Rel.hasOutput r x
def occursIn (r : E .process) (c : E .component) : Claim := .rel Rel.occursIn r c
def partP (x : E .component) (p : E .protein) : Claim := .rel Rel.hasPart x p
def partC (x : E .component) (p : E .chemical) : Claim := .rel Rel.hasPart x p
def partX (x y : E .component) : Claim := .rel Rel.hasPart x y
def memberP (p s : E .protein) : Claim := .rel Rel.isA p s
def memberX (p s : E .component) : Claim := .rel Rel.isA p s
def enablesP (p : E .protein) (r : E .process) : Claim := .rel Rel.enables p r
def enablesX (p : E .component) (r : E .process) : Claim := .rel Rel.enables p r
def isFunction (r : E .process) (f : E .function) : Claim := .rel Rel.isA r f
def fragmentOf (f p : E .protein) : Claim := .rel Rel.isA f p

/-! ## Compartments, small molecules, residues -/

def extracellular : E .component := ⟨"GO:0005576", "extracellular region"⟩
def plasmaMembrane : E .component := ⟨"GO:0005886", "plasma membrane"⟩
def cytosol : E .component := ⟨"GO:0005829", "cytosol"⟩
def nucleoplasm : E .component := ⟨"GO:0005654", "nucleoplasm"⟩
def phagosomeLumen : E .component := ⟨"GO:0097013", "phagocytic vesicle lumen"⟩
def phagosomeMembrane : E .component := ⟨"GO:0030670", "phagocytic vesicle membrane"⟩
def vesicleMembrane : E .component := ⟨"GO:0030659", "cytoplasmic vesicle membrane"⟩

def proton : E .chemical := ⟨"CHEBI:15378", "hydron"⟩
def water : E .chemical := ⟨"CHEBI:15377", "water"⟩
def ATP : E .chemical := ⟨"CHEBI:30616", "ATP(4-)"⟩
def ADP : E .chemical := ⟨"CHEBI:456216", "ADP(3-)"⟩
def calcium : E .chemical := ⟨"CHEBI:29108", "calcium(2+)"⟩

/-- PSI-MOD has no kind of its own in the core; a modified residue is a chemical part of the protein. -/
def phosphoSer : E .chemical := ⟨"MOD:00046", "O-phospho-L-serine"⟩

def phospho (p : E .protein) (residue : E .chemical) : E .protein := p.refine Rel.hasPart residue

/-! ## 1. R-HSA-449818, IL13 binds IL13RA2. Stated in full. -/

def IL13 := at_ (⟨"UniProtKB:P35225", "IL13"⟩ : E .protein) extracellular
def IL13RA2 := at_ (⟨"UniProtKB:Q14627", "IL13RA2"⟩ : E .protein) extracellular
def IL13_IL13RA2 := at_ (cplx "R-HSA-449798" "IL13:IL13RA2") extracellular

def r449818 : Reaction :=
  let r := rxn "R-HSA-449818" "IL13 binds IL13RA2"
  ⟨r, [ref 8663118 1996],
   [inP r IL13, inP r IL13RA2, outX r IL13_IL13RA2, occursIn r extracellular,
    partP IL13_IL13RA2 IL13, partP IL13_IL13RA2 IL13RA2]⟩

/-! ## 2. R-HSA-6788974, hypochlorous acid and nitrite give nitryl chloride. Stated in full, with
ChEBI ids alone. -/

def HOCl := at_ (⟨"CHEBI:24757", "hypochlorous acid"⟩ : E .chemical) phagosomeLumen
def nitrite := at_ (⟨"CHEBI:16301", "nitrite"⟩ : E .chemical) phagosomeLumen
def nitrylChloride := at_ (⟨"CHEBI:142774", "nitryl chloride"⟩ : E .chemical) phagosomeLumen

def r6788974 : Reaction :=
  let r := rxn "R-HSA-6788974" "Hypochlorous acid and nitrite react to nitryl chloride"
  ⟨r, [ref 9450756 1998, ref 8702599 1996],
   [inC r HOCl, inC r (at_ proton phagosomeLumen), inC r nitrite,
    outC r (at_ water phagosomeLumen), outC r nitrylChloride, occursIn r phagosomeLumen]⟩

/-! ## 3. R-HSA-6789092, NOX2 makes superoxide from oxygen. Stoichiometry, three compartments and
catalysis are all said. Marked "loss" in the sample only because subunits of the NOX2 complex carry
phosphates at known positions; the complex is named here and not unfolded. -/

def NADPH := at_ (⟨"CHEBI:57783", "NADPH(4-)"⟩ : E .chemical) cytosol
def NADP := at_ (⟨"CHEBI:58349", "NADP(3-)"⟩ : E .chemical) cytosol
def O2 := at_ (⟨"CHEBI:15379", "dioxygen"⟩ : E .chemical) phagosomeLumen
def superoxide := at_ (⟨"CHEBI:18421", "superoxide"⟩ : E .chemical) phagosomeLumen
def NOX2complex := at_ (cplx "R-HSA-5668618" "NOX2 complex:RAC2:GTP") phagosomeMembrane
def superoxideOxidase : E .function := ⟨"GO:0016175", "superoxide-generating NAD(P)H oxidase activity"⟩

def r6789092 : Reaction :=
  let r := rxn "R-HSA-6789092" "NOX2 generates superoxide anion from oxygen"
  ⟨r, [ref 11970843 2002, ref 10029572 1999],
   [inC r NADPH, inC r O2, .consumes r O2 2,
    outC r superoxide, .produces r superoxide 2, outC r (at_ proton cytosol), outC r NADP,
    occursIn r phagosomeMembrane, enablesX NOX2complex r, isFunction r superoxideOxidase]⟩

/-! ## 4. R-HSA-3249371, TBK1 phosphorylates STAT6 at Ser407. Stated with loss: the residue
position. "STAT6 with a phosphoserine" is said; "at 407" is not, and neither is TBK1's "at 172". -/

def STAT6 := at_ (⟨"UniProtKB:P42226", "STAT6"⟩ : E .protein) cytosol
def pSTAT6 := at_ (phospho ⟨"UniProtKB:P42226", "STAT6"⟩ phosphoSer) cytosol
def pTBK1 := at_ (phospho ⟨"UniProtKB:Q9UHD2", "TBK1"⟩ phosphoSer) cytosol
def STINGdimer := at_ (cplx "R-HSA-3134799" "STING:STING") vesicleMembrane
def STING_TBK1_STAT6 := at_ (cplx "R-HSA-3249391" "STING:p-S172-TBK1:STAT6") vesicleMembrane
def STING_TBK1 := at_ (cplx "R-HSA-2396005" "STING:p-S172-TBK1") vesicleMembrane
def serThrKinase : E .function := ⟨"GO:0004674", "protein serine/threonine kinase activity"⟩

def r3249371 : Reaction :=
  let r := rxn "R-HSA-3249371" "TBK1 phosphorylates STAT6 at Ser407"
  ⟨r, [ref 22000020 2011],
   [inX r STING_TBK1_STAT6, inC r (at_ ATP cytosol), .consumes r (at_ ATP cytosol) 2,
    outP r pSTAT6, .produces r pSTAT6 2, outC r (at_ ADP cytosol), .produces r (at_ ADP cytosol) 2,
    outX r STING_TBK1,
    partP STING_TBK1_STAT6 pTBK1, .count STING_TBK1_STAT6 pTBK1 2,
    partP STING_TBK1_STAT6 STAT6, .count STING_TBK1_STAT6 STAT6 2, partX STING_TBK1_STAT6 STINGdimer,
    partP STING_TBK1 pTBK1, .count STING_TBK1 pTBK1 2, partX STING_TBK1 STINGdimer,
    enablesP pTBK1 r, isFunction r serThrKinase]⟩

/-- The loss, as a fact about the core: a second phosphoserine form of STAT6 is the same class. -/
example : phospho (⟨"UniProtKB:P42226", "STAT6"⟩ : E .protein) phosphoSer = phospho ⟨"UniProtKB:P42226", "STAT6"⟩ phosphoSer := rfl

/-! ## 5. R-HSA-8848314, IL36:IL1RL2 binds IL1RAP. Stated in full: a defined set, a complex that has
the set as a part, and negative regulation by another complex. -/

def IL36 := at_ (⟨"Reactome:R-HSA-8848325", "IL36A,IL36B,IL36G"⟩ : E .protein) extracellular
def IL36A := at_ (⟨"UniProtKB:Q9UHA7", "IL36A"⟩ : E .protein) extracellular
def IL36B := at_ (⟨"UniProtKB:Q9NZH7", "IL36B"⟩ : E .protein) extracellular
def IL36G := at_ (⟨"UniProtKB:Q9NZH8", "IL36G"⟩ : E .protein) extracellular
def IL1RL2 := at_ (⟨"UniProtKB:Q9HB29", "IL1RL2"⟩ : E .protein) plasmaMembrane
def IL1RAP := at_ (⟨"UniProtKB:Q9NPH3", "IL1RAP"⟩ : E .protein) plasmaMembrane
def IL36_IL1RL2 := at_ (cplx "R-HSA-8848321" "IL36:IL1RL2") plasmaMembrane
def IL36_IL1RL2_IL1RAP := at_ (cplx "R-HSA-8848318" "IL36:IL1RL2:IL1RAP-1") plasmaMembrane
def antagonists := at_ (⟨"Reactome:R-HSA-8981684", "IL36RN, IL1F10"⟩ : E .protein) extracellular
def IL36RN := at_ (⟨"UniProtKB:Q9UBH0", "IL36RN"⟩ : E .protein) extracellular
def IL1F10 := at_ (⟨"UniProtKB:Q8WWZ1", "IL1F10"⟩ : E .protein) extracellular
def antagonist_IL1RL2 := at_ (cplx "R-HSA-8940997" "IL36RN,IL1F10:IL1RL2") plasmaMembrane

def r8848314 : Reaction :=
  let r := rxn "R-HSA-8848314" "IL36:IL1RL2 binds IL1RAP-1"
  ⟨r, [ref 14734551 2004],
   [inP r IL1RAP, inX r IL36_IL1RL2, outX r IL36_IL1RL2_IL1RAP, occursIn r plasmaMembrane,
    memberP IL36A IL36, memberP IL36B IL36, memberP IL36G IL36,
    partP IL36_IL1RL2 IL36, partP IL36_IL1RL2 IL1RL2,
    partX IL36_IL1RL2_IL1RAP IL36_IL1RL2, partP IL36_IL1RL2_IL1RAP IL1RAP,
    .effect antagonist_IL1RL2 .neg (.process r),
    memberP IL36RN antagonists, memberP IL1F10 antagonists,
    partP antagonist_IL1RL2 antagonists, partP antagonist_IL1RL2 IL1RL2]⟩

/-! ## 6. R-HSA-448702, caspase-1 tetramer formation. Stated with loss: the fragment ranges. Both
subunits come from UniProt P29466, so each is named by its Reactome id and said to be a form of
P29466; that one is residues 120 to 297 and the other 317 to 404 is in the label only. -/

def CASP1 : E .protein := ⟨"UniProtKB:P29466", "CASP1"⟩
def CASP1_p20 := at_ (⟨"Reactome:R-HSA-448686", "CASP1(120-297)"⟩ : E .protein) cytosol
def CASP1_p10 := at_ (⟨"Reactome:R-HSA-448704", "CASP1(317-404)"⟩ : E .protein) cytosol
def CASP1_dimer := at_ (cplx "R-HSA-448695" "CASP1(120-297):CASP1(317-404)") cytosol
def CASP1_tetramer := at_ (cplx "R-HSA-448691" "Caspase-1 tetramer") cytosol

def r448702 : Reaction :=
  let r := rxn "R-HSA-448702" "Caspase-1 active tetramer formation"
  ⟨r, [ref 8044845 1994],
   [inX r CASP1_dimer, .consumes r CASP1_dimer 2, outX r CASP1_tetramer, occursIn r cytosol,
    partX CASP1_tetramer CASP1_dimer, .count CASP1_tetramer CASP1_dimer 2,
    partP CASP1_dimer CASP1_p20, partP CASP1_dimer CASP1_p10,
    fragmentOf CASP1_p20 CASP1, fragmentOf CASP1_p10 CASP1]⟩

/-! ## 7. R-HSA-9699574, FOXO3-dependent BCL2L11 gene expression. A black box event: Reactome gives
the gene, the protein and the regulator, and no steps. All of that is stated. -/

def BCL2L11gene := at_ (⟨"ENSEMBL:ENSG00000153094", "BCL2L11 gene"⟩ : E .gene) nucleoplasm
def BCL2L11 := at_ (⟨"UniProtKB:O43521", "BCL2L11"⟩ : E .protein) cytosol
def FOXO3 := at_ (⟨"UniProtKB:O43524", "FOXO3"⟩ : E .protein) nucleoplasm

def r9699574 : Reaction :=
  let r := rxn "R-HSA-9699574" "FOXO3-dependent BCL2L11 gene expression"
  ⟨r, [ref 29309929 2018, ref 14981546 2004, ref 19064725 2009, ref 16266983 2005],
   [inG r BCL2L11gene, outP r BCL2L11, .effect FOXO3 .pos (.process r)]⟩

/-! ## 8. R-HSA-166721, MBL binds carbohydrate patterns on microbes. Stated with loss: "bacterial
mannose surface pattern" has no id outside Reactome, so it is a name. The nested complex and its
copy numbers (4 trimers of 3) are said. -/

def mannosePattern := at_ (⟨"Reactome:R-ALL-166718", "Bacterial mannose surface pattern"⟩ : E .chemical) plasmaMembrane
def MBL2 := at_ (⟨"UniProtKB:P11226", "MBL2"⟩ : E .protein) extracellular
def MASP1 := at_ (⟨"UniProtKB:P48740", "MASP1"⟩ : E .protein) extracellular
def MASP2 := at_ (⟨"UniProtKB:O00187", "MASP2"⟩ : E .protein) extracellular
def MBL2trimer := at_ (cplx "R-HSA-166675" "MBL2 trimer") extracellular
def MBL2dodecamer := at_ (cplx "R-HSA-166684" "MBL2 dodecamer") extracellular
def MASP1dimer := at_ (cplx "R-HSA-166693" "MASP1 dimer") extracellular
def MASP2dimer := at_ (cplx "R-HSA-166694" "MASP2-1 dimer") extracellular
def MBL_MASP := at_ (cplx "R-HSA-166710" "MBL2 dodecamer:MASP1 dimer:MASP2-1 dimer") extracellular
def MBL_MASP_pattern := at_ (cplx "R-HSA-166719" "MBL2 dodecamer:MASP1 dimer:MASP2-1 dimer:Bacterial mannose surface pattern") plasmaMembrane
def Ca := at_ calcium extracellular

def r166721 : Reaction :=
  let r := rxn "R-HSA-166721" "MBL binds to repetitive carbohydrate structures on the surfaces of microbes"
  ⟨r, [ref 11532276 2001, ref 10639434 2000, ref 15199963 2004, ref 15728497 2005],
   [inC r mannosePattern, inX r MBL_MASP, inC r Ca, .consumes r Ca 4, outX r MBL_MASP_pattern,
    partX MBL_MASP_pattern MBL_MASP, partC MBL_MASP_pattern Ca, .count MBL_MASP_pattern Ca 4,
    partC MBL_MASP_pattern mannosePattern,
    partX MBL_MASP MBL2dodecamer, partX MBL_MASP MASP1dimer, partX MBL_MASP MASP2dimer,
    partX MBL2dodecamer MBL2trimer, .count MBL2dodecamer MBL2trimer 4,
    partP MBL2trimer MBL2, .count MBL2trimer MBL2 3,
    partP MASP1dimer MASP1, .count MASP1dimer MASP1 2, partP MASP2dimer MASP2, .count MASP2dimer MASP2 2]⟩

/-! ## 9. R-HSA-199169, MHC class I interacts with CD160. Stated with loss: the input is a candidate
set. Its one sure member (HLA-C Cw3) is said to be a member; the candidate (any class I molecule with
beta-2-microglobulin), which Reactome marks as likely but not shown, is left out. -/

def CD160 := at_ (⟨"UniProtKB:O95971", "CD160"⟩ : E .protein) plasmaMembrane
def MHCforCD160 := at_ (cplx "R-HSA-199614" "MHC Class I molecules interacting with CD160") plasmaMembrane
def HLA_Cw3 := at_ (cplx "R-HSA-199562" "HLA-C Cw3 (group 1)") plasmaMembrane
def B2M := at_ (⟨"UniProtKB:P61769", "B2M"⟩ : E .protein) plasmaMembrane
def HLA_C := at_ (⟨"UniProtKB:P10321", "HLA-C"⟩ : E .protein) plasmaMembrane
def MHC_CD160 := at_ (cplx "R-HSA-198906" "MHC Class I interacting with CD160") plasmaMembrane

def r199169 : Reaction :=
  let r := rxn "R-HSA-199169" "MHC Class I interacts with CD160"
  ⟨r, [ref 17237375 2007, ref 16129954 2005],
   [inX r MHCforCD160, inP r CD160, outX r MHC_CD160, occursIn r plasmaMembrane,
    memberX HLA_Cw3 MHCforCD160, partP HLA_Cw3 B2M, partP HLA_Cw3 HLA_C,
    partX MHC_CD160 MHCforCD160, partP MHC_CD160 CD160]⟩

/-! ## All nine -/

def all : List Reaction :=
  [r449818, r6788974, r6789092, r3249371, r8848314, r448702, r9699574, r166721, r199169]

def statements : List Statement := all.flatMap Reaction.statements

#guard all.length == 9
#guard statements.length == 100
-- every statement carries at least one paper
#guard statements.all fun s => s.evidence.any (·.pmid != 0)

#eval r6789092.claims
#eval r3249371.claims
#eval (r8848314.statements.map (·.opinion.belief))

end BioLean.ReactomeProbe
