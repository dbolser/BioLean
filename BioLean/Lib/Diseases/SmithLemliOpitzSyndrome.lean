import BioLean.Lib.Diseases.Skeleton

/-! Generated from DisMech `Smith-Lemli-Opitz_syndrome.yaml` (commit 6785e66) by
`scripts/diseases/dismech_skeleton.py`. Do not edit by hand. Steps, links and quotes are
DisMech's (Monarch Initiative, https://github.com/monarch-initiative/dismech). The links are
unsigned and carry no belief; the cited papers are candidates, not evidence. -/

set_option maxRecDepth 4096

namespace BioLean.Diseases.SmithLemliOpitzSyndrome
open BioLean.Disease

/-! ## Steps -/

def s_dhcr7Deficiency : Entity .phenotype := ⟨"BIOLEAN:smith_lemli_opitz_syndrome.dhcr7_deficiency", "DHCR7 Deficiency"⟩
def s_7DehydrocholesterolAccumulation : Entity .chemical := ⟨"CHEBI:17759", "cholesta-5,7-dien-3beta-ol"⟩
def s_relativeCholesterolDeficiency : Entity .phenotype := ⟨"BIOLEAN:smith_lemli_opitz_syndrome.relative_cholesterol_deficiency", "Relative Cholesterol Deficiency"⟩
def s_impairedSmoothenedActivation : Entity .process := ⟨"GO:0007224", "smoothened signaling pathway"⟩
def s_congenitalMalformationPattern : Entity .phenotype := ⟨"BIOLEAN:smith_lemli_opitz_syndrome.congenital_malformation_pattern", "Congenital Malformation Pattern"⟩
def s_7DHCDerivedOxysterolToxicity : Entity .chemical := ⟨"CHEBI:53030", "oxysterol"⟩
def s_oxidativeStressLinkedAutophagy : Entity .phenotype := ⟨"BIOLEAN:smith_lemli_opitz_syndrome.oxidative_stress_linked_autophagy", "Oxidative Stress-Linked Autophagy"⟩
def s_prematureNeurogenesis : Entity .phenotype := ⟨"BIOLEAN:smith_lemli_opitz_syndrome.premature_neurogenesis", "Premature Neurogenesis"⟩

/-! ## Symptoms and other link targets -/

def p_intellectualDisability : Entity .phenotype := ⟨"HP:0001249", "Intellectual disability"⟩
def p_microcephaly : Entity .phenotype := ⟨"HP:0000252", "Microcephaly"⟩
def p_prenatalGrowthRestriction : Entity .phenotype := ⟨"HP:0001511", "Intrauterine growth retardation"⟩
def p_postnatalGrowthRetardation : Entity .phenotype := ⟨"HP:0008897", "Postnatal growth retardation"⟩
def p_23ToeSyndactyly : Entity .phenotype := ⟨"HP:0004691", "2-3 toe syndactyly"⟩
def p_cleftPalate : Entity .phenotype := ⟨"HP:0000175", "Cleft palate"⟩
def p_postaxialPolydactyly : Entity .phenotype := ⟨"HP:0100259", "Postaxial polydactyly"⟩
def p_underdevelopedExternalGenitaliaInMales : Entity .phenotype := ⟨"HP:0000032", "Abnormal male external genitalia morphology"⟩
def o_serum7Dehydrocholesterol : Entity .phenotype := ⟨"BIOLEAN:smith_lemli_opitz_syndrome.biochemical.serum_7_dehydrocholesterol", "Serum 7-dehydrocholesterol"⟩
def o_plasmaCholesterol : Entity .chemical := ⟨"CHEBI:16113", "cholesterol"⟩

/-! ## Genes -/

def g_dhcr7 : Entity .gene := ⟨"HGNC:2860", "DHCR7"⟩
def g_abca1 : Entity .gene := ⟨"HGNC:29", "ABCA1"⟩

/-! ## The skeleton -/

def steps : List Step := [
  { name := "DHCR7 Deficiency", target := .phenotype s_dhcr7Deficiency, curie := s_dhcr7Deficiency.curie,
    grounding := .severalTerms, annotations := [{ slot := "genes", curie := "hgnc:2860", label := "DHCR7", modifier := "DECREASED" }, { slot := "molecular_functions", curie := "GO:0047598", label := "7-dehydrocholesterol reductase activity", modifier := "DECREASED" }, { slot := "biological_processes", curie := "GO:0006695", label := "cholesterol biosynthetic process", modifier := "DECREASED" }] },
  { name := "7-Dehydrocholesterol Accumulation", target := .amount s_7DehydrocholesterolAccumulation, curie := s_7DehydrocholesterolAccumulation.curie,
    grounding := .term, annotations := [{ slot := "chemical_entities", curie := "CHEBI:17759", label := "cholesta-5,7-dien-3beta-ol", modifier := "INCREASED" }] },
  { name := "Relative Cholesterol Deficiency", target := .phenotype s_relativeCholesterolDeficiency, curie := s_relativeCholesterolDeficiency.curie,
    grounding := .severalTerms, annotations := [{ slot := "chemical_entities", curie := "CHEBI:16113", label := "cholesterol", modifier := "DECREASED" }, { slot := "biological_processes", curie := "GO:0042632", label := "cholesterol homeostasis", modifier := "DYSREGULATED" }] },
  { name := "Impaired Smoothened Activation", target := .process s_impairedSmoothenedActivation, curie := s_impairedSmoothenedActivation.curie,
    grounding := .term, annotations := [{ slot := "biological_processes", curie := "GO:0007224", label := "smoothened signaling pathway", modifier := "DECREASED" }] },
  { name := "Congenital Malformation Pattern", target := .phenotype s_congenitalMalformationPattern, curie := s_congenitalMalformationPattern.curie,
    grounding := .undirectedTerm, annotations := [{ slot := "biological_processes", curie := "GO:0048598", label := "embryonic morphogenesis", modifier := "DYSREGULATED" }] },
  { name := "7-DHC-Derived Oxysterol Toxicity", target := .amount s_7DHCDerivedOxysterolToxicity, curie := s_7DHCDerivedOxysterolToxicity.curie,
    grounding := .term, annotations := [{ slot := "chemical_entities", curie := "CHEBI:53030", label := "oxysterol", modifier := "INCREASED" }] },
  { name := "Oxidative Stress-Linked Autophagy", target := .phenotype s_oxidativeStressLinkedAutophagy, curie := s_oxidativeStressLinkedAutophagy.curie,
    grounding := .severalTerms, annotations := [{ slot := "cell_types", curie := "CL:0000057", label := "fibroblast" }, { slot := "biological_processes", curie := "GO:0006979", label := "response to oxidative stress", modifier := "INCREASED" }, { slot := "biological_processes", curie := "GO:0006914", label := "autophagy", modifier := "INCREASED" }, { slot := "biological_processes", curie := "GO:0000423", label := "mitophagy", modifier := "INCREASED" }] },
  { name := "Premature Neurogenesis", target := .phenotype s_prematureNeurogenesis, curie := s_prematureNeurogenesis.curie,
    grounding := .severalTerms, annotations := [{ slot := "biological_processes", curie := "GO:0022008", label := "neurogenesis", modifier := "INCREASED" }, { slot := "biological_processes", curie := "GO:0030182", label := "neuron differentiation", modifier := "INCREASED" }] }
]

def links : List UnsignedLink := [
  { id := "dhcr7Deficiency__7DehydrocholesterolAccumulation", agent := s_dhcr7Deficiency, target := .amount s_7DehydrocholesterolAccumulation, targetKind := .step, linkType := "DIRECT",
    candidates := [
      { pmid := 23059950, polarity := .supports, snippet := "The enzymatic deficiency results in decreased cholesterol and increased 7DHC levels, both during embryonic development and after birth." }] },
  { id := "dhcr7Deficiency__relativeCholesterolDeficiency", agent := s_dhcr7Deficiency, target := .phenotype s_relativeCholesterolDeficiency, targetKind := .step, linkType := "DIRECT",
    candidates := [
      { pmid := 23059950, polarity := .supports, snippet := "The enzymatic deficiency results in decreased cholesterol and increased 7DHC levels, both during embryonic development and after birth." }] },
  { id := "dhcr7Deficiency__prenatalGrowthRestriction", agent := s_dhcr7Deficiency, target := .phenotype p_prenatalGrowthRestriction, targetKind := .symptom, linkType := "INDIRECT_UNKNOWN_INTERMEDIATES",
    candidates := [
      { pmid := 20301322, polarity := .supports, snippet := "CLINICAL CHARACTERISTICS: Smith-Lemli-Opitz syndrome (SLOS) is a congenital multiple-anomaly / cognitive impairment syndrome caused by an abnormality in cholesterol metabolism resulting from deficiency of the enzyme 7-dehydrocholesterol (7-DHC) reductase. It is characterized by prenatal and postnatal growth restriction, microcephaly, moderate-to-severe intellectual disability, and multiple major and minor malformations." }] },
  { id := "dhcr7Deficiency__postnatalGrowthRetardation", agent := s_dhcr7Deficiency, target := .phenotype p_postnatalGrowthRetardation, targetKind := .symptom, linkType := "INDIRECT_UNKNOWN_INTERMEDIATES",
    candidates := [
      { pmid := 20301322, polarity := .supports, snippet := "CLINICAL CHARACTERISTICS: Smith-Lemli-Opitz syndrome (SLOS) is a congenital multiple-anomaly / cognitive impairment syndrome caused by an abnormality in cholesterol metabolism resulting from deficiency of the enzyme 7-dehydrocholesterol (7-DHC) reductase. It is characterized by prenatal and postnatal growth restriction, microcephaly, moderate-to-severe intellectual disability, and multiple major and minor malformations." }] },
  { id := "7DehydrocholesterolAccumulation__7DHCDerivedOxysterolToxicity", agent := s_7DehydrocholesterolAccumulation, target := .amount s_7DHCDerivedOxysterolToxicity, targetKind := .step, linkType := "DIRECT",
    candidates := [
      { pmid := 22182693, polarity := .supports, snippet := "The overall results suggest that 7-DHC oxidative metabolites are critical contributors to altered neural development in SLOS." }] },
  { id := "7DehydrocholesterolAccumulation__oxidativeStressLinkedAutophagy", agent := s_7DehydrocholesterolAccumulation, target := .phenotype s_oxidativeStressLinkedAutophagy, targetKind := .step, linkType := "DIRECT",
    candidates := [
      { pmid := 25405082, polarity := .supports, snippet := "We also show that the LC3B-II concentration in SLOS cells is directly proportional to the cellular concentration of 7DHC, suggesting that the increased autophagy is caused by 7DHC accumulation secondary to defective DHCR7." }] },
  { id := "7DehydrocholesterolAccumulation__serum7Dehydrocholesterol", agent := s_7DehydrocholesterolAccumulation, target := .phenotype o_serum7Dehydrocholesterol, targetKind := .other, linkType := "DIRECT",
    candidates := [
      { pmid := 23059950, polarity := .supports, snippet := "The clinical diagnosis of SLOS is confirmed by demonstrating an abnormally elevated concentration of the cholesterol precursor, 7DHC, in serum or other tissues, or by the presence of two DHCR7 mutations." }] },
  { id := "relativeCholesterolDeficiency__impairedSmoothenedActivation", agent := s_relativeCholesterolDeficiency, target := .process s_impairedSmoothenedActivation, targetKind := .step, linkType := "DIRECT",
    candidates := [
      { pmid := 26685159, polarity := .supports, snippet := "Our results indicate that a deficit in cholesterol, as opposed to an accumulation of 7DHC, impairs SMO activation and its localization to the primary cilium." }] },
  { id := "relativeCholesterolDeficiency__plasmaCholesterol", agent := s_relativeCholesterolDeficiency, target := .amount o_plasmaCholesterol, targetKind := .other, linkType := "DIRECT",
    candidates := [
      { pmid := 7706951, polarity := .supports, snippet := "It is characterized biochemically by low plasma cholesterol and greatly elevated levels of two dehydrocholesterols, one of which is the cholesterol precursor 7-dehydrocholesterol." }] },
  { id := "impairedSmoothenedActivation__congenitalMalformationPattern", agent := s_impairedSmoothenedActivation, target := .phenotype s_congenitalMalformationPattern, targetKind := .step, linkType := "INDIRECT_UNKNOWN_INTERMEDIATES",
    candidates := [
      { pmid := 26685159, polarity := .supports, snippet := "Morphological abnormalities in SLOS resemble those seen in congenital Sonic Hedgehog (SHH)-deficient conditions, leading to the proposal that the pathogenesis of SLOS is mediated by aberrant SHH signalling." },
      { pmid := 26685159, polarity := .supports, snippet := "SHH signalling is transduced through the transmembrane protein Smoothened (SMO), which localizes to the primary cilium of a cell on activation and is both positively and negatively regulated by sterol molecules derived from cholesterol biosynthesis." }] },
  { id := "congenitalMalformationPattern__23ToeSyndactyly", agent := s_congenitalMalformationPattern, target := .phenotype p_23ToeSyndactyly, targetKind := .symptom, linkType := "INDIRECT_UNKNOWN_INTERMEDIATES",
    candidates := [
      { pmid := 23059950, polarity := .supports, snippet := "External malformations include distinctive facial features, cleft palate, postaxial polydactyly, 2-3 syndactyly of the toes, and underdeveloped external genitalia in males, while internal anomalies may affect every organ system." },
      { pmid := 23059950, polarity := .supports, snippet := "The malformations found in SLOS may result from decreased cholesterol, increased 7DHC or a combination of these two factors." }] },
  { id := "congenitalMalformationPattern__cleftPalate", agent := s_congenitalMalformationPattern, target := .phenotype p_cleftPalate, targetKind := .symptom, linkType := "INDIRECT_UNKNOWN_INTERMEDIATES",
    candidates := [
      { pmid := 23059950, polarity := .supports, snippet := "External malformations include distinctive facial features, cleft palate, postaxial polydactyly, 2-3 syndactyly of the toes, and underdeveloped external genitalia in males, while internal anomalies may affect every organ system." },
      { pmid := 23059950, polarity := .supports, snippet := "The malformations found in SLOS may result from decreased cholesterol, increased 7DHC or a combination of these two factors." }] },
  { id := "congenitalMalformationPattern__postaxialPolydactyly", agent := s_congenitalMalformationPattern, target := .phenotype p_postaxialPolydactyly, targetKind := .symptom, linkType := "INDIRECT_UNKNOWN_INTERMEDIATES",
    candidates := [
      { pmid := 23059950, polarity := .supports, snippet := "External malformations include distinctive facial features, cleft palate, postaxial polydactyly, 2-3 syndactyly of the toes, and underdeveloped external genitalia in males, while internal anomalies may affect every organ system." },
      { pmid := 23059950, polarity := .supports, snippet := "The malformations found in SLOS may result from decreased cholesterol, increased 7DHC or a combination of these two factors." }] },
  { id := "congenitalMalformationPattern__underdevelopedExternalGenitaliaInMales", agent := s_congenitalMalformationPattern, target := .phenotype p_underdevelopedExternalGenitaliaInMales, targetKind := .symptom, linkType := "INDIRECT_UNKNOWN_INTERMEDIATES",
    candidates := [
      { pmid := 23059950, polarity := .supports, snippet := "External malformations include distinctive facial features, cleft palate, postaxial polydactyly, 2-3 syndactyly of the toes, and underdeveloped external genitalia in males, while internal anomalies may affect every organ system." },
      { pmid := 23059950, polarity := .supports, snippet := "The malformations found in SLOS may result from decreased cholesterol, increased 7DHC or a combination of these two factors." }] },
  { id := "7DHCDerivedOxysterolToxicity__prematureNeurogenesis", agent := s_7DHCDerivedOxysterolToxicity, target := .phenotype s_prematureNeurogenesis, targetKind := .step, linkType := "DIRECT",
    candidates := [
      { pmid := 22182693, polarity := .supports, snippet := "We also report that neurons are ten fold more susceptible to a 7-DHC-derived oxysterol mixture than glial cells, and that DHCEO accelerates differentiation and arborization of cortical neurons." }] },
  { id := "prematureNeurogenesis__intellectualDisability", agent := s_prematureNeurogenesis, target := .phenotype p_intellectualDisability, targetKind := .symptom, linkType := "INDIRECT_UNKNOWN_INTERMEDIATES",
    candidates := [
      { pmid := 36111785, polarity := .supports, snippet := "These results suggest that GR could be a new therapeutic target against the neurological defects observed in SLOS." },
      { pmid := 23059950, polarity := .supports, snippet := "It is characterized by prenatal and postnatal growth retardation, microcephaly, a variable degree of intellectual disability that encompasses normal intelligence to severe intellectual deficiency, and multiple major and minor malformations." }] },
  { id := "prematureNeurogenesis__microcephaly", agent := s_prematureNeurogenesis, target := .phenotype p_microcephaly, targetKind := .symptom, linkType := "INDIRECT_UNKNOWN_INTERMEDIATES",
    candidates := [
      { pmid := 36111785, polarity := .supports, snippet := "Here, we show that loss of DHCR7 causes accumulation of 7-DHC-derived oxysterol metabolites, premature neurogenesis from murine or human cortical neural precursors, and depletion of the cortical precursor pool, both in vitro and in vivo." },
      { pmid := 23059950, polarity := .supports, snippet := "It is characterized by prenatal and postnatal growth retardation, microcephaly, a variable degree of intellectual disability that encompasses normal intelligence to severe intellectual deficiency, and multiple major and minor malformations." }] }
]

def skeleton : Skeleton where
  disease := ⟨"MONDO:0010035", "Smith-Lemli-Opitz syndrome"⟩
  source := "DisMech Smith-Lemli-Opitz_syndrome.yaml, commit 6785e66"
  steps := steps
  symptoms := [p_intellectualDisability, p_microcephaly, p_prenatalGrowthRestriction, p_postnatalGrowthRetardation, p_23ToeSyndactyly, p_cleftPalate, p_postaxialPolydactyly, p_underdevelopedExternalGenitaliaInMales]
  genes := [g_dhcr7, g_abca1]
  links := links

-- The counts in `data/diseases/skeletons.tsv`, checked against the Lean values.
#guard (skeleton.steps.length, skeleton.stepsWith .term, skeleton.stepsWith .noTerm,
    skeleton.stepsWith .severalTerms, skeleton.stepsWith .undirectedTerm, skeleton.stepsWith .relatedTerm,
    skeleton.sharedIds, skeleton.symptoms.length, skeleton.localSymptoms, skeleton.genes.length) ==
  (8, 3, 0, 4, 1, 0, 0, 8, 0, 2)
#guard (skeleton.links.length, skeleton.linksTo .step, skeleton.linksTo .symptom, skeleton.linksTo .other,
    skeleton.linksTo .unresolved, skeleton.candidates, skeleton.linksWithoutCandidate) ==
  (17, 7, 8, 2, 0, 24, 0)
-- Each step's recorded id is its entity's id.
#guard skeleton.steps.all fun s => s.curie == match s.target with
  | .process e | .phenotype e => e.curie | .activity e _ | .amount e => e.curie
  | .site e => e.curie | .disease e => e.curie

end BioLean.Diseases.SmithLemliOpitzSyndrome
