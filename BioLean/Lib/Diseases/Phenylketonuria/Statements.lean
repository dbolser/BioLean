import BioLean
import BioLean.Lib.Diseases.Phenylketonuria

/-! Rendered by `scripts/evidence/link_evidence.py` from `data/evidence/phenylketonuria/links/marks.tsv`. Do not edit by hand.
Only quotes the checker marked sound are used; each note is the quote, found word for word in
the cited paper. No person has checked these marks. -/

namespace BioLean.Diseases.Phenylketonuria

def st_biallelicPAHPathogenicVariantBurden_nearCompletePAHActivityLoss : Statement where
  id := "st_biallelicPAHPathogenicVariantBurden_nearCompletePAHActivityLoss"
  text := "biallelic pah pathogenic variant burden raises near-complete pah activity loss"
  claim := .effect s_biallelicPAHPathogenicVariantBurden .pos (.phenotype s_nearCompletePAHActivityLoss)
  evidence := [
    { pmid := 42324212, year := 2026, kind := .review, polarity := .supports, note := "The most severe form of PAH deficiency is caused by biallelic null‐variants that completely abolish protein function, whereas attenuated forms are due to hypomorphic variants [5] (i.e., variants causing partial loss of function) resulting in residual enzyme activity on at least one of the two copies of the PAH gene [6]." }
  ]

def st_biallelicPAHPathogenicVariantBurden_residualPAHActivityAndBH4Responsiveness : Statement where
  id := "st_biallelicPAHPathogenicVariantBurden_residualPAHActivityAndBH4Responsiveness"
  text := "biallelic pah pathogenic variant burden raises residual pah activity and bh4 responsiveness"
  claim := .effect s_biallelicPAHPathogenicVariantBurden .pos (.phenotype s_residualPAHActivityAndBH4Responsiveness)
  evidence := [
    { pmid := 29025426, year := 2017, kind := .review, polarity := .supports, note := "Patient genotyping is not essential for the diagnosis of PKU but the genotype can determine the degree of protein dysfunction, residual PAH activity and consequently the metabolic phenotype." },
    { pmid := 42324069, year := 2026, kind := .observational, polarity := .supports, note := "Tetrahydrobiopterin (BH4; sapropterin) responsiveness in phenylalanine hydroxylase (PAH) deficiency is genotype dependent, yet many patients remain untested." },
    { pmid := 42324212, year := 2026, kind := .review, polarity := .supports, note := "The most severe form of PAH deficiency is caused by biallelic null‐variants that completely abolish protein function, whereas attenuated forms are due to hypomorphic variants [5] (i.e., variants causing partial loss of function) resulting in residual enzyme activity on at least one of the two copies of the PAH gene [6]." }
  ]

-- st_nearCompletePAHActivityLoss_hepaticPAHEnzymeDeficiency: no sound quote, no statement.

-- st_residualPAHActivityAndBH4Responsiveness_hepaticPAHEnzymeDeficiency: no sound quote, no statement.

def st_nearCompletePAHActivityLoss_hyperphenylalaninemia : Statement where
  id := "st_nearCompletePAHActivityLoss_hyperphenylalaninemia"
  text := "near-complete pah activity loss raises hyperphenylalaninemia"
  claim := .effect s_nearCompletePAHActivityLoss .pos (.phenotype s_hyperphenylalaninemia)
  evidence := [
    { pmid := 36768810, year := 2023, kind := .observational, polarity := .supports, note := "Loss of PAH activity results in a rise in Phe concentration in the body and toxic levels in the brain." },
    { pmid := 40394220, year := 2025, kind := .mechanistic, polarity := .supports, note := "Using the Pahenu2 mouse model for human PKU, which contains a point mutation (c.835T>C; p.F263S) that abolishes PAH function and results in an increase of Phe levels from 60 µmol l−1 to 1,500 µmol l−1 (ref. 7,8), Richards et al.9 explored the feasibility of correcting this metabolic liver disease using clustered regularly interspaced short palindromic repeats and CRISPR–Cas9 nucleases." },
    { pmid := 42510670, year := 2026, kind := .review, polarity := .supports, note := "Loss of PAH activity leads to phenylalanine accumulation in blood and tissues, which has particularly severe consequences for a developing brain." },
    { pmid := 43099690, year := 2026, kind := .review, polarity := .supports, note := "Classic PKU: the most severe form, with significantly reduced or absent PAH enzyme activity, causing very high Phe levels (above 1200 µmol/L)." },
    { pmid := 43188315, year := 2026, kind := .observational, polarity := .supports, note := "The molecular basis lies in the fact that the PAH enzyme functions in a tetrameric form.Severe variants (e.g., nonsense mutations) can lead to a complete loss of enzyme activity, resulting in significantly elevated Phe and the cPKU phenotype." }
  ]

def st_residualPAHActivityAndBH4Responsiveness_hyperphenylalaninemia : Statement where
  id := "st_residualPAHActivityAndBH4Responsiveness_hyperphenylalaninemia"
  text := "residual pah activity and bh4 responsiveness raises hyperphenylalaninemia"
  claim := .effect s_residualPAHActivityAndBH4Responsiveness .pos (.phenotype s_hyperphenylalaninemia)
  evidence := [
    { pmid := 42353313, year := 2026, kind := .observational, polarity := .supports, note := "In cases where a patient carries two mild PAH variants, residual enzyme activity may reach 25–75% of normal, which explains moderately elevated phenylalanine levels during the neonatal period [14]." },
    { pmid := 42650054, year := 2026, kind := .observational, polarity := .supports, note := "Conversely, when these null alleles are paired with highly prevalent mild missense variants, such as the indigenous c.1208C>T (p.Ala403Val), their severe biochemical impact is masked, resulting in milder hyperphenylalaninemia or mild PKU phenotypes [30]." },
    { pmid := 43009993, year := 2026, kind := .observational, polarity := .supports, note := "MHP-related variants often result in elevated residual enzyme activity, manifesting as mild or transient hyperphenylalaninemia, which may return to normal Phe levels on rescreening." }
  ]

def st_hepaticPAHEnzymeDeficiency_hyperphenylalaninemia : Statement where
  id := "st_hepaticPAHEnzymeDeficiency_hyperphenylalaninemia"
  text := "hepatic pah enzyme deficiency raises hyperphenylalaninemia"
  claim := .effect s_hepaticPAHEnzymeDeficiency .pos (.phenotype s_hyperphenylalaninemia)
  evidence := [
    { pmid := 24385074, year := 2014, kind := .review, polarity := .supports, note := "Phenylalanine hydroxylase deficiency, traditionally known as phenylketonuria, results in the accumulation of phenylalanine in the blood of affected individuals and was the first inborn error of metabolism to be identified through population screening." }
  ]

def st_hepaticPAHEnzymeDeficiency_relativeTyrosineDeficiency : Statement where
  id := "st_hepaticPAHEnzymeDeficiency_relativeTyrosineDeficiency"
  text := "hepatic pah enzyme deficiency raises relative tyrosine deficiency"
  claim := .effect s_hepaticPAHEnzymeDeficiency .pos (.phenotype s_relativeTyrosineDeficiency)
  evidence := [
    { pmid := 34017006, year := 2021, kind := .review, polarity := .supports, note := "Inherited or functional deficiency of PAH activity leads to HPA, mild Tyr deficiency and, when severe, urinary excretion of phenylpyruvate (the product of spontaneous Phe deamination) and other phenylketone bodies." },
    { pmid := 42222674, year := 2026, kind := .review, polarity := .supports, note := "PAH deficiency results in phenylketonuria (PKU), characterized by reduced conversion of phenylalanine to tyrosine and consequent decreased tyrosine availability." },
    { pmid := 42324212, year := 2026, kind := .review, polarity := .supports, note := "Impaired PAH function causes elvation of blood Phe concentrations (hyperphenylalaninaemia, HPA) and reduced production of Tyr." }
  ]

-- st_hyperphenylalaninemia_bloodPhenylalanine: no sound quote, no statement.

def st_hyperphenylalaninemia_phenylalanineToTyrosineRatio : Statement where
  id := "st_hyperphenylalaninemia_phenylalanineToTyrosineRatio"
  text := "hyperphenylalaninemia raises phenylalanine to tyrosine ratio"
  claim := .effect s_hyperphenylalaninemia .pos (.phenotype o_phenylalanineToTyrosineRatio)
  evidence := [
    { pmid := 32456656, year := 2020, kind := .review, polarity := .supports, note := "The pattern of increased Phe concentrations with reduced Tyr concentrations resulting in elevated phenylalanine/tyrosine ratio detects all forms of HPA in national newborn screening (NBS) programs [38]." }
  ]

def st_hyperphenylalaninemia_competitiveLargeNeutralAminoAcidTransportAtTheBloodBrainBarrier : Statement where
  id := "st_hyperphenylalaninemia_competitiveLargeNeutralAminoAcidTransportAtTheBloodBrainBarrier"
  text := "hyperphenylalaninemia raises competitive large neutral amino acid transport at the blood-brain barrier"
  claim := .effect s_hyperphenylalaninemia .pos (.phenotype s_competitiveLargeNeutralAminoAcidTransportAtTheBloodBrainBarrier)
  evidence := [
    { pmid := 10207169, year := 1999, kind := .observational, polarity := .supports, note := "Large neutral amino acids (LNAAs), including phenylalanine (Phe), compete for transport across the blood-brain barrier (BBB) via the L-type amino acid carrier. Accordingly, elevated plasma Phe impairs brain uptake of other LNAAs in patients with phenylketonuria (PKU)." },
    { pmid := 31551819, year := 2019, kind := .review, polarity := .supports, note := "Not only is the biosynthesis of tyrosine reduced due to PAH deficiency, but also in a state of hyperphenylalaninemia, there is competitive binding at LAT1 carrier, resulting in Phe preferentially crossing the blood–brain barrier and a relative lack of other LNAAs including tryptophan and tyrosine, the building blocks of serotonin and dopamine (21)." },
    { pmid := 34017006, year := 2021, kind := .review, polarity := .supports, note := "Therefore, in the hyperphenylalaninaemic state, Phe-mediated competition for binding to LAT1 has been suggested to impair the flux of the other LNAAs into the brain, leading to their deficiency in the brain81." },
    { pmid := 40508072, year := 2025, kind := .review, polarity := .supports, note := "Elevated Phe levels have been shown to competitively inhibit the transport of large neutral amino acids, such as tyrosine and tryptophan, into the brain." },
    { pmid := 41853686, year := 2026, kind := .observational, polarity := .supports, note := "The major theories of neuropathology in PKU are direct toxicity of brain Phe on elements in the developing central nervous system, deficiency of large neutral amino acids (LNAA) in the brain due to competitive inhibition by excess Phe for binding to the LAT1 LNAA blood-brain barrier (BBB) transporter and brain monoamine neurotransmitter deficiencies resulting either from the tyrosine and tryptophan reduction or competitive inhibition of the respective hydroxylases by increased brain Phe or both." },
    { pmid := 41970989, year := 2026, kind := .review, polarity := .supports, note := "Studies have shown that achieving and maintaining this target can reverse the competitive inhibition of LNAA transporters at the BBB caused by hyperphenylalaninemia." },
    { pmid := 42510670, year := 2026, kind := .review, polarity := .supports, note := "Because LAT1 operates under competitive substrate saturation, elevated plasma Phe suppresses brain uptake of these amino acids and leads to a global deficiency of neurotransmitter precursors in the central nervous system, most critically serotonin (from tryptophan) and dopamine (from tyrosine) [17]." }
  ]

def st_hyperphenylalaninemia_brainPhenylalanineToxicity : Statement where
  id := "st_hyperphenylalaninemia_brainPhenylalanineToxicity"
  text := "hyperphenylalaninemia raises brain phenylalanine toxicity"
  claim := .effect s_hyperphenylalaninemia .pos (.phenotype s_brainPhenylalanineToxicity)
  evidence := [
    { pmid := 19142764, year := 2009, kind := .review, polarity := .supports, note := "Thus, phenylalanine accumulates and damages the developing brain." },
    { pmid := 19191004, year := 2009, kind := .review, polarity := .supports, note := "The high plasma phenylalanine concentrations increase phenylalanine entry into brain and restrict the entry of other large neutral amino acids. In the literature, emphasis has been on high brain phenylalanine as the pathological substrate that causes mental retardation." },
    { pmid := 22025850, year := 2011, kind := .review, polarity := .supports, note := "Phenylalanine is an essential amino acid which must be included in the diet for normal growth and maintenance, but sustained high blood levels can lead to brain damage." },
    { pmid := 31551819, year := 2019, kind := .review, polarity := .supports, note := "Reduced PAH activity results in significant hyperphenylalaninemia, which leads to alterations in cerebral myelin and protein synthesis, as well as reduced levels of serotonin, dopamine, and noradrenaline in the brain." },
    { pmid := 34017006, year := 2021, kind := .review, polarity := .supports, note := "Phenylketonuria (PKU; also known as phenylalanine hydroxylase (PAH) deficiency) is an autosomal recessive disorder of phenylalanine metabolism, in which especially high phenylalanine concentrations cause brain dysfunction." },
    { pmid := 42690937, year := 2026, kind := .review, polarity := .supports, note := "Elevated phenylalanine concentrations exhibit neurotoxic effects that severely impair brain development and function." },
    { pmid := 43150312, year := 2026, kind := .other, polarity := .supports, note := "Phenylketonuria (PKU) is an inherited metabolic disorder characterized by impaired conversion of phenylalanine (Phe) to tyrosine, resulting in the accumulation of Phe and subsequent neurotoxicity." }
  ]

def st_hyperphenylalaninemia_phenylketoneAccumulation : Statement where
  id := "st_hyperphenylalaninemia_phenylketoneAccumulation"
  text := "hyperphenylalaninemia raises phenylketone accumulation"
  claim := .effect s_hyperphenylalaninemia .pos (.amount s_phenylketoneAccumulation)
  evidence := [
    { pmid := 34017006, year := 2021, kind := .review, polarity := .supports, note := "In untreated patients with PKU, blood Phe concentrations are markedly increased, resulting in the formation of phenylketone bodies that are excreted in urine; conversely, Tyr concentrations are usually somewhat low." },
    { pmid := 41793569, year := 2026, kind := .review, polarity := .supports, note := "Most of these metabolites correspond to Phe and Phe-derived compounds, reflecting the metabolic overflow caused by Phe accumulation in PKU similar than in blood (Rausell et al., 2019; Xiong et al., 2015). This includes phenylpyruvic acid, phenylacetic acid, and 2-hydroxyphenylacetic acid, among others, which were consistently reported in at least two GC/MS studies (Hampe et al., 2017; Xiong et al., 2015)." },
    { pmid := 42510670, year := 2026, kind := .review, polarity := .supports, note := "When PAH activity is severely reduced or absent, dietary phenylalanine is not converted to tyrosine and instead accumulates in blood. Some of it is shifted into minor alternative pathways, producing phenylpyruvate, phenylacetate, and phenyllactate, the ‘phenylketones’ that give the condition its name, which are excreted in urine." },
    { pmid := 42589429, year := 2026, kind := .other, polarity := .supports, note := "Toxically high concentrations of Phe can cause the formation of phenylpyruvate and phenylketone bodies, monoamine neurotransmitter deficiency, hypotyrosinemia, and other amino acid metabolism disorders [2]." }
  ]

-- st_hyperphenylalaninemia_proteinInsufficiencyDuringDietaryTherapy: no sound quote, no statement.

def st_hyperphenylalaninemia_reducedBoneMineralDensityInPKU : Statement where
  id := "st_hyperphenylalaninemia_reducedBoneMineralDensityInPKU"
  text := "hyperphenylalaninemia lowers bone mineralization"
  claim := .effect s_hyperphenylalaninemia .neg (.process s_reducedBoneMineralDensityInPKU)
  evidence := [
    { pmid := 25237320, year := 2014, kind := .observational, polarity := .supports, note := "Numerous studies have shown low BMD in patients with PKU, which is attributed to different predisposing factors including low protein as well as fatty acid intake (14, 15) and the disorder itself through a direct toxic effect of excessive Phe on bones (16)." },
    { pmid := 25237320, year := 2014, kind := .observational, polarity := .refutes, note := "In patients with PKU, there was also a positive correlation between BMD and MM, whereas Phe level did not seem to be related to BMD." },
    { pmid := 30209646, year := 2018, kind := .review, polarity := .supports, note := "Contributing factors to the reduced bone mineral density may be the low protein diet (despite amino acid supplementation) and/or the elevated phenylalanine levels." },
    { pmid := 39267130, year := 2024, kind := .review, polarity := .supports, note := "A positive correlation between blood Phe level and spontaneous osteoclastogenesis in those with PKU has been reported in the literature [44], meaning a high blood Phe level may lead to low BMD through increased osteoclast activity and bone resorption, a hypothesis that other researchers have also highlighted [16, 44]." },
    { pmid := 39267130, year := 2024, kind := .review, polarity := .refutes, note := "However, two studies investigating the impact of dietary adherence or blood Phe level control on BMD, which could not be included in the meta-analysis, did not find a statistically significant impact [39, 40]." },
    { pmid := 41295339, year := 2025, kind := .observational, polarity := .refutes, note := "Neither Phe blood concentration nor dietary habits or lifestyle were associated with BMD in regression analysis." },
    { pmid := 42648228, year := 2026, kind := .observational, polarity := .refutes, note := "There was no correlation between BMD and blood Phe concentration measured in the year prior to BMD measurement." }
  ]

def st_hyperphenylalaninemia_maternalHyperphenylalaninemiaTeratogenicity : Statement where
  id := "st_hyperphenylalaninemia_maternalHyperphenylalaninemiaTeratogenicity"
  text := "hyperphenylalaninemia raises maternal hyperphenylalaninemia teratogenicity"
  claim := .effect s_hyperphenylalaninemia .pos (.phenotype s_maternalHyperphenylalaninemiaTeratogenicity)
  evidence := [
    { pmid := 20301677, year := 1993, kind := .review, polarity := .supports, note := "Maternal phenylketonuria (MPKU) syndrome occurs in offspring of mothers with inadequately treated PAH deficiency during pregnancy and results from the toxic effects of elevated blood phenylalanine (Phe) concentrations on the developing fetus." },
    { pmid := 32605583, year := 2020, kind := .review, polarity := .supports, note := "In maternal PKU, high blood phenylalanine levels during pregnancy have a teratogenic effect on the developing fetus, which can result in fetal intrauterine growth retardation, infant low birth weight, facial dysmorphism, microcephaly, developmental delay, intellectual disabilities, and congenital heart disease." },
    { pmid := 40004633, year := 2025, kind := .observational, polarity := .supports, note := "Maternal PKU syndrome is a condition that arises when women with PKU have elevated phenylalanine levels during pregnancy, leading to teratogenic effects in the fetus." },
    { pmid := 40005006, year := 2025, kind := .observational, polarity := .supports, note := "Elevated blood Phe levels during pregnancy have teratogenic effects on the developing fetus and can cause facial dysmorphisms, congenital heart defects (CHDs), microcephaly, intellectual disabilities, and growth retardation [1]." },
    { pmid := 40292461, year := 2025, kind := .observational, polarity := .supports, note := "During pregnancy, elevated levels of Phe cross the placenta and exert teratogenic effects on the fetus, creating a condition of hyperphenylalaninemia-induced multimalformative embryofetopathy also known as maternal phenylketonuria syndrome (MPKUS)." },
    { pmid := 42477739, year := 2026, kind := .observational, polarity := .supports, note := "The teratogenic risk associated with elevated maternal phenylalanine levels and the resulting MPKU syndrome represents a uniquely burdensome aspect of the disease, directly linking metabolic control with reproductive outcomes." },
    { pmid := 42510670, year := 2026, kind := .review, polarity := .supports, note := "Women with PKU with poorly controlled phenylalanine levels who become pregnant are at high risk of delivering children with microcephaly, congenital heart defects, intellectual disability, and facial dysmorphism, collectively termed maternal PKU syndrome [13]." }
  ]

def st_proteinInsufficiencyDuringDietaryTherapy_growthDelay : Statement where
  id := "st_proteinInsufficiencyDuringDietaryTherapy_growthDelay"
  text := "protein insufficiency during dietary therapy raises growth delay"
  claim := .effect s_proteinInsufficiencyDuringDietaryTherapy .pos (.phenotype p_growthDelay)
  evidence := [
    { pmid := 34017006, year := 2021, kind := .review, polarity := .supports, note := "Furthermore, this initial experience also showed that treatment had to be tailored and monitored, as protein and/or Phe deficiency also had adverse effects, including growth restriction, anorexia, alopecia, lethargy and eczematous eruptions121,122." },
    { pmid := 39408322, year := 2024, kind := .observational, polarity := .supports, note := "In the long term, this type of diet therapy, which is enriched with carbohydrates and low in protein content, may have adverse effects on growth, development, and the synthesis of body proteins, decrease muscle mass, and increase fat mass and the incidence of metabolic syndrome in the patient group." },
    { pmid := 40759975, year := 2025, kind := .observational, polarity := .supports, note := "Total protein insufficiency, rather than only natural, could also be an important reason for an impaired growth [9, 28–30], and some authors suggest more emphasis on optimizing the intake of Phe-free amino acids supplements to ensure an adequate nutritional status and to achieve normal physical development." }
  ]

-- st_proteinInsufficiencyDuringDietaryTherapy_plasmaPrealbumin: no sound quote, no statement.

def st_proteinInsufficiencyDuringDietaryTherapy_reducedBoneMineralDensityInPKU : Statement where
  id := "st_proteinInsufficiencyDuringDietaryTherapy_reducedBoneMineralDensityInPKU"
  text := "protein insufficiency during dietary therapy lowers bone mineralization"
  claim := .effect s_proteinInsufficiencyDuringDietaryTherapy .neg (.process s_reducedBoneMineralDensityInPKU)
  evidence := [
    { pmid := 25237320, year := 2014, kind := .observational, polarity := .supports, note := "Numerous studies have shown low BMD in patients with PKU, which is attributed to different predisposing factors including low protein as well as fatty acid intake (14, 15) and the disorder itself through a direct toxic effect of excessive Phe on bones (16)." },
    { pmid := 30209646, year := 2018, kind := .review, polarity := .supports, note := "Contributing factors to the reduced bone mineral density may be the low protein diet (despite amino acid supplementation) and/or the elevated phenylalanine levels." },
    { pmid := 32698408, year := 2020, kind := .review, polarity := .supports, note := "Several studies have shown that adequate intake of Ca, P, and vitamin D is not sufficient for normal bone development in individuals with a decreased intake of natural protein [44,46], which plays a more important role in BMD development in PKU patients [13]." },
    { pmid := 37892429, year := 2023, kind := .observational, polarity := .supports, note := "Any discontinuation of protein substitute, supplemented with vitamins and minerals, increases the risk of micronutrient deficiencies, leading to nutritional deficiencies in protein, calcium, vitamin D, vitamin B12, iron, trace elements and decreased bone mineral density." },
    { pmid := 40474275, year := 2025, kind := .review, polarity := .supports, note := "Low protein diets can also result in lower calcium intake which might add to the osteopenia observed in PKU patients [102]." },
    { pmid := 41295339, year := 2025, kind := .observational, polarity := .supports, note := "In this context, the hypoproteic diet in PKU may be involved in the pathogenesis of osteopenia, due to reduced bone-forming substrates." },
    { pmid := 41415685, year := 2025, kind := .review, polarity := .supports, note := "However, long-term protein restriction may lead to malnutrition and a series of symptoms such as osteoporosis, anorexia, hair loss, and lethargy." }
  ]

def st_reducedBoneMineralDensityInPKU_osteopenia : Statement where
  id := "st_reducedBoneMineralDensityInPKU_osteopenia"
  text := "bone mineralization lowers osteopenia"
  claim := .effect s_reducedBoneMineralDensityInPKU .neg (.phenotype p_osteopenia)
  evidence := [
    { pmid := 31650703, year := 2019, kind := .mechanistic, polarity := .supports, note := "Consistent with the human studies that show increased rates of osteoporosis in individuals with PKU compared to controls, the Pahenu2 mouse model has demonstrated reduced femoral strength and L4 vertebral trabecular mass (bone volume/total volume) partially due to impaired osteoblast proliferation and mineralization (Solverson et al. 2012; Dobrowolski et al. 2018)." },
    { pmid := 32698408, year := 2020, kind := .review, polarity := .supports, note := "Fernandez et al. [35] also reported similar findings throughout the life of patients with disorders of phenylalanine metabolism and found that compared with patients with benign hyperphenylalaninemia, PKU patients had the highest risk of developing osteoporosis/osteopenia due to a decrease in overall bone turnover." }
  ]

-- st_reducedBoneMineralDensityInPKU_boneMineralDensityZScore: no sound quote, no statement.

def st_maternalHyperphenylalaninemiaTeratogenicity_abnormalCardiovascularSystemMorphology : Statement where
  id := "st_maternalHyperphenylalaninemiaTeratogenicity_abnormalCardiovascularSystemMorphology"
  text := "maternal hyperphenylalaninemia teratogenicity raises abnormal cardiovascular system morphology"
  claim := .effect s_maternalHyperphenylalaninemiaTeratogenicity .pos (.phenotype p_abnormalCardiovascularSystemMorphology)
  evidence := [
    { pmid := 12193940, year := 2002, kind := .observational, polarity := .supports, note := "An inadequate intake of protein during pregnancy in conjunction with elevated blood phenylalanine levels appear to have an additive effect in the incidence of congenital heart defects in the offspring of women with hyperphenylalaninemia." }
  ]

-- st_relativeTyrosineDeficiency_bloodTyrosine: no sound quote, no statement.

-- st_relativeTyrosineDeficiency_phenylalanineToTyrosineRatio: no sound quote, no statement.

def st_relativeTyrosineDeficiency_impairedMelaninBiosynthesis : Statement where
  id := "st_relativeTyrosineDeficiency_impairedMelaninBiosynthesis"
  text := "relative tyrosine deficiency raises impaired melanin biosynthesis"
  claim := .effect s_relativeTyrosineDeficiency .pos (.phenotype s_impairedMelaninBiosynthesis)
  evidence := [
    { pmid := 40508072, year := 2025, kind := .review, polarity := .supports, note := "The only notable non-neurological indicator of PAH deficiency is hypopigmentation, which arises from impaired melanin synthesis due to diminished tyrosine availability [1]." }
  ]

def st_relativeTyrosineDeficiency_reducedDopamineBiosynthesis : Statement where
  id := "st_relativeTyrosineDeficiency_reducedDopamineBiosynthesis"
  text := "relative tyrosine deficiency lowers dopamine biosynthetic process"
  claim := .effect s_relativeTyrosineDeficiency .neg (.process s_reducedDopamineBiosynthesis)
  evidence := [
    { pmid := 42510670, year := 2026, kind := .review, polarity := .supports, note := "Simultaneously, tyrosine becomes depleted, reducing the biosynthesis of dopamine, adrenaline, noradrenaline, and melanin." },
    { pmid := 43030098, year := 2026, kind := .review, polarity := .supports, note := "Experimental studies have shown that dietary depletion of phenylalanine and tyrosine reduces brain dopamine synthesis." }
  ]

def st_competitiveLargeNeutralAminoAcidTransportAtTheBloodBrainBarrier_reducedSerotoninBiosynthesis : Statement where
  id := "st_competitiveLargeNeutralAminoAcidTransportAtTheBloodBrainBarrier_reducedSerotoninBiosynthesis"
  text := "competitive large neutral amino acid transport at the blood-brain barrier lowers serotonin biosynthetic process"
  claim := .effect s_competitiveLargeNeutralAminoAcidTransportAtTheBloodBrainBarrier .neg (.process s_reducedSerotoninBiosynthesis)
  evidence := [
    { pmid := 40998119, year := 2025, kind := .review, polarity := .supports, note := "Trp competes with other large neutral amino acids (LNAAs), namely, Tyr, Phe, Val, Leu, and Ile, for LAT1 binding sites [30]. Consequently, brain Trp uptake, and thus CNS serotonin synthesis, is determined by the plasma ratio of Trp to the sum of these competing LNAAs (Trp/LNAA ratio) rather than by absolute plasma Trp concentrations [31] (Figure 2)." },
    { pmid := 42361219, year := 2026, kind := .review, polarity := .supports, note := "This accumulation can competitively block some other amino acids from entering the brain. This may reduce production of key neurotransmitters like dopamine and serotonin, which can affect brain function and development." },
    { pmid := 42510670, year := 2026, kind := .review, polarity := .supports, note := "Because LAT1 operates under competitive substrate saturation, elevated plasma Phe suppresses brain uptake of these amino acids and leads to a global deficiency of neurotransmitter precursors in the central nervous system, most critically serotonin (from tryptophan) and dopamine (from tyrosine) [17]." },
    { pmid := 42588030, year := 2026, kind := .observational, polarity := .supports, note := "Elevated Phe levels impair the LAT1 transporter, thereby reducing the transport of other neutral amino acids into the brain. Consequently, it has been demonstrated to induce reduced protein synthesis in the brain, decreased neurotransmitter synthesis (dopamine, serotonin, and noradrenaline), and myelination abnormalities [1,3,4]." },
    { pmid := 42910287, year := 2026, kind := .review, polarity := .supports, note := "This can lower the plasma Trp/LNAA ratio and increase competition for LAT1 at the BBB. As a result, less Trp may become available for brain uptake 122, 130. Lower brain Trp availability can reduce brain 5-HT synthesis 131." },
    { pmid := 43089955, year := 2026, kind := .mechanistic, polarity := .supports, note := "High intrauterine concentrations of Phe can cross the placenta and the fetal blood–brain barrier, competitively inhibiting the transport of essential amino acids such as tyrosine and tryptophan in the brain, directly causing deficient synthesis of key neurotransmitters such as dopamine and serotonin [8,9]." }
  ]

def st_competitiveLargeNeutralAminoAcidTransportAtTheBloodBrainBarrier_reducedDopamineBiosynthesis : Statement where
  id := "st_competitiveLargeNeutralAminoAcidTransportAtTheBloodBrainBarrier_reducedDopamineBiosynthesis"
  text := "competitive large neutral amino acid transport at the blood-brain barrier lowers dopamine biosynthetic process"
  claim := .effect s_competitiveLargeNeutralAminoAcidTransportAtTheBloodBrainBarrier .neg (.process s_reducedDopamineBiosynthesis)
  evidence := [
    { pmid := 34017006, year := 2021, kind := .review, polarity := .supports, note := "From the cumulative data, there is evidence that three different mechanisms contribute to the genesis of neurotransmitter deficiencies: first, cerebral deficiency of Tyr and tryptophan (the substrates for dopamine and serotonin synthesis, respectively) in the brain owing to amino acid transport competition84 (described above); second, decreased constitutive expression of Tyr hydroxylase (TH) and tryptophan hydroxylase 2 (TPH2), which catalyse the rate-limiting steps in dopamine and serotonin synthesis, respectively72; and third, Phe-mediated competitive inhibition of TH and TPH2 activities72." },
    { pmid := 41515262, year := 2026, kind := .review, polarity := .supports, note := "As noted, PKU has been associated with relatively low levels large neutral amino acids (LNAAs) like tyrosine (Tyr) and tryptophan (Trp) and there is evidence showing that elevated blood phenylalanine (Phe) competitively inhibits transport of Tyr and Trp across the blood–brain barrier, which could lead to reduced cerebral levels of dopamine and serotonin (as Tyr and Trp are their respective metabolic precursors) [9,13,22,95]." },
    { pmid := 42222674, year := 2026, kind := .review, polarity := .supports, note := "Although the mechanisms underlying neurological dysfunction are not yet fully established, elevated phenylalanine is thought to exert direct neurotoxic effects, impair myelination, and compete with other large neutral amino acids for transport across the blood-brain barrier via large neutral amino acid transporter 1 or LAT1, thereby reducing cerebral availability of tyrosine and tryptophan and secondarily affecting dopamine and serotonin synthesis (De Groot et al., 2010)." },
    { pmid := 42510670, year := 2026, kind := .review, polarity := .supports, note := "Because LAT1 operates under competitive substrate saturation, elevated plasma Phe suppresses brain uptake of these amino acids and leads to a global deficiency of neurotransmitter precursors in the central nervous system, most critically serotonin (from tryptophan) and dopamine (from tyrosine) [17]." },
    { pmid := 43089955, year := 2026, kind := .mechanistic, polarity := .supports, note := "High intrauterine concentrations of Phe can cross the placenta and the fetal blood–brain barrier, competitively inhibiting the transport of essential amino acids such as tyrosine and tryptophan in the brain, directly causing deficient synthesis of key neurotransmitters such as dopamine and serotonin [8,9]." }
  ]

def st_reducedSerotoninBiosynthesis_neurocognitiveDysfunction : Statement where
  id := "st_reducedSerotoninBiosynthesis_neurocognitiveDysfunction"
  text := "serotonin biosynthetic process lowers neurocognitive dysfunction"
  claim := .effect s_reducedSerotoninBiosynthesis .neg (.phenotype s_neurocognitiveDysfunction)
  evidence := [
    { pmid := 33822819, year := 2021, kind := .observational, polarity := .supports, note := "Therefore, HPABH4 clinical findings include not only increased blood Phe levels, but also progressing cognitive and motor disturbances due to impaired syntheses of dopamine and serotonin." },
    { pmid := 42074984, year := 2026, kind := .observational, polarity := .supports, note := "A lack of tryptophan can result in reduced serotonin synthesis and increased inflammation, which enhances the risk of cognitive decline and dementia [43,44]." },
    { pmid := 42151641, year := 2026, kind := .review, polarity := .supports, note := "Further supporting a developmental role for 5-HT, early postnatal inhibition of 5-HT synthesis using para-chlorophenylalanine (PCPA) led to persistent behavioral alterations, including impaired short-term recognition memory, increased anxiety-like behavior, and heightened pain sensitivity, particularly in females." }
  ]

def st_reducedDopamineBiosynthesis_neurocognitiveDysfunction : Statement where
  id := "st_reducedDopamineBiosynthesis_neurocognitiveDysfunction"
  text := "dopamine biosynthetic process lowers neurocognitive dysfunction"
  claim := .effect s_reducedDopamineBiosynthesis .neg (.phenotype s_neurocognitiveDysfunction)
  evidence := [
    { pmid := 33822819, year := 2021, kind := .observational, polarity := .supports, note := "Therefore, HPABH4 clinical findings include not only increased blood Phe levels, but also progressing cognitive and motor disturbances due to impaired syntheses of dopamine and serotonin." },
    { pmid := 34220424, year := 2021, kind := .observational, polarity := .supports, note := "The “dopamine depletion” hypothesis (Diamond et al., 1997) posits that decreased dopamine synthesis results from a state of cerebral tyrosine deficiency and contributes to cognitive dysfunction." },
    { pmid := 42249944, year := 2026, kind := .observational, polarity := .supports, note := "Because iron is an essential cofactor for tyrosine hydroxylase—the rate-limiting enzyme in dopamine synthesis—its deficiency leads to diminished dopamine production, impaired neurotransmitter release, and consequent disturbances in motor control, cognition, and emotional regulation in affected children." }
  ]

-- st_reducedDopamineBiosynthesis_hypertonia: no sound quote, no statement.

def st_brainPhenylalanineToxicity_whiteMatterAndSubcorticalStructuralInjury : Statement where
  id := "st_brainPhenylalanineToxicity_whiteMatterAndSubcorticalStructuralInjury"
  text := "brain phenylalanine toxicity raises white matter and subcortical structural injury"
  claim := .effect s_brainPhenylalanineToxicity .pos (.phenotype s_whiteMatterAndSubcorticalStructuralInjury)
  evidence := [
    { pmid := 31551819, year := 2019, kind := .review, polarity := .supports, note := "Failure to implement treatment in the neonatal period causes substantial lifelong disability through the toxic effects of excess Phe exposure to the brain, in particular to myelin and dendritic projections during critical postnatal periods of neuronal development (18)." }
  ]

def st_brainPhenylalanineToxicity_microcephaly : Statement where
  id := "st_brainPhenylalanineToxicity_microcephaly"
  text := "brain phenylalanine toxicity raises microcephaly"
  claim := .effect s_brainPhenylalanineToxicity .pos (.phenotype p_microcephaly)
  evidence := [
    { pmid := 35854334, year := 2022, kind := .review, polarity := .supports, note := "Deficiency in the PAH enzyme or, in rare cases, the cofactor tetrahydrobiopterin results in high blood Phe concentrations, causing brain dysfunction. Untreated PKU, also known as PAH deficiency, results in severe and irreversible intellectual disability, epilepsy, behavioral disorders, and clinical features such as acquired microcephaly, seizures, psychological signs, and generalized hypopigmentation of skin (including hair and eyes)." },
    { pmid := 37401651, year := 2024, kind := .review, polarity := .supports, note := "Liver PAH deficiency has no pathologic effect upon liver, but accumulation of Phe, through several pathogenic mechanisms, is toxic for both the developing and also for the adult brain [1]. If left untreated, hyperphenylalaninemia leads to postnatal acquired microcephaly, global developmental disability and seizures." },
    { pmid := 40394220, year := 2025, kind := .mechanistic, polarity := .supports, note := "While untreated PKU causes severe retardation, microcephaly and seizures, newborn screening followed by dietary l-phenylalanine (Phe) restriction and enzyme therapy leads to a life expectancy comparable to healthy individuals1–4." },
    { pmid := 30570999, year := 2026, kind := .review, polarity := .supports, note := "Affected newborns typically appear normal at birth; however, without treatment, progressive manifestations emerge over the first months of life and may include a musty odor of the skin or urine, irritability, tremors, seizures, microcephaly, and neurocognitive impairment. These neurological and developmental features reflect the developing brain's vulnerability to sustained hyperphenylalaninemia (HPA)." },
    { pmid := 42557701, year := 2026, kind := .review, polarity := .supports, note := "Moreover, high Phe levels are considered to be toxic to brain cells [9, 10]. Hence, unmanaged PKU can lead to a range of brain‐related problems, including developmental delay, microcephaly, seizures, and various functional deficits [11, 12] (Figure 1)." },
    { pmid := 42690937, year := 2026, kind := .other, polarity := .supports, note := "Elevated phenylalanine concentrations exhibit neurotoxic effects that severely impair brain development and function. Without timely treatment, affected individuals may develop progressive and irreversible intellectual disability, psychiatric and behavioral abnormalities, epilepsy, microcephaly, and other serious neurological impairments [2]." }
  ]

def st_brainPhenylalanineToxicity_neurocognitiveDysfunction : Statement where
  id := "st_brainPhenylalanineToxicity_neurocognitiveDysfunction"
  text := "brain phenylalanine toxicity raises neurocognitive dysfunction"
  claim := .effect s_brainPhenylalanineToxicity .pos (.phenotype s_neurocognitiveDysfunction)
  evidence := [
    { pmid := 19191004, year := 2009, kind := .review, polarity := .supports, note := "In the literature, emphasis has been on high brain phenylalanine as the pathological substrate that causes mental retardation." },
    { pmid := 29025426, year := 2017, kind := .review, polarity := .supports, note := "If left untreated, PKU results in increased phenylalanine concentrations in blood and brain, which cause severe intellectual disability, epilepsy and behavioural problems." },
    { pmid := 34017006, year := 2021, kind := .review, polarity := .supports, note := "Phenylketonuria (PKU; also known as phenylalanine hydroxylase (PAH) deficiency) is an autosomal recessive disorder of phenylalanine metabolism, in which especially high phenylalanine concentrations cause brain dysfunction. If untreated, this brain dysfunction results in severe intellectual disability, epilepsy and behavioural problems." },
    { pmid := 41214739, year := 2025, kind := .other, polarity := .supports, note := "In untreated PKU, elevated phenylalanine levels in blood and brain cause severe intellectual disability, epilepsy, and behavioural problems." },
    { pmid := 41515262, year := 2026, kind := .review, polarity := .supports, note := "Accumulation of Phe in the blood and (subsequently) the brain may lead to cognitive impairment and behavioral problems in different ways, with most evidence present for pathways leading to neurotransmitter deficiencies and myelin damage [10,11,12,13,14]." },
    { pmid := 42404601, year := 2026, kind := .observational, polarity := .supports, note := "Elevated Phe during early brain development can lead to neurotoxic effects [1], promoting oxidative stress and disturbances in brain metabolism that contribute to neurological and cognitive impairments if untreated during childhood [2]." },
    { pmid := 42510670, year := 2026, kind := .review, polarity := .supports, note := "Phenylketonuria (PKU) is an autosomal recessive inborn error of phenylalanine (Phe) metabolism caused by pathogenic variants in the phenylalanine hydroxylase (PAH) gene, resulting in toxic phenylalanine accumulation that, if untreated, causes profound intellectual disability and neurodevelopmental impairment." }
  ]

def st_brainPhenylalanineToxicity_encephalopathy : Statement where
  id := "st_brainPhenylalanineToxicity_encephalopathy"
  text := "brain phenylalanine toxicity raises encephalopathy"
  claim := .effect s_brainPhenylalanineToxicity .pos (.phenotype p_encephalopathy)
  evidence := [
    { pmid := 42510670, year := 2026, kind := .review, polarity := .supports, note := "Additional mechanisms of neurotoxicity include impaired myelination through disruption of oligodendrocyte function; abnormal dendritic arborization and synaptogenesis due to disturbed neurotrophic signaling; oxidative stress from imbalanced redox metabolism; and inhibition of key cerebral enzymes including pyruvate kinase and glutamate decarboxylase [18]. The net effect is a diffuse encephalopathy that is most damaging during periods of rapid brain development, including fetal development, infancy, and early childhood, but can continue to affect cognitive and neuropsychiatric function throughout adulthood if phenylalanine control is inadequate." }
  ]

def st_brainPhenylalanineToxicity_eegAbnormality : Statement where
  id := "st_brainPhenylalanineToxicity_eegAbnormality"
  text := "brain phenylalanine toxicity raises eeg abnormality"
  claim := .effect s_brainPhenylalanineToxicity .pos (.phenotype p_eegAbnormality)
  evidence := [
    { pmid := 42242585, year := 2026, kind := .mechanistic, polarity := .supports, note := "In conclusion, this study in the PAH enu2 mouse model demonstrates that extremely high Phe levels can lead to abnormal brain activity including the development of SWDs." }
  ]

def st_brainPhenylalanineToxicity_tremor : Statement where
  id := "st_brainPhenylalanineToxicity_tremor"
  text := "brain phenylalanine toxicity raises tremor"
  claim := .effect s_brainPhenylalanineToxicity .pos (.phenotype p_tremor)
  evidence := [
    { pmid := 30570999, year := 2026, kind := .review, polarity := .supports, note := "Affected newborns typically appear normal at birth; however, without treatment, progressive manifestations emerge over the first months of life and may include a musty odor of the skin or urine, irritability, tremors, seizures, microcephaly, and neurocognitive impairment. These neurological and developmental features reflect the developing brain's vulnerability to sustained hyperphenylalaninemia (HPA)." }
  ]

-- st_brainPhenylalanineToxicity_ataxia: no sound quote, no statement.

def st_whiteMatterAndSubcorticalStructuralInjury_neurocognitiveDysfunction : Statement where
  id := "st_whiteMatterAndSubcorticalStructuralInjury_neurocognitiveDysfunction"
  text := "white matter and subcortical structural injury raises neurocognitive dysfunction"
  claim := .effect s_whiteMatterAndSubcorticalStructuralInjury .pos (.phenotype s_neurocognitiveDysfunction)
  evidence := [
    { pmid := 18990132, year := 2008, kind := .review, polarity := .supports, note := "Lesions of the cerebral white matter (WM) result in focal neurobehavioral syndromes, neuropsychiatric phenomena, and dementia." },
    { pmid := 37265600, year := 2023, kind := .observational, polarity := .supports, note := "Thus, our findings further substantiate the assumption that the compromised WM in adults with PKU is one possible determinant of the slight cognitive alterations in various subdomains." },
    { pmid := 37265600, year := 2023, kind := .observational, polarity := .refutes, note := "However, total white matter lesion load scores were unrelated to patients' cognitive performance and metabolic control." },
    { pmid := 41515262, year := 2026, kind := .review, polarity := .supports, note := "Myelin loss can lead to impaired neuronal communication, exacerbating cognitive and motor dysfunction." }
  ]

def st_whiteMatterAndSubcorticalStructuralInjury_abnormalCerebralWhiteMatterMorphology : Statement where
  id := "st_whiteMatterAndSubcorticalStructuralInjury_abnormalCerebralWhiteMatterMorphology"
  text := "white matter and subcortical structural injury raises abnormal cerebral white matter morphology"
  claim := .effect s_whiteMatterAndSubcorticalStructuralInjury .pos (.phenotype p_abnormalCerebralWhiteMatterMorphology)
  evidence := [
    { pmid := 37265600, year := 2023, kind := .observational, polarity := .supports, note := "Both investigated this relationship in localised WM lesions and not in major WM tracts, indicating that high brain Phe levels might have a more localised effect resulting in intramyelinic oedema." }
  ]

-- st_whiteMatterAndSubcorticalStructuralInjury_lowerLimbSpasticity: no sound quote, no statement.

-- st_whiteMatterAndSubcorticalStructuralInjury_cerebralVisualImpairment: no sound quote, no statement.

def st_neurocognitiveDysfunction_intellectualDisability : Statement where
  id := "st_neurocognitiveDysfunction_intellectualDisability"
  text := "neurocognitive dysfunction raises intellectual disability"
  claim := .effect s_neurocognitiveDysfunction .pos (.phenotype p_intellectualDisability)
  evidence := [
    { pmid := 34017006, year := 2021, kind := .review, polarity := .supports, note := "Phenylketonuria (PKU; also known as phenylalanine hydroxylase (PAH) deficiency) is an autosomal recessive disorder of phenylalanine metabolism, in which especially high phenylalanine concentrations cause brain dysfunction. If untreated, this brain dysfunction results in severe intellectual disability, epilepsy and behavioural problems." }
  ]

def st_neurocognitiveDysfunction_seizures : Statement where
  id := "st_neurocognitiveDysfunction_seizures"
  text := "neurocognitive dysfunction raises seizure"
  claim := .effect s_neurocognitiveDysfunction .pos (.phenotype p_seizures)
  evidence := [
    { pmid := 34017006, year := 2021, kind := .review, polarity := .supports, note := "Phenylketonuria (PKU; also known as phenylalanine hydroxylase (PAH) deficiency) is an autosomal recessive disorder of phenylalanine metabolism, in which especially high phenylalanine concentrations cause brain dysfunction. If untreated, this brain dysfunction results in severe intellectual disability, epilepsy and behavioural problems." }
  ]

def st_neurocognitiveDysfunction_globalDevelopmentalDelay : Statement where
  id := "st_neurocognitiveDysfunction_globalDevelopmentalDelay"
  text := "neurocognitive dysfunction raises global developmental delay"
  claim := .effect s_neurocognitiveDysfunction .pos (.phenotype p_globalDevelopmentalDelay)
  evidence := [
    { pmid := 41318575, year := 2025, kind := .observational, polarity := .supports, note := "Delayed diagnosis or neglecting treatment results in the elevation of phenylalanine (Phe) level in the bloodstream and brain. This causes mental retardation, developmental delay, psychological and behavioral disorders, epilepsy, eczema, and blond skin and hair." },
    { pmid := 42353313, year := 2026, kind := .observational, polarity := .supports, note := "Elevated concentrations of phenylalanine in the blood and in the brain lead to activation of minor metabolic routes, which results in damage to the central nervous system, global developmental delay, attention deficits, and hyperactivity [3]." }
  ]

def st_neurocognitiveDysfunction_specificLearningDisability : Statement where
  id := "st_neurocognitiveDysfunction_specificLearningDisability"
  text := "neurocognitive dysfunction raises specific learning disability"
  claim := .effect s_neurocognitiveDysfunction .pos (.phenotype p_specificLearningDisability)
  evidence := [
    { pmid := 24373161, year := 2013, kind := .observational, polarity := .supports, note := "In particular, patients transitioning into adolescence and adulthood will demonstrate decreased dietary compliance and plasma Phe concentrations increased beyond the therapeutic range [3,4]. Although the consequences are not as severe as during infancy and young childhood, this noncompliance has been shown to lead to neurological sequelae such as increased risk of mood disorders [5], attention deficits [6,7], impairments to executive functioning [8-10], school performance and achievement [11], and social difficulties [12], issues which can certainly impact QOL." },
    { pmid := 34017006, year := 2021, kind := .review, polarity := .supports, note := "For example, the incidence of attention-deficit–hyperactivity disorder and specific learning disabilities, probably related to deficits in executive functions, might remain higher in well-treated children with PKU than in children without PKU110." },
    { pmid := 36009138, year := 2022, kind := .observational, polarity := .supports, note := "Empirical research has suggested that academic underachievement experienced by children with high levels of INA is a product of deficits in cognitive abilities, as INA is thought to be characterized by the behavioural manifestation of underlying impairments in cognitive abilities [74,78,79]." },
    { pmid := 38068761, year := 2023, kind := .observational, polarity := .supports, note := "Inability to adhere to dietary treatment causes higher blood Phe concentrations [11], leading to sub-optimal neurocognitive outcomes and poorer executive function and academic achievement [12,13,14,15,16,17,18]." },
    { pmid := 43041086, year := 2026, kind := .observational, polarity := .supports, note := "Iron deficiency can disrupt cortical circuitry and cause neurocognitive dysfunction even without anemia, leading to learning difficulties and reduced social engagement [7,8]." }
  ]

def st_neurocognitiveDysfunction_shortAttentionSpan : Statement where
  id := "st_neurocognitiveDysfunction_shortAttentionSpan"
  text := "neurocognitive dysfunction raises short attention span"
  claim := .effect s_neurocognitiveDysfunction .pos (.phenotype p_shortAttentionSpan)
  evidence := [
    { pmid := 42775060, year := 2026, kind := .observational, polarity := .supports, note := "This is in line with the findings by Hoedt et al., who showed a negative effect of higher blood Phe on mood and sustained attention." },
    { pmid := 43122065, year := 2026, kind := .observational, polarity := .supports, note := "Alongside these structural changes, performance in inhibition and sustained attention was also significantly worse after the Phe phase compared with the placebo phase.3" }
  ]

def st_neurocognitiveDysfunction_atypicalBehavior : Statement where
  id := "st_neurocognitiveDysfunction_atypicalBehavior"
  text := "neurocognitive dysfunction raises atypical behavior"
  claim := .effect s_neurocognitiveDysfunction .pos (.phenotype p_atypicalBehavior)
  evidence := [
    { pmid := 34017006, year := 2021, kind := .review, polarity := .supports, note := "Phenylketonuria (PKU; also known as phenylalanine hydroxylase (PAH) deficiency) is an autosomal recessive disorder of phenylalanine metabolism, in which especially high phenylalanine concentrations cause brain dysfunction. If untreated, this brain dysfunction results in severe intellectual disability, epilepsy and behavioural problems." }
  ]

-- st_neurocognitiveDysfunction_anxiety: no sound quote, no statement.

def st_neurocognitiveDysfunction_depression : Statement where
  id := "st_neurocognitiveDysfunction_depression"
  text := "neurocognitive dysfunction raises depression"
  claim := .effect s_neurocognitiveDysfunction .pos (.phenotype p_depression)
  evidence := [
    { pmid := 42022336, year := 2026, kind := .review, polarity := .supports, note := "Phenylalanine, which is produced during the metabolism of aspartame, blocks the passage of tryptophan, the precursor of serotonin, into the brain. This leads to a decrease in serotonin levels, causing depression, anxiety, and mood swings [19]." }
  ]

-- st_neurocognitiveDysfunction_dementia: no sound quote, no statement.

def st_impairedMelaninBiosynthesis_hypopigmentation : Statement where
  id := "st_impairedMelaninBiosynthesis_hypopigmentation"
  text := "impaired melanin biosynthesis raises hypopigmentation of the skin"
  claim := .effect s_impairedMelaninBiosynthesis .pos (.phenotype p_hypopigmentation)
  evidence := [
    { pmid := 35854334, year := 2022, kind := .review, polarity := .supports, note := "Because Tyr is a precursor of neurotransmitters in the brain's prefrontal cortex, Tyr deficiencies have been associated with cognitive dysfunction and ADHD in PKU patients [42, 59] and with decreased melanin synthesis, which contributes to light skin and hair [60]." }
  ]

def st_phenylketoneAccumulation_mustyOdor : Statement where
  id := "st_phenylketoneAccumulation_mustyOdor"
  text := "phenylketone accumulation raises musty odor"
  claim := .effect s_phenylketoneAccumulation .pos (.phenotype p_mustyOdor)
  evidence := [
    { pmid := 30570999, year := 2026, kind := .review, polarity := .supports, note := "The musty odor in individuals with PKU is caused by phenylacetic acid, a metabolite of phenylalanine that accumulates and is excreted in sweat, urine, and skin secretions." }
  ]

def st_phenylketoneAccumulation_eczema : Statement where
  id := "st_phenylketoneAccumulation_eczema"
  text := "phenylketone accumulation raises eczematoid dermatitis"
  claim := .effect s_phenylketoneAccumulation .pos (.phenotype p_eczema)
  evidence := [
    { pmid := 37670551, year := 2023, kind := .observational, polarity := .supports, note := "If untreated, the accumulation of phenylalanine may lead to microcephaly, seizures, eczema, behavioral and psychiatric symptoms, autism, developmental delay, and severe intellectual disability." },
    { pmid := 41318575, year := 2025, kind := .observational, polarity := .supports, note := "Delayed diagnosis or neglecting treatment results in the elevation of phenylalanine (Phe) level in the bloodstream and brain. This causes mental retardation, developmental delay, psychological and behavioral disorders, epilepsy, eczema, and blond skin and hair." },
    { pmid := 43060908, year := 2026, kind := .observational, polarity := .supports, note := "If PKU is left untreated, Phe builds up in the blood and brain, resulting in intellectual disability, behavioral and psychiatric concerns, epilepsy, musty odor, hypopigmentation, and eczema." }
  ]

def st_phenylketoneAccumulation_phenylalaninuria : Statement where
  id := "st_phenylketoneAccumulation_phenylalaninuria"
  text := "phenylketone accumulation raises phenylalaninuria"
  claim := .effect s_phenylketoneAccumulation .pos (.phenotype p_phenylalaninuria)
  evidence := [
    { pmid := 34017006, year := 2021, kind := .review, polarity := .supports, note := "In untreated patients with PKU, blood Phe concentrations are markedly increased, resulting in the formation of phenylketone bodies that are excreted in urine; conversely, Tyr concentrations are usually somewhat low." },
    { pmid := 41793569, year := 2026, kind := .review, polarity := .supports, note := "A total of 27 urinary metabolites were reported as altered in patients with PKU compared with healthy controls across five studies (Blasco et al., 2017; Douglas et al., 2013; Hampe et al., 2017; Pan et al., 2007; Xiong et al., 2015), of which 17 were upregulated (Fig. 6). Most of these metabolites correspond to Phe and Phe-derived compounds, reflecting the metabolic overflow caused by Phe accumulation in PKU similar than in blood (Rausell et al., 2019; Xiong et al., 2015)." },
    { pmid := 42510670, year := 2026, kind := .review, polarity := .supports, note := "When PAH activity is severely reduced or absent, dietary phenylalanine is not converted to tyrosine and instead accumulates in blood. Some of it is shifted into minor alternative pathways, producing phenylpyruvate, phenylacetate, and phenyllactate, the ‘phenylketones’ that give the condition its name, which are excreted in urine." }
  ]

-- st_phenylketoneAccumulation_phenylpyruvicAcid: no sound quote, no statement.

end BioLean.Diseases.Phenylketonuria
