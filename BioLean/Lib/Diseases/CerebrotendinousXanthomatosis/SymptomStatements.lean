import BioLean
import BioLean.Lib.Diseases.CerebrotendinousXanthomatosis.SymptomEntities

/-! Rendered by `scripts/evidence/link_evidence.py` from `data/evidence/cerebrotendinous_xanthomatosis/symptoms/marks.tsv`. Do not edit by hand.
Only quotes the checker marked sound are used; each note is the quote, found word for word in
the cited paper. No person has checked these marks. -/

namespace BioLean.Diseases.CerebrotendinousXanthomatosis

def st_ocularCholestanolDepositionAndCataractogenesis_cataract : Statement where
  id := "st_ocularCholestanolDepositionAndCataractogenesis_cataract"
  text := "ocular cholestanol deposition and cataractogenesis raises cataract"
  claim := .effect s_ocularCholestanolDepositionAndCataractogenesis .pos (.phenotype p_cataract)
  evidence := [
    { pmid := 31741606, year := 2019, kind := .observational, polarity := .supports, note := "Cerebrotendinous xanthomatosis (CTX) is a rare autosomal recessive disorder resulting from a defective enzyme in bile acid synthesis pathway with deposition of cholestanol and cholesterol in brain, tendons, soft tissues and eyes leading to cerebellar dysfunction, early cataract formation, tendon, and soft tissue xanthomas." },
    { pmid := 33977023, year := 2021, kind := .observational, polarity := .supports, note := "CTX is a multisystem disorder with clinical symptoms that manifest as a result of deposition of cholesterol and cholestanol in many different tissue types, including in the lens of the eye causing cataracts, vasculature causing atherosclerosis, tendons causing xanthomas, and the nervous system causing neurological dysfunction." },
    { pmid := 38476584, year := 2024, kind := .observational, polarity := .supports, note := "Background Cerebrotendinous xanthomatosis (CTX) is a rare autosomal recessive disorder caused by bi-allelic pathogenic variants in CYP27A1 gene that results in the deposition of cholestanol in the eyes, tendons, soft tissues and nervous system leading to cataracts, xanthomas, and various neuropsychiatric manifestations." },
    { pmid := 41852735, year := 2026, kind := .review, polarity := .supports, note := "The ocular consequences are striking: bilateral cataracts develop in 76%–88% of affected individuals due to cholestanol deposition in the lens, which destabilizes lens proteins and promotes opacification.23,24 Hepatic manifestations include neonatal cholestatic jaundice and chronic liver dysfunction, reflecting the diminished levels of primary BAs such as CA and CDCA.25,26 In parallel, the deposition of toxic intermediates, particularly 7α-hydroxy-4-cholesten-3-one (7αC4), contributes to optic disc pallor and progressive retinal degeneration, thereby linking specific biochemical lesions to cumulative visual impairment.25 This mid-pathway enzymatic blockade corresponds to Figure 1, image 2." }
  ]

def st_cnsSterolDepositionAndWhiteMatterInjury_dementia : Statement where
  id := "st_cnsSterolDepositionAndWhiteMatterInjury_dementia"
  text := "cns sterol deposition and white-matter injury raises dementia"
  claim := .effect s_cnsSterolDepositionAndWhiteMatterInjury .pos (.phenotype p_dementia)
  evidence := [
    { pmid := 2019602, year := 1991, kind := .observational, polarity := .supports, note := "Deposition in the central nervous system leads to neurological dysfunction marked by dementia, spinal cord paresis, and cerebellar ataxia." },
    { pmid := 27809439, year := 2000, kind := .review, polarity := .supports, note := "CYP27A1 mutation leads to decreased synthesis of bile acid, excess production of cholestanol, and consequent accumulation of cholestanol in tissues, including brain, leading to progressive neurological dysfunction marked by dementia, spinal cord paresis, and cerebellar ataxia." }
  ]

-- st_extrapyramidalAndNeuropsychiatricInvolvement_dementia: no sound quote, no statement.

-- st_sterolDepositionInTendons_xanthomatosis: no sound quote, no statement.

def st_cholestanolAndBileAlcoholAccumulation_xanthelasma : Statement where
  id := "st_cholestanolAndBileAlcoholAccumulation_xanthelasma"
  text := "cholestanol and bile alcohol accumulation raises xanthelasma"
  claim := .effect s_cholestanolAndBileAlcoholAccumulation .pos (.phenotype p_xanthelasma)
  evidence := [
    { pmid := 34738580, year := 2021, kind := .observational, polarity := .supports, note := "Clinically, even if rare in childhood and adolescence, symptoms of cholesterol deposits in tissues can be detected (planar and tuberous xanthomas on the extensor tendons of the hands and feet and xanthelasma palpebrarum) together with premature cardiovascular diseases (pCVD)1." },
    { pmid := 41049435, year := 2025, kind := .review, polarity := .supports, note := "Xanthelasma is a lipid deposition disorder primarily caused by cholesterol accumulation in the eyelid region 63, representing a classic manifestation of lipid and lipoprotein metabolism disorders." }
  ]

-- st_cnsSterolDepositionAndWhiteMatterInjury_cerebellarAtrophy: no sound quote, no statement.

def st_cholestanolAndBileAlcoholAccumulation_diarrhea : Statement where
  id := "st_cholestanolAndBileAlcoholAccumulation_diarrhea"
  text := "cholestanol and bile alcohol accumulation raises diarrhea"
  claim := .effect s_cholestanolAndBileAlcoholAccumulation .pos (.phenotype p_diarrhea)
  evidence := [
    { pmid := 33204601, year := 2020, kind := .observational, polarity := .supports, note := "It has been hypothesized that the pathological presence of bile alcohols in the lumen of the gut or the intra‐luminal deficiency of CDCA are the most likely causes of diarrhea, perhaps by influencing intestinal motility resulting in an increased transit." },
    { pmid := 34485606, year := 2021, kind := .mechanistic, polarity := .supports, note := "Disruption of the bile acid biosynthesis pathway and accumulation of toxic precursors such as cholestanol cause chronic diarrhea, bilateral juvenile cataracts, tissue deposition of cholestanol and cholesterol (xanthomas), and progressive motor/neuropsychiatric alterations." },
    { pmid := 36619921, year := 2022, kind := .review, polarity := .supports, note := "Chronic unexplained infancy-onset diarrhea is the most common gastrointestinal scenario (76% of patients) and occurs due to the presence of bile alcohol in the intraluminal region and relative absence of CDCA." },
    { pmid := 36628393, year := 2023, kind := .observational, polarity := .supports, note := "This metabolic derangement leads to elevated cholesterol and cholestanol accumulation in many sites, resulting in diverse clinical manifestations including diarrhoea in infancy, early juvenile cataract, tendon xanthomas in adolescence, and gradual neurological decline in maturity." },
    { pmid := 41793373, year := 2026, kind := .observational, polarity := .supports, note := "In CTX, the negative feedback loop is absent due to decreased endogenous CDCA levels, resulting in increased production of toxic bile acids and generation of atypical bile acids, bile alcohols and cholestanol. This leads to various severe symptoms such as infantile‐onset diarrhea, juvenile cataracts and tendon xanthomas, and adult onset of progressive neurological dysfunction [3]." }
  ]

def st_chenodeoxycholicAcidDeficiencyAndDisinhibitedBileAcidPrecursorSynthesis_diarrhea : Statement where
  id := "st_chenodeoxycholicAcidDeficiencyAndDisinhibitedBileAcidPrecursorSynthesis_diarrhea"
  text := "chenodeoxycholic acid deficiency and disinhibited bile acid precursor synthesis raises diarrhea"
  claim := .effect s_chenodeoxycholicAcidDeficiencyAndDisinhibitedBileAcidPrecursorSynthesis .pos (.phenotype p_diarrhea)
  evidence := [
    { pmid := 27299000, year := 2014, kind := .review, polarity := .supports, note := "Morbidity begins with intractable diarrhea, with onset typically in infancy due to defect in the synthesis of bile acids." },
    { pmid := 33204601, year := 2020, kind := .observational, polarity := .supports, note := "It has been hypothesized that the pathological presence of bile alcohols in the lumen of the gut or the intra‐luminal deficiency of CDCA are the most likely causes of diarrhea, perhaps by influencing intestinal motility resulting in an increased transit." },
    { pmid := 36619921, year := 2022, kind := .review, polarity := .supports, note := "Chronic unexplained infancy-onset diarrhea is the most common gastrointestinal scenario (76% of patients) and occurs due to the presence of bile alcohol in the intraluminal region and relative absence of CDCA." },
    { pmid := 38538623, year := 2024, kind := .observational, polarity := .supports, note := "CTX typically manifests with diarrhea in childhood due to lack of bile acids and juvenile cataracts due to deposits of abnormal lipids in the eye followed by neurological manifestation in adulthood with ataxia, spasticity, and dementia due to accumulation of abnormal lipids and lack of 27-OHC in the brain8." },
    { pmid := 39897470, year := 2025, kind := .observational, polarity := .supports, note := "It is believed that persistent diarrhea, which is commonly observed in younger children, is caused by a bile acid deficit." },
    { pmid := 41793373, year := 2026, kind := .observational, polarity := .supports, note := "In CTX, the negative feedback loop is absent due to decreased endogenous CDCA levels, resulting in increased production of toxic bile acids and generation of atypical bile acids, bile alcohols and cholestanol. This leads to various severe symptoms such as infantile‐onset diarrhea, juvenile cataracts and tendon xanthomas, and adult onset of progressive neurological dysfunction [3]." }
  ]

-- st_cnsSterolDepositionAndWhiteMatterInjury_cerebralAtrophy: no sound quote, no statement.

def st_cnsSterolDepositionAndWhiteMatterInjury_abnormalPeriventricularWhiteMatterMorphology : Statement where
  id := "st_cnsSterolDepositionAndWhiteMatterInjury_abnormalPeriventricularWhiteMatterMorphology"
  text := "cns sterol deposition and white-matter injury raises abnormal periventricular white matter morphology"
  claim := .effect s_cnsSterolDepositionAndWhiteMatterInjury .pos (.phenotype p_abnormalPeriventricularWhiteMatterMorphology)
  evidence := [
    { pmid := 38669366, year := 2024, kind := .observational, polarity := .supports, note := "However, there were mild white matter lesions around the ventricle, and white matter pathology in patients with CTX may be caused by excessive cholesterol incorporation in the glial cell membrane and changes in myelin lipid composition.[29,30] In addition, intracerebral lipid deposition related to xanthoma and local inflammatory reactions can damage myelinated axons, neuronal cell bodies, and neuronal integrity, and disrupt gray matter formation,[31,32] resulting in neuronal loss and deterioration of cognitive function, which are related to white matter lesions." }
  ]

def st_cerebellarCorticospinalAndBulbarPathwayDysfunction_pseudobulbarParalysis : Statement where
  id := "st_cerebellarCorticospinalAndBulbarPathwayDysfunction_pseudobulbarParalysis"
  text := "cerebellar, corticospinal, and bulbar pathway dysfunction raises pseudobulbar paralysis"
  claim := .effect s_cerebellarCorticospinalAndBulbarPathwayDysfunction .pos (.phenotype p_pseudobulbarParalysis)
  evidence := [
    { pmid := 41122781, year := 2025, kind := .observational, polarity := .supports, note := "Damage to the corticobulbar tract can present as pseudobulbar palsy." }
  ]

-- st_cerebellarCorticospinalAndBulbarPathwayDysfunction_ankleClonus: no sound quote, no statement.

def st_cholestanolAndBileAlcoholAccumulation_tuberousXanthoma : Statement where
  id := "st_cholestanolAndBileAlcoholAccumulation_tuberousXanthoma"
  text := "cholestanol and bile alcohol accumulation raises tuberous xanthoma"
  claim := .effect s_cholestanolAndBileAlcoholAccumulation .pos (.phenotype p_tuberousXanthoma)
  evidence := [
    { pmid := 34738580, year := 2021, kind := .observational, polarity := .supports, note := "Clinically, even if rare in childhood and adolescence, symptoms of cholesterol deposits in tissues can be detected (planar and tuberous xanthomas on the extensor tendons of the hands and feet and xanthelasma palpebrarum) together with premature cardiovascular diseases (pCVD)1." },
    { pmid := 41426758, year := 2025, kind := .observational, polarity := .supports, note := "The pathogenesis of tuberous xanthomas is associated with the deposition of LDL cholesterol in macrophages within the dermis and subcutaneous tissue, leading to the accumulation of foam cells [5]." }
  ]

-- st_cnsSterolDepositionAndWhiteMatterInjury_delayedSomatosensoryCentralConductionTime: no sound quote, no statement.

-- st_cholestanolAndBileAlcoholAccumulation_elevatedCSFCholestanolConcentration: no sound quote, no statement.

def st_chenodeoxycholicAcidDeficiencyAndDisinhibitedBileAcidPrecursorSynthesis_elevatedCirculatingBileAlcoholConcentration : Statement where
  id := "st_chenodeoxycholicAcidDeficiencyAndDisinhibitedBileAcidPrecursorSynthesis_elevatedCirculatingBileAlcoholConcentration"
  text := "chenodeoxycholic acid deficiency and disinhibited bile acid precursor synthesis raises elevated circulating bile alcohol concentration"
  claim := .effect s_chenodeoxycholicAcidDeficiencyAndDisinhibitedBileAcidPrecursorSynthesis .pos (.phenotype p_elevatedCirculatingBileAlcoholConcentration)
  evidence := [
    { pmid := 32825239, year := 2020, kind := .review, polarity := .supports, note := "The mutated gene leads to a reduction in the formation of CDCA and an upregulation of cholesterol 7α-hydroxylase, elevating levels of 7α-hydroxy-4-cholesten-3-one and subsequently serum and urine levels of cholestanol and bile alcohol." },
    { pmid := 33977023, year := 2021, kind := .observational, polarity := .supports, note := "When activity of sterol 27‐hydroxylase is deficient, it's major substrate, 5β‐cholestane‐3α,7α,12α‐triol, accumulates in the liver and is metabolized by alternative pathways that result in elevated levels of C27 bile alcohols, detectable predominantly as bile tetrol glucuronides in plasma and bile pentol glucuronides in urine." }
  ]

def st_chenodeoxycholicAcidDeficiencyAndDisinhibitedBileAcidPrecursorSynthesis_elevatedUrinaryBileAlcoholLevel : Statement where
  id := "st_chenodeoxycholicAcidDeficiencyAndDisinhibitedBileAcidPrecursorSynthesis_elevatedUrinaryBileAlcoholLevel"
  text := "chenodeoxycholic acid deficiency and disinhibited bile acid precursor synthesis raises elevated urinary bile alcohol level"
  claim := .effect s_chenodeoxycholicAcidDeficiencyAndDisinhibitedBileAcidPrecursorSynthesis .pos (.phenotype p_elevatedUrinaryBileAlcoholLevel)
  evidence := [
    { pmid := 28839426, year := 2017, kind := .review, polarity := .supports, note := "In these patients the 25-hydroxylated C27-bile alcohols are abundantly excreted in the urine and other biological materials, the accumulation of these metabolites is due to the incomplete oxidation of the cholesterol side-chain[82]." },
    { pmid := 31990370, year := 2020, kind := .observational, polarity := .supports, note := "This reduced negative feedback leads to increased cholestanol and bile alcohol production and accumulation, which can be measured in blood (red tube in figure) and urine (yellow tube in figure), respectively." },
    { pmid := 32766184, year := 2020, kind := .observational, polarity := .supports, note := "The synthesis of primary bile acids cholic acid (CA) and chenodeoxycholic acid (CDCA) is impaired: as a result, the normal feedback inhibition of 7α-hydroxylase is disrupted with consequent production of toxic metabolites (mainly cholestanol) and bile alcohol glucuronides, detectable, respectively, in plasma and urines (Figure 1)." },
    { pmid := 32825239, year := 2020, kind := .review, polarity := .supports, note := "The mutated gene leads to a reduction in the formation of CDCA and an upregulation of cholesterol 7α-hydroxylase, elevating levels of 7α-hydroxy-4-cholesten-3-one and subsequently serum and urine levels of cholestanol and bile alcohol." },
    { pmid := 33977023, year := 2021, kind := .observational, polarity := .supports, note := "When activity of sterol 27‐hydroxylase is deficient, it's major substrate, 5β‐cholestane‐3α,7α,12α‐triol, accumulates in the liver and is metabolized by alternative pathways that result in elevated levels of C27 bile alcohols, detectable predominantly as bile tetrol glucuronides in plasma and bile pentol glucuronides in urine." }
  ]

def st_cholestanolAndBileAlcoholAccumulation_xanthomatosis : Statement where
  id := "st_cholestanolAndBileAlcoholAccumulation_xanthomatosis"
  text := "cholestanol and bile alcohol accumulation raises xanthomatosis"
  claim := .effect s_cholestanolAndBileAlcoholAccumulation .pos (.phenotype p_xanthomatosis)
  evidence := [
    { pmid := 29434128, year := 2018, kind := .observational, polarity := .supports, note := "The leading hypothesis is that accumulation of cholestanol and cholesterol in the plasma membrane induces apoptosis of the neurons, and accumulation in other tissues causes xanthomas, juvenile-onset atherosclerosis and cataracts (12, 13)." },
    { pmid := 34485606, year := 2021, kind := .mechanistic, polarity := .supports, note := "Disruption of the bile acid biosynthesis pathway and accumulation of toxic precursors such as cholestanol cause chronic diarrhea, bilateral juvenile cataracts, tissue deposition of cholestanol and cholesterol (xanthomas), and progressive motor/neuropsychiatric alterations." },
    { pmid := 41324091, year := 2025, kind := .review, polarity := .supports, note := "However, due to reduced CDCA, formation of cholestanol is increased and it deposits in multiple tissues, including eye lenses, tendons, and brain, leading to disease manifestations such as cataract, xanthomas, and progressive neurological dysfunction, including peripheral neuropathy, cognitive impairment, and cerebellar ataxia [1, 2]." }
  ]

end BioLean.Diseases.CerebrotendinousXanthomatosis
