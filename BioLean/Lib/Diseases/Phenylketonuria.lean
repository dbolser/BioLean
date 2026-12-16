import BioLean.Lib.Diseases.Skeleton

/-! Generated from DisMech `Phenylketonuria.yaml` (commit 6785e66) by
`scripts/diseases/dismech_skeleton.py`. Do not edit by hand. Steps, links and quotes are
DisMech's (Monarch Initiative, https://github.com/monarch-initiative/dismech). The links are
unsigned and carry no belief; the cited papers are candidates, not evidence. -/

set_option maxRecDepth 4096

namespace BioLean.Diseases.Phenylketonuria
open BioLean.Disease

/-! ## Steps -/

def s_biallelicPAHPathogenicVariantBurden : Entity .phenotype := ⟨"BIOLEAN:phenylketonuria.biallelic_pah_pathogenic_variant_burden", "Biallelic PAH Pathogenic Variant Burden"⟩
def s_nearCompletePAHActivityLoss : Entity .phenotype := ⟨"BIOLEAN:phenylketonuria.near_complete_pah_activity_loss", "Near-Complete PAH Activity Loss"⟩
def s_residualPAHActivityAndBH4Responsiveness : Entity .phenotype := ⟨"BIOLEAN:phenylketonuria.residual_pah_activity_and_bh4_responsiveness", "Residual PAH Activity and BH4 Responsiveness"⟩
def s_hepaticPAHEnzymeDeficiency : Entity .phenotype := ⟨"BIOLEAN:phenylketonuria.hepatic_pah_enzyme_deficiency", "Hepatic PAH Enzyme Deficiency"⟩
def s_hyperphenylalaninemia : Entity .phenotype := ⟨"BIOLEAN:phenylketonuria.hyperphenylalaninemia", "Hyperphenylalaninemia"⟩
def s_proteinInsufficiencyDuringDietaryTherapy : Entity .phenotype := ⟨"BIOLEAN:phenylketonuria.protein_insufficiency_during_dietary_therapy", "Protein Insufficiency During Dietary Therapy"⟩
def s_reducedBoneMineralDensityInPKU : Entity .process := ⟨"GO:0030282", "bone mineralization"⟩
def s_maternalHyperphenylalaninemiaTeratogenicity : Entity .phenotype := ⟨"BIOLEAN:phenylketonuria.maternal_hyperphenylalaninemia_teratogenicity", "Maternal Hyperphenylalaninemia Teratogenicity"⟩
def s_relativeTyrosineDeficiency : Entity .phenotype := ⟨"BIOLEAN:phenylketonuria.relative_tyrosine_deficiency", "Relative Tyrosine Deficiency"⟩
def s_competitiveLargeNeutralAminoAcidTransportAtTheBloodBrainBarrier : Entity .phenotype := ⟨"BIOLEAN:phenylketonuria.competitive_large_neutral_amino_acid_transport_at_the_blood_brain_barrier", "Competitive Large Neutral Amino Acid Transport at the Blood-Brain Barrier"⟩
def s_reducedSerotoninBiosynthesis : Entity .process := ⟨"GO:0042427", "serotonin biosynthetic process"⟩
def s_reducedDopamineBiosynthesis : Entity .process := ⟨"GO:0042416", "dopamine biosynthetic process"⟩
def s_brainPhenylalanineToxicity : Entity .phenotype := ⟨"BIOLEAN:phenylketonuria.brain_phenylalanine_toxicity", "Brain Phenylalanine Toxicity"⟩
def s_whiteMatterAndSubcorticalStructuralInjury : Entity .phenotype := ⟨"BIOLEAN:phenylketonuria.white_matter_and_subcortical_structural_injury", "White Matter and Subcortical Structural Injury"⟩
def s_neurocognitiveDysfunction : Entity .phenotype := ⟨"BIOLEAN:phenylketonuria.neurocognitive_dysfunction", "Neurocognitive Dysfunction"⟩
def s_impairedMelaninBiosynthesis : Entity .phenotype := ⟨"BIOLEAN:phenylketonuria.impaired_melanin_biosynthesis", "Impaired Melanin Biosynthesis"⟩
def s_phenylketoneAccumulation : Entity .chemical := ⟨"CHEBI:26008", "phenylpyruvate"⟩

/-! ## Symptoms and other link targets -/

def p_intellectualDisability : Entity .phenotype := ⟨"HP:0001249", "Intellectual disability"⟩
def p_seizures : Entity .phenotype := ⟨"HP:0001250", "Seizure"⟩
def p_microcephaly : Entity .phenotype := ⟨"HP:0000252", "Microcephaly"⟩
def p_hypertonia : Entity .phenotype := ⟨"HP:0001276", "Hypertonia"⟩
def p_hypopigmentation : Entity .phenotype := ⟨"HP:0001010", "Hypopigmentation of the skin"⟩
def p_eczema : Entity .phenotype := ⟨"HP:0000964", "Eczematoid dermatitis"⟩
def p_mustyOdor : Entity .phenotype := ⟨"HP:0410021", "Musty odor"⟩
def p_phenylalaninuria : Entity .phenotype := ⟨"HP:0032351", "Phenylalaninuria"⟩
def p_hyperphenylalaninemia : Entity .phenotype := ⟨"HP:0004923", "Hyperphenylalaninemia"⟩
def p_abnormalCerebralWhiteMatterMorphology : Entity .phenotype := ⟨"HP:0002500", "Abnormal cerebral white matter morphology"⟩
def p_eegAbnormality : Entity .phenotype := ⟨"HP:0002353", "EEG abnormality"⟩
def p_globalDevelopmentalDelay : Entity .phenotype := ⟨"HP:0001263", "Global developmental delay"⟩
def p_atypicalBehavior : Entity .phenotype := ⟨"HP:0000708", "Atypical behavior"⟩
def p_specificLearningDisability : Entity .phenotype := ⟨"HP:0001328", "Specific learning disability"⟩
def p_growthDelay : Entity .phenotype := ⟨"HP:0001510", "Growth delay"⟩
def p_osteopenia : Entity .phenotype := ⟨"HP:0000938", "Osteopenia"⟩
def p_ataxia : Entity .phenotype := ⟨"HP:0001251", "Ataxia"⟩
def p_tremor : Entity .phenotype := ⟨"HP:0001337", "Tremor"⟩
def p_shortAttentionSpan : Entity .phenotype := ⟨"HP:0000736", "Short attention span"⟩
def p_anxiety : Entity .phenotype := ⟨"HP:0000739", "Anxiety"⟩
def p_depression : Entity .phenotype := ⟨"HP:0000716", "Depression"⟩
def p_dementia : Entity .phenotype := ⟨"HP:0000726", "Dementia"⟩
def p_encephalopathy : Entity .phenotype := ⟨"HP:0001298", "Encephalopathy"⟩
def p_lowerLimbSpasticity : Entity .phenotype := ⟨"HP:0002061", "Lower limb spasticity"⟩
def p_cerebralVisualImpairment : Entity .phenotype := ⟨"HP:0100704", "Cerebral visual impairment"⟩
def p_abnormalCardiovascularSystemMorphology : Entity .phenotype := ⟨"HP:0030680", "Abnormal cardiovascular system morphology"⟩
def o_bloodPhenylalanine : Entity .chemical := ⟨"CHEBI:58095", "L-phenylalanine zwitterion"⟩
def o_phenylalanineToTyrosineRatio : Entity .phenotype := ⟨"BIOLEAN:phenylketonuria.biochemical.phenylalanine_to_tyrosine_ratio", "Phenylalanine to Tyrosine Ratio"⟩
def o_plasmaPrealbumin : Entity .phenotype := ⟨"BIOLEAN:phenylketonuria.biochemical.plasma_prealbumin", "Plasma Prealbumin"⟩
def o_boneMineralDensityZScore : Entity .phenotype := ⟨"BIOLEAN:phenylketonuria.biochemical.bone_mineral_density_z_score", "Bone Mineral Density Z-score"⟩
def o_bloodTyrosine : Entity .chemical := ⟨"CHEBI:58315", "L-tyrosine zwitterion"⟩
def o_phenylpyruvicAcid : Entity .phenotype := ⟨"BIOLEAN:phenylketonuria.biochemical.phenylpyruvic_acid", "Phenylpyruvic Acid"⟩

/-! ## Genes -/

def g_pah : Entity .gene := ⟨"HGNC:8582", "PAH"⟩

/-! ## The skeleton -/

def steps : List Step := [
  { name := "Biallelic PAH Pathogenic Variant Burden", target := .phenotype s_biallelicPAHPathogenicVariantBurden, curie := s_biallelicPAHPathogenicVariantBurden.curie,
    grounding := .noTerm, annotations := [{ slot := "genes", curie := "hgnc:8582", label := "PAH", modifier := "DECREASED" }] },
  { name := "Near-Complete PAH Activity Loss", target := .phenotype s_nearCompletePAHActivityLoss, curie := s_nearCompletePAHActivityLoss.curie,
    grounding := .severalTerms, annotations := [{ slot := "genes", curie := "hgnc:8582", label := "PAH", modifier := "DECREASED" }, { slot := "molecular_functions", curie := "GO:0004505", label := "phenylalanine 4-monooxygenase activity", modifier := "DECREASED" }, { slot := "biological_processes", curie := "GO:0006559", label := "L-phenylalanine catabolic process", modifier := "DECREASED" }] },
  { name := "Residual PAH Activity and BH4 Responsiveness", target := .phenotype s_residualPAHActivityAndBH4Responsiveness, curie := s_residualPAHActivityAndBH4Responsiveness.curie,
    grounding := .severalTerms, annotations := [{ slot := "genes", curie := "hgnc:8582", label := "PAH", modifier := "DECREASED" }, { slot := "molecular_functions", curie := "GO:0004505", label := "phenylalanine 4-monooxygenase activity", modifier := "DECREASED" }, { slot := "biological_processes", curie := "GO:0006559", label := "L-phenylalanine catabolic process", modifier := "DECREASED" }] },
  { name := "Hepatic PAH Enzyme Deficiency", target := .phenotype s_hepaticPAHEnzymeDeficiency, curie := s_hepaticPAHEnzymeDeficiency.curie,
    grounding := .severalTerms, annotations := [{ slot := "genes", curie := "hgnc:8582", label := "PAH", modifier := "DECREASED" }, { slot := "molecular_functions", curie := "GO:0004505", label := "phenylalanine 4-monooxygenase activity", modifier := "DECREASED" }, { slot := "cell_types", curie := "CL:0000182", label := "hepatocyte" }, { slot := "locations", curie := "UBERON:0002107", label := "liver" }, { slot := "biological_processes", curie := "GO:0006559", label := "L-phenylalanine catabolic process", modifier := "DECREASED" }] },
  { name := "Hyperphenylalaninemia", target := .phenotype s_hyperphenylalaninemia, curie := s_hyperphenylalaninemia.curie,
    grounding := .severalTerms, annotations := [{ slot := "chemical_entities", curie := "CHEBI:58095", label := "L-phenylalanine zwitterion", modifier := "INCREASED" }, { slot := "biological_processes", curie := "GO:0006558", label := "L-phenylalanine metabolic process", modifier := "DYSREGULATED" }] },
  { name := "Protein Insufficiency During Dietary Therapy", target := .phenotype s_proteinInsufficiencyDuringDietaryTherapy, curie := s_proteinInsufficiencyDuringDietaryTherapy.curie,
    grounding := .relatedTerm, annotations := [{ slot := "biological_processes", curie := "GO:0040015", label := "negative regulation of multicellular organism growth", modifier := "INCREASED" }] },
  { name := "Reduced Bone Mineral Density in PKU", target := .process s_reducedBoneMineralDensityInPKU, curie := s_reducedBoneMineralDensityInPKU.curie,
    grounding := .term, annotations := [{ slot := "biological_processes", curie := "GO:0030282", label := "bone mineralization", modifier := "DECREASED" }] },
  { name := "Maternal Hyperphenylalaninemia Teratogenicity", target := .phenotype s_maternalHyperphenylalaninemiaTeratogenicity, curie := s_maternalHyperphenylalaninemiaTeratogenicity.curie,
    grounding := .severalTerms, annotations := [{ slot := "chemical_entities", curie := "CHEBI:58095", label := "L-phenylalanine zwitterion", modifier := "INCREASED" }, { slot := "biological_processes", curie := "GO:0007507", label := "heart development", modifier := "ABNORMAL" }] },
  { name := "Relative Tyrosine Deficiency", target := .phenotype s_relativeTyrosineDeficiency, curie := s_relativeTyrosineDeficiency.curie,
    grounding := .severalTerms, annotations := [{ slot := "chemical_entities", curie := "CHEBI:58315", label := "L-tyrosine zwitterion", modifier := "DECREASED" }, { slot := "biological_processes", curie := "GO:0006570", label := "tyrosine metabolic process", modifier := "DECREASED" }] },
  { name := "Competitive Large Neutral Amino Acid Transport at the Blood-Brain Barrier", target := .phenotype s_competitiveLargeNeutralAminoAcidTransportAtTheBloodBrainBarrier, curie := s_competitiveLargeNeutralAminoAcidTransportAtTheBloodBrainBarrier.curie,
    grounding := .severalTerms, annotations := [{ slot := "locations", curie := "UBERON:0000120", label := "blood brain barrier" }, { slot := "biological_processes", curie := "GO:0015804", label := "neutral amino acid transport", modifier := "DYSREGULATED" }, { slot := "chemical_entities", curie := "CHEBI:58095", label := "L-phenylalanine zwitterion", modifier := "INCREASED" }, { slot := "chemical_entities", curie := "CHEBI:58315", label := "L-tyrosine zwitterion", modifier := "DECREASED" }, { slot := "chemical_entities", curie := "CHEBI:57912", label := "L-tryptophan zwitterion", modifier := "DECREASED" }] },
  { name := "Reduced Serotonin Biosynthesis", target := .process s_reducedSerotoninBiosynthesis, curie := s_reducedSerotoninBiosynthesis.curie,
    grounding := .term, annotations := [{ slot := "biological_processes", curie := "GO:0042427", label := "serotonin biosynthetic process", modifier := "DECREASED" }] },
  { name := "Reduced Dopamine Biosynthesis", target := .process s_reducedDopamineBiosynthesis, curie := s_reducedDopamineBiosynthesis.curie,
    grounding := .term, annotations := [{ slot := "biological_processes", curie := "GO:0042416", label := "dopamine biosynthetic process", modifier := "DECREASED" }] },
  { name := "Brain Phenylalanine Toxicity", target := .phenotype s_brainPhenylalanineToxicity, curie := s_brainPhenylalanineToxicity.curie,
    grounding := .undirectedTerm, annotations := [{ slot := "locations", curie := "UBERON:0000955", label := "brain" }, { slot := "biological_processes", curie := "GO:0007399", label := "nervous system development", modifier := "ABNORMAL" }] },
  { name := "White Matter and Subcortical Structural Injury", target := .phenotype s_whiteMatterAndSubcorticalStructuralInjury, curie := s_whiteMatterAndSubcorticalStructuralInjury.curie,
    grounding := .undirectedTerm, annotations := [{ slot := "cell_types", curie := "CL:0000128", label := "oligodendrocyte" }, { slot := "locations", curie := "UBERON:0002316", label := "white matter" }, { slot := "biological_processes", curie := "GO:0042552", label := "myelination", modifier := "ABNORMAL" }] },
  { name := "Neurocognitive Dysfunction", target := .phenotype s_neurocognitiveDysfunction, curie := s_neurocognitiveDysfunction.curie,
    grounding := .noTerm, annotations := [{ slot := "cell_types", curie := "CL:0000540", label := "neuron" }] },
  { name := "Impaired Melanin Biosynthesis", target := .phenotype s_impairedMelaninBiosynthesis, curie := s_impairedMelaninBiosynthesis.curie,
    grounding := .severalTerms, annotations := [{ slot := "biological_processes", curie := "GO:0042438", label := "melanin biosynthetic process", modifier := "DECREASED" }, { slot := "chemical_entities", curie := "CHEBI:25179", label := "melanins", modifier := "DECREASED" }] },
  { name := "Phenylketone Accumulation", target := .amount s_phenylketoneAccumulation, curie := s_phenylketoneAccumulation.curie,
    grounding := .term, annotations := [{ slot := "chemical_entities", curie := "CHEBI:26008", label := "phenylpyruvate", modifier := "INCREASED" }] }
]

def links : List UnsignedLink := [
  { id := "biallelicPAHPathogenicVariantBurden__nearCompletePAHActivityLoss", agent := s_biallelicPAHPathogenicVariantBurden, target := .phenotype s_nearCompletePAHActivityLoss, targetKind := .step, linkType := "DIRECT",
    candidates := [
      { pmid := 21555948, polarity := .supports, snippet := "Classic phenylketonuria is caused by a complete or near-complete deficiency of phenylalanine hydroxylase activity" }] },
  { id := "biallelicPAHPathogenicVariantBurden__residualPAHActivityAndBH4Responsiveness", agent := s_biallelicPAHPathogenicVariantBurden, target := .phenotype s_residualPAHActivityAndBH4Responsiveness, targetKind := .step, linkType := "DIRECT",
    candidates := [
      { pmid := 35854334, polarity := .supports, snippet := "The synthetic BH4 analog, sapropterin hydrochloride (i.e., Kuvan®, BioMarin), is another potential treatment that activates residual PAH, thus decreasing Phe concentrations in the blood of PKU patients." }] },
  { id := "nearCompletePAHActivityLoss__hepaticPAHEnzymeDeficiency", agent := s_nearCompletePAHActivityLoss, target := .phenotype s_hepaticPAHEnzymeDeficiency, targetKind := .step, linkType := "DIRECT",
    candidates := [
      { pmid := 21555948, polarity := .supports, snippet := "Classic phenylketonuria is caused by a complete or near-complete deficiency of phenylalanine hydroxylase activity" }] },
  { id := "residualPAHActivityAndBH4Responsiveness__hepaticPAHEnzymeDeficiency", agent := s_residualPAHActivityAndBH4Responsiveness, target := .phenotype s_hepaticPAHEnzymeDeficiency, targetKind := .step, linkType := "DIRECT",
    candidates := [
      { pmid := 35854334, polarity := .supports, snippet := "The synthetic BH4 analog, sapropterin hydrochloride (i.e., Kuvan®, BioMarin), is another potential treatment that activates residual PAH, thus decreasing Phe concentrations in the blood of PKU patients." }] },
  { id := "hepaticPAHEnzymeDeficiency__hyperphenylalaninemia", agent := s_hepaticPAHEnzymeDeficiency, target := .phenotype s_hyperphenylalaninemia, targetKind := .step, linkType := "DIRECT",
    candidates := [
      { pmid := 24385074, polarity := .supports, snippet := "Phenylalanine hydroxylase deficiency, traditionally known as phenylketonuria, results in the accumulation of phenylalanine in the blood of affected individuals and was the first inborn error of metabolism to be identified through population screening." }] },
  { id := "hepaticPAHEnzymeDeficiency__relativeTyrosineDeficiency", agent := s_hepaticPAHEnzymeDeficiency, target := .phenotype s_relativeTyrosineDeficiency, targetKind := .step, linkType := "DIRECT",
    candidates := [
      { pmid := 29025426, polarity := .supports, snippet := "Phenylketonuria (PKU) is an autosomal recessive inborn error of phenylalanine metabolism caused by deficiency in the enzyme phenylalanine hydroxylase that converts phenylalanine into tyrosine." }] },
  { id := "hyperphenylalaninemia__bloodPhenylalanine", agent := s_hyperphenylalaninemia, target := .amount o_bloodPhenylalanine, targetKind := .other, linkType := "DIRECT",
    candidates := [
      { pmid := 24385074, polarity := .supports, snippet := "Phenylalanine hydroxylase deficiency, traditionally known as phenylketonuria, results in the accumulation of phenylalanine in the blood of affected individuals and was the first inborn error of metabolism to be identified through population screening." }] },
  { id := "hyperphenylalaninemia__phenylalanineToTyrosineRatio", agent := s_hyperphenylalaninemia, target := .phenotype o_phenylalanineToTyrosineRatio, targetKind := .other, linkType := "DIRECT",
    candidates := [
      { pmid := 21216643, polarity := .supports, snippet := "Phenylketonuria (PKU) is caused by mutations in the phenylalanine hydroxylase gene (PAH) with consequent elevation of blood phenylalanine (Phe), reduction in tyrosine (Tyr) and elevation of Phe/Tyr ratio (P/T)." }] },
  { id := "hyperphenylalaninemia__competitiveLargeNeutralAminoAcidTransportAtTheBloodBrainBarrier", agent := s_hyperphenylalaninemia, target := .phenotype s_competitiveLargeNeutralAminoAcidTransportAtTheBloodBrainBarrier, targetKind := .step, linkType := "DIRECT",
    candidates := [
      { pmid := 987768, polarity := .supports, snippet := "The LNAA group of amino acids--phenylalanine, tyrosine, tryptophan, leucine, isoleucine, and valine--compete with each other for entry into brain by a common transport mechanism." }] },
  { id := "hyperphenylalaninemia__brainPhenylalanineToxicity", agent := s_hyperphenylalaninemia, target := .phenotype s_brainPhenylalanineToxicity, targetKind := .step, linkType := "DIRECT",
    candidates := [
      { pmid := 34017006, polarity := .supports, snippet := "Phenylketonuria (PKU; also known as phenylalanine hydroxylase (PAH) deficiency) is an autosomal recessive disorder of phenylalanine metabolism, in which especially high phenylalanine concentrations cause brain dysfunction." }] },
  { id := "hyperphenylalaninemia__phenylketoneAccumulation", agent := s_hyperphenylalaninemia, target := .amount s_phenylketoneAccumulation, targetKind := .step, linkType := "DIRECT",
    candidates := [
      { pmid := 21565303, polarity := .supports, snippet := "The urinary metabolic marker compounds, namely phenylpyruvic acid (PPA), 2-hydroxyphenylacetic acid (oOPAA), 4-hydroxyphenylacetic acid (pOPAA), phenyllactic acid (PLA) and phenylacetic acid (PAA) of phenylketonuric individuals were detected" }] },
  { id := "hyperphenylalaninemia__proteinInsufficiencyDuringDietaryTherapy", agent := s_hyperphenylalaninemia, target := .phenotype s_proteinInsufficiencyDuringDietaryTherapy, targetKind := .step, linkType := "INDIRECT_KNOWN_INTERMEDIATES",
    candidates := [
      { pmid := 35854334, polarity := .supports, snippet := "Dietary treatment, including natural protein restriction and Phe-free supplements, must be used to maintain blood Phe concentrations of 120-360 μmol/L throughout the life span." },
      { pmid := 12183721, polarity := .supports, snippet := "There is a strong relation between protein insufficiency, as determined by plasma prealbumin levels, and linear growth impairment." }] },
  { id := "hyperphenylalaninemia__reducedBoneMineralDensityInPKU", agent := s_hyperphenylalaninemia, target := .process s_reducedBoneMineralDensityInPKU, targetKind := .step, linkType := "INDIRECT_UNKNOWN_INTERMEDIATES",
    candidates := [
      { pmid := 39267130, polarity := .supports, snippet := "Studies have reported low bone mineral density (BMD) in mixed-age PKU populations, possibly related to long-term Phe restriction." }] },
  { id := "hyperphenylalaninemia__maternalHyperphenylalaninemiaTeratogenicity", agent := s_hyperphenylalaninemia, target := .phenotype s_maternalHyperphenylalaninemiaTeratogenicity, targetKind := .step, linkType := "DIRECT",
    candidates := [
      { pmid := 10636975, polarity := .supports, snippet := "Mean Phe levels at 4 to 8 weeks' gestation predicted CHDs (P <.0001)." }] },
  { id := "proteinInsufficiencyDuringDietaryTherapy__growthDelay", agent := s_proteinInsufficiencyDuringDietaryTherapy, target := .phenotype p_growthDelay, targetKind := .symptom, linkType := "DIRECT",
    candidates := [
      { pmid := 12183721, polarity := .supports, snippet := "There is a strong relation between protein insufficiency, as determined by plasma prealbumin levels, and linear growth impairment." }] },
  { id := "proteinInsufficiencyDuringDietaryTherapy__plasmaPrealbumin", agent := s_proteinInsufficiencyDuringDietaryTherapy, target := .phenotype o_plasmaPrealbumin, targetKind := .other, linkType := "DIRECT",
    candidates := [
      { pmid := 12183721, polarity := .supports, snippet := "We suggest that a plasma prealbumin level of at least 20 mg/dL is necessary for optimal growth in children with PKU." }] },
  { id := "reducedBoneMineralDensityInPKU__osteopenia", agent := s_reducedBoneMineralDensityInPKU, target := .phenotype p_osteopenia, targetKind := .symptom, linkType := "DIRECT",
    candidates := [
      { pmid := 25758373, polarity := .supports, snippet := "Ten out of 11 articles found BMD was significantly lower in patients with PKU." }],
    otherRefs := ["ORPHA:716"] },
  { id := "reducedBoneMineralDensityInPKU__boneMineralDensityZScore", agent := s_reducedBoneMineralDensityInPKU, target := .phenotype o_boneMineralDensityZScore, targetKind := .other, linkType := "DIRECT",
    candidates := [
      { pmid := 39267130, polarity := .supports, snippet := "Adults with PKU had lower BMD Z-scores than the reference (non-PKU) population but < 1 in 10 were below the expected range for age." }] },
  { id := "maternalHyperphenylalaninemiaTeratogenicity__abnormalCardiovascularSystemMorphology", agent := s_maternalHyperphenylalaninemiaTeratogenicity, target := .phenotype p_abnormalCardiovascularSystemMorphology, targetKind := .symptom, linkType := "DIRECT",
    candidates := [
      { pmid := 10636975, polarity := .supports, snippet := "Thirty-one offspring had CHDs; of these, 17 also had microcephaly." },
      { pmid := 12193940, polarity := .supports, snippet := "An inadequate intake of protein during pregnancy in conjunction with elevated blood phenylalanine levels appear to have an additive effect in the incidence of congenital heart defects in the offspring of women with hyperphenylalaninemia." }] },
  { id := "relativeTyrosineDeficiency__bloodTyrosine", agent := s_relativeTyrosineDeficiency, target := .amount o_bloodTyrosine, targetKind := .other, linkType := "DIRECT",
    candidates := [
      { pmid := 30570999, polarity := .supports, snippet := "Elevated blood Phe levels and decreased Tyr levels characterize PKU." }] },
  { id := "relativeTyrosineDeficiency__phenylalanineToTyrosineRatio", agent := s_relativeTyrosineDeficiency, target := .phenotype o_phenylalanineToTyrosineRatio, targetKind := .other, linkType := "DIRECT",
    candidates := [
      { pmid := 21216643, polarity := .supports, snippet := "Phenylketonuria (PKU) is caused by mutations in the phenylalanine hydroxylase gene (PAH) with consequent elevation of blood phenylalanine (Phe), reduction in tyrosine (Tyr) and elevation of Phe/Tyr ratio (P/T)." }] },
  { id := "relativeTyrosineDeficiency__impairedMelaninBiosynthesis", agent := s_relativeTyrosineDeficiency, target := .phenotype s_impairedMelaninBiosynthesis, targetKind := .step, linkType := "INDIRECT_KNOWN_INTERMEDIATES",
    candidates := [
      { pmid := 35854334, polarity := .supports, snippet := "Untreated PKU, also known as PAH deficiency, results in severe and irreversible intellectual disability, epilepsy, behavioral disorders, and clinical features such as acquired microcephaly, seizures, psychological signs, and generalized hypopigmentation of skin (including hair and eyes)." }] },
  { id := "relativeTyrosineDeficiency__reducedDopamineBiosynthesis", agent := s_relativeTyrosineDeficiency, target := .process s_reducedDopamineBiosynthesis, targetKind := .step, linkType := "INDIRECT_KNOWN_INTERMEDIATES",
    candidates := [
      { pmid := 6119011, polarity := .supports, snippet := "In classical PKU, the serotonin and dopamine biosynthesis is inhibited by high L-phenylalanine in blood and tissues." }] },
  { id := "competitiveLargeNeutralAminoAcidTransportAtTheBloodBrainBarrier__reducedSerotoninBiosynthesis", agent := s_competitiveLargeNeutralAminoAcidTransportAtTheBloodBrainBarrier, target := .process s_reducedSerotoninBiosynthesis, targetKind := .step, linkType := "INDIRECT_KNOWN_INTERMEDIATES",
    candidates := [
      { pmid := 6119011, polarity := .supports, snippet := "In classical PKU, the serotonin and dopamine biosynthesis is inhibited by high L-phenylalanine in blood and tissues." }] },
  { id := "competitiveLargeNeutralAminoAcidTransportAtTheBloodBrainBarrier__reducedDopamineBiosynthesis", agent := s_competitiveLargeNeutralAminoAcidTransportAtTheBloodBrainBarrier, target := .process s_reducedDopamineBiosynthesis, targetKind := .step, linkType := "INDIRECT_KNOWN_INTERMEDIATES",
    candidates := [
      { pmid := 6119011, polarity := .supports, snippet := "In classical PKU, the serotonin and dopamine biosynthesis is inhibited by high L-phenylalanine in blood and tissues." }] },
  { id := "reducedSerotoninBiosynthesis__neurocognitiveDysfunction", agent := s_reducedSerotoninBiosynthesis, target := .phenotype s_neurocognitiveDysfunction, targetKind := .step, linkType := "INDIRECT_UNKNOWN_INTERMEDIATES",
    candidates := [
      { pmid := 34017006, polarity := .supports, snippet := "Phenylketonuria (PKU; also known as phenylalanine hydroxylase (PAH) deficiency) is an autosomal recessive disorder of phenylalanine metabolism, in which especially high phenylalanine concentrations cause brain dysfunction." }] },
  { id := "reducedDopamineBiosynthesis__neurocognitiveDysfunction", agent := s_reducedDopamineBiosynthesis, target := .phenotype s_neurocognitiveDysfunction, targetKind := .step, linkType := "INDIRECT_UNKNOWN_INTERMEDIATES",
    candidates := [
      { pmid := 34017006, polarity := .supports, snippet := "Phenylketonuria (PKU; also known as phenylalanine hydroxylase (PAH) deficiency) is an autosomal recessive disorder of phenylalanine metabolism, in which especially high phenylalanine concentrations cause brain dysfunction." }] },
  { id := "reducedDopamineBiosynthesis__hypertonia", agent := s_reducedDopamineBiosynthesis, target := .phenotype p_hypertonia, targetKind := .symptom, linkType := "INDIRECT_KNOWN_INTERMEDIATES",
    candidates := [
      { pmid := 2516176, polarity := .supports, snippet := "Dietary therapy reduced serum phenylalanine levels, improved symptoms of hypertonicity, and cerebrospinal fluid neurotransmitter metabolites became normal." }] },
  { id := "brainPhenylalanineToxicity__whiteMatterAndSubcorticalStructuralInjury", agent := s_brainPhenylalanineToxicity, target := .phenotype s_whiteMatterAndSubcorticalStructuralInjury, targetKind := .step, linkType := "INDIRECT_KNOWN_INTERMEDIATES",
    candidates := [
      { pmid := 37265600, polarity := .supports, snippet := "In conclusion, our findings demonstrate that white matter alterations in early-treated phenylketonuria persist into adulthood, are most prominent in the posterior white matter and are likely to be driven by axonal damage." }] },
  { id := "brainPhenylalanineToxicity__microcephaly", agent := s_brainPhenylalanineToxicity, target := .phenotype p_microcephaly, targetKind := .symptom, linkType := "INDIRECT_KNOWN_INTERMEDIATES",
    candidates := [
      { pmid := 35854334, polarity := .supports, snippet := "Untreated PKU, also known as PAH deficiency, results in severe and irreversible intellectual disability, epilepsy, behavioral disorders, and clinical features such as acquired microcephaly, seizures, psychological signs, and generalized hypopigmentation of skin (including hair and eyes)." }] },
  { id := "brainPhenylalanineToxicity__neurocognitiveDysfunction", agent := s_brainPhenylalanineToxicity, target := .phenotype s_neurocognitiveDysfunction, targetKind := .step, linkType := "DIRECT",
    candidates := [
      { pmid := 34017006, polarity := .supports, snippet := "If untreated, this brain dysfunction results in severe intellectual disability, epilepsy and behavioural problems." }] },
  { id := "brainPhenylalanineToxicity__encephalopathy", agent := s_brainPhenylalanineToxicity, target := .phenotype p_encephalopathy, targetKind := .symptom, linkType := "DIRECT",
    otherRefs := ["ORPHA:716"] },
  { id := "brainPhenylalanineToxicity__eegAbnormality", agent := s_brainPhenylalanineToxicity, target := .phenotype p_eegAbnormality, targetKind := .symptom, linkType := "INDIRECT_UNKNOWN_INTERMEDIATES",
    otherRefs := ["ORPHA:716"] },
  { id := "brainPhenylalanineToxicity__tremor", agent := s_brainPhenylalanineToxicity, target := .phenotype p_tremor, targetKind := .symptom, linkType := "INDIRECT_UNKNOWN_INTERMEDIATES",
    candidates := [
      { pmid := 30570999, polarity := .supports, snippet := "These signs can include musty odor from skin and urine, fair skin, eczema, seizures, tremors, and hyperactivity." }] },
  { id := "brainPhenylalanineToxicity__ataxia", agent := s_brainPhenylalanineToxicity, target := .phenotype p_ataxia, targetKind := .symptom, linkType := "INDIRECT_UNKNOWN_INTERMEDIATES",
    otherRefs := ["ORPHA:716"] },
  { id := "whiteMatterAndSubcorticalStructuralInjury__neurocognitiveDysfunction", agent := s_whiteMatterAndSubcorticalStructuralInjury, target := .phenotype s_neurocognitiveDysfunction, targetKind := .step, linkType := "DIRECT",
    candidates := [
      { pmid := 37265600, polarity := .supports, snippet := "Furthermore, diffusion tensor imaging metrics in adults with phenylketonuria were related to performance in attention and executive functions." }] },
  { id := "whiteMatterAndSubcorticalStructuralInjury__abnormalCerebralWhiteMatterMorphology", agent := s_whiteMatterAndSubcorticalStructuralInjury, target := .phenotype p_abnormalCerebralWhiteMatterMorphology, targetKind := .symptom, linkType := "DIRECT",
    candidates := [
      { pmid := 37265600, polarity := .supports, snippet := "In conclusion, our findings demonstrate that white matter alterations in early-treated phenylketonuria persist into adulthood, are most prominent in the posterior white matter and are likely to be driven by axonal damage." }] },
  { id := "whiteMatterAndSubcorticalStructuralInjury__lowerLimbSpasticity", agent := s_whiteMatterAndSubcorticalStructuralInjury, target := .phenotype p_lowerLimbSpasticity, targetKind := .symptom, linkType := "INDIRECT_UNKNOWN_INTERMEDIATES",
    otherRefs := ["ORPHA:716"] },
  { id := "whiteMatterAndSubcorticalStructuralInjury__cerebralVisualImpairment", agent := s_whiteMatterAndSubcorticalStructuralInjury, target := .phenotype p_cerebralVisualImpairment, targetKind := .symptom, linkType := "INDIRECT_UNKNOWN_INTERMEDIATES",
    otherRefs := ["ORPHA:716"] },
  { id := "neurocognitiveDysfunction__intellectualDisability", agent := s_neurocognitiveDysfunction, target := .phenotype p_intellectualDisability, targetKind := .symptom, linkType := "DIRECT",
    candidates := [
      { pmid := 34017006, polarity := .supports, snippet := "If untreated, this brain dysfunction results in severe intellectual disability, epilepsy and behavioural problems." }] },
  { id := "neurocognitiveDysfunction__seizures", agent := s_neurocognitiveDysfunction, target := .phenotype p_seizures, targetKind := .symptom, linkType := "INDIRECT_UNKNOWN_INTERMEDIATES",
    candidates := [
      { pmid := 34017006, polarity := .supports, snippet := "If untreated, this brain dysfunction results in severe intellectual disability, epilepsy and behavioural problems." }] },
  { id := "neurocognitiveDysfunction__globalDevelopmentalDelay", agent := s_neurocognitiveDysfunction, target := .phenotype p_globalDevelopmentalDelay, targetKind := .symptom, linkType := "DIRECT",
    otherRefs := ["ORPHA:716"] },
  { id := "neurocognitiveDysfunction__specificLearningDisability", agent := s_neurocognitiveDysfunction, target := .phenotype p_specificLearningDisability, targetKind := .symptom, linkType := "INDIRECT_KNOWN_INTERMEDIATES",
    otherRefs := ["ORPHA:716"] },
  { id := "neurocognitiveDysfunction__shortAttentionSpan", agent := s_neurocognitiveDysfunction, target := .phenotype p_shortAttentionSpan, targetKind := .symptom, linkType := "DIRECT",
    candidates := [
      { pmid := 37265600, polarity := .supports, snippet := "Furthermore, diffusion tensor imaging metrics in adults with phenylketonuria were related to performance in attention and executive functions." }] },
  { id := "neurocognitiveDysfunction__atypicalBehavior", agent := s_neurocognitiveDysfunction, target := .phenotype p_atypicalBehavior, targetKind := .symptom, linkType := "DIRECT",
    candidates := [
      { pmid := 34017006, polarity := .supports, snippet := "If untreated, this brain dysfunction results in severe intellectual disability, epilepsy and behavioural problems." }] },
  { id := "neurocognitiveDysfunction__anxiety", agent := s_neurocognitiveDysfunction, target := .phenotype p_anxiety, targetKind := .symptom, linkType := "INDIRECT_UNKNOWN_INTERMEDIATES",
    otherRefs := ["ORPHA:716"] },
  { id := "neurocognitiveDysfunction__depression", agent := s_neurocognitiveDysfunction, target := .phenotype p_depression, targetKind := .symptom, linkType := "INDIRECT_UNKNOWN_INTERMEDIATES",
    otherRefs := ["ORPHA:716"] },
  { id := "neurocognitiveDysfunction__dementia", agent := s_neurocognitiveDysfunction, target := .phenotype p_dementia, targetKind := .symptom, linkType := "INDIRECT_UNKNOWN_INTERMEDIATES",
    otherRefs := ["ORPHA:716"] },
  { id := "impairedMelaninBiosynthesis__hypopigmentation", agent := s_impairedMelaninBiosynthesis, target := .phenotype p_hypopigmentation, targetKind := .symptom, linkType := "DIRECT",
    candidates := [
      { pmid := 35854334, polarity := .supports, snippet := "Untreated PKU, also known as PAH deficiency, results in severe and irreversible intellectual disability, epilepsy, behavioral disorders, and clinical features such as acquired microcephaly, seizures, psychological signs, and generalized hypopigmentation of skin (including hair and eyes)." }] },
  { id := "phenylketoneAccumulation__mustyOdor", agent := s_phenylketoneAccumulation, target := .phenotype p_mustyOdor, targetKind := .symptom, linkType := "DIRECT",
    candidates := [
      { pmid := 30570999, polarity := .supports, snippet := "These signs can include musty odor from skin and urine, fair skin, eczema, seizures, tremors, and hyperactivity." }] },
  { id := "phenylketoneAccumulation__eczema", agent := s_phenylketoneAccumulation, target := .phenotype p_eczema, targetKind := .symptom, linkType := "INDIRECT_UNKNOWN_INTERMEDIATES",
    candidates := [
      { pmid := 30570999, polarity := .supports, snippet := "These signs can include musty odor from skin and urine, fair skin, eczema, seizures, tremors, and hyperactivity." }] },
  { id := "phenylketoneAccumulation__phenylalaninuria", agent := s_phenylketoneAccumulation, target := .phenotype p_phenylalaninuria, targetKind := .symptom, linkType := "DIRECT",
    otherRefs := ["ORPHA:716"] },
  { id := "phenylketoneAccumulation__phenylpyruvicAcid", agent := s_phenylketoneAccumulation, target := .phenotype o_phenylpyruvicAcid, targetKind := .other, linkType := "DIRECT",
    candidates := [
      { pmid := 21565303, polarity := .supports, snippet := "The urinary metabolic marker compounds, namely phenylpyruvic acid (PPA), 2-hydroxyphenylacetic acid (oOPAA), 4-hydroxyphenylacetic acid (pOPAA), phenyllactic acid (PLA) and phenylacetic acid (PAA) of phenylketonuric individuals were detected" }] }
]

def skeleton : Skeleton where
  disease := ⟨"MONDO:0009861", "phenylketonuria"⟩
  source := "DisMech Phenylketonuria.yaml, commit 6785e66"
  steps := steps
  symptoms := [p_intellectualDisability, p_seizures, p_microcephaly, p_hypertonia, p_hypopigmentation, p_eczema, p_mustyOdor, p_phenylalaninuria, p_hyperphenylalaninemia, p_abnormalCerebralWhiteMatterMorphology, p_eegAbnormality, p_globalDevelopmentalDelay, p_atypicalBehavior, p_specificLearningDisability, p_growthDelay, p_osteopenia, p_ataxia, p_tremor, p_shortAttentionSpan, p_anxiety, p_depression, p_dementia, p_encephalopathy, p_lowerLimbSpasticity, p_cerebralVisualImpairment, p_abnormalCardiovascularSystemMorphology]
  genes := [g_pah]
  links := links

-- The counts in `data/diseases/skeletons.tsv`, checked against the Lean values.
#guard (skeleton.steps.length, skeleton.stepsWith .term, skeleton.stepsWith .noTerm,
    skeleton.stepsWith .severalTerms, skeleton.stepsWith .undirectedTerm, skeleton.stepsWith .relatedTerm,
    skeleton.sharedIds, skeleton.symptoms.length, skeleton.localSymptoms, skeleton.genes.length) ==
  (17, 4, 2, 8, 2, 1, 0, 26, 0, 1)
#guard (skeleton.links.length, skeleton.linksTo .step, skeleton.linksTo .symptom, skeleton.linksTo .other,
    skeleton.linksTo .unresolved, skeleton.candidates, skeleton.linksWithoutCandidate) ==
  (53, 21, 25, 7, 0, 44, 11)
-- Each step's recorded id is its entity's id.
#guard skeleton.steps.all fun s => s.curie == match s.target with
  | .process e | .phenotype e => e.curie | .activity e _ | .amount e => e.curie
  | .site e => e.curie | .disease e => e.curie

end BioLean.Diseases.Phenylketonuria
