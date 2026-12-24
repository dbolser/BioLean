import BioLean
import BioLean.Lib.Diseases.NeurofibromatosisType1.SymptomEntities

/-! Rendered by `scripts/evidence/link_evidence.py` from `data/evidence/neurofibromatosis_type_1/symptoms/marks.tsv`. Do not edit by hand.
Only quotes the checker marked sound are used; each note is the quote, found word for word in
the cited paper. No person has checked these marks. -/

namespace BioLean.Diseases.NeurofibromatosisType1

-- st_osteoblastOsteoclastRemodelingDefect_pectusExcavatum: no sound quote, no statement.

def st_melanocytePigmentationProgramActivation_cafeAuLaitSpot : Statement where
  id := "st_melanocytePigmentationProgramActivation_cafeAuLaitSpot"
  text := "melanocyte pigmentation program activation raises cafe-au-lait spot"
  claim := .effect s_melanocytePigmentationProgramActivation .pos (.phenotype p_cafeAuLaitSpot)
  evidence := [
    { pmid := 39355740, year := 2024, kind := .inVitro, polarity := .supports, note := "Conclusions Melanocyte proliferation and migration leading to CALMs in NF1 arises from biallelic NF1 loss, resulting in RAS/MAPK pathway activation, and reduced expression of the tumour suppressor PEDF." }
  ]

-- st_melanocytePigmentationProgramActivation_axillaryAndInguinalFreckling: no sound quote, no statement.

def st_neurodevelopmentalGABAergicPlasticityDefect_intellectualDisability : Statement where
  id := "st_neurodevelopmentalGABAergicPlasticityDefect_intellectualDisability"
  text := "neurodevelopmental gabaergic plasticity defect raises intellectual disability"
  claim := .effect s_neurodevelopmentalGABAergicPlasticityDefect .pos (.phenotype p_intellectualDisability)
  evidence := [
    { pmid := 28213670, year := 2017, kind := .review, polarity := .supports, note := "Many studies have indicated that dysfunction of synapse formation, shape or density and synaptic plasticity cause intellectual disability and neuropsychiatric disorders (reviewed by Pittenger 2013; Srivastava and Schwartz 2014)." }
  ]

-- st_neurodevelopmentalGABAergicPlasticityDefect_hypotonia: no sound quote, no statement.

-- st_neurodevelopmentalGABAergicPlasticityDefect_mildIntellectualDisability: no sound quote, no statement.

-- st_neurodevelopmentalGABAergicPlasticityDefect_globalDevelopmentalDelay: no sound quote, no statement.

-- st_melanocytePigmentationProgramActivation_freckling: no sound quote, no statement.

def st_neurodevelopmentalGABAergicPlasticityDefect_memoryImpairment : Statement where
  id := "st_neurodevelopmentalGABAergicPlasticityDefect_memoryImpairment"
  text := "neurodevelopmental gabaergic plasticity defect raises memory impairment"
  claim := .effect s_neurodevelopmentalGABAergicPlasticityDefect .pos (.phenotype p_memoryImpairment)
  evidence := [
    { pmid := 39340758, year := 2025, kind := .observational, polarity := .supports, note := "The preclinical results all converge onto the same neurophysiological mechanism that links learning and memory deficits in Nf1 mice with decreased plasticity that originates from an increased firing of inhibitory interneurons." }
  ]

def st_osteoblastOsteoclastRemodelingDefect_skeletalDysplasia : Statement where
  id := "st_osteoblastOsteoclastRemodelingDefect_skeletalDysplasia"
  text := "osteoblast-osteoclast remodeling defect raises skeletal dysplasia"
  claim := .effect s_osteoblastOsteoclastRemodelingDefect .pos (.phenotype p_skeletalDysplasia)
  evidence := [
    { pmid := 24465906, year := 2014, kind := .mechanistic, polarity := .supports, note := "Skeletal dysplasia in Nf1Prx1 mice is primarily caused by decreased proliferation and premature hypertrophy of the growth plate chondrocytes and secondly by increased osteoblast proliferation and impaired differentiation [11]." }
  ]

def st_osteoblastOsteoclastRemodelingDefect_recurrentFractures : Statement where
  id := "st_osteoblastOsteoclastRemodelingDefect_recurrentFractures"
  text := "osteoblast-osteoclast remodeling defect raises recurrent fractures"
  claim := .effect s_osteoblastOsteoclastRemodelingDefect .pos (.phenotype p_recurrentFractures)
  evidence := [
    { pmid := 26822862, year := 2016, kind := .other, polarity := .supports, note := "It is also known that a pathogenic Nf1 mutation results in increased osteoclastic activity32, leading to an imbalanced bone remodelling process and consequently to fracture reoccurrence." }
  ]

-- st_osteoblastOsteoclastRemodelingDefect_genuValgum: no sound quote, no statement.

-- st_osteoblastOsteoclastRemodelingDefect_slenderLongBone: no sound quote, no statement.

-- st_schwannCellNeurofibromaInitiation_symmetricSpinalNerveRootNeurofibromas: no sound quote, no statement.

-- st_mastCellRichNeurofibromaMicroenvironment_symmetricSpinalNerveRootNeurofibromas: no sound quote, no statement.

-- st_melanocytePigmentationProgramActivation_fewCafeAuLaitSpots: no sound quote, no statement.

-- st_melanocytePigmentationProgramActivation_generalizedHyperpigmentation: no sound quote, no statement.

def st_glialProgenitorHyperproliferation_astrocytoma : Statement where
  id := "st_glialProgenitorHyperproliferation_astrocytoma"
  text := "glial progenitor hyperproliferation raises astrocytoma"
  claim := .effect s_glialProgenitorHyperproliferation .pos (.phenotype p_astrocytoma)
  evidence := [
    { pmid := 17979879, year := 2007, kind := .review, polarity := .supports, note := "In this matter, it has been observed that the inactivation both of p53 and neurofibromatosis type 1 (NF1), which is a tumour suppressor gene that is involved in negative regulation of Ras pathway, may co-operate to induce the development of malignant astrocytomas from early pre-symptomatic lesions within sub-ventricular zone containing NSCs in animal model in vivo [185]." },
    { pmid := 23222849, year := 2013, kind := .observational, polarity := .supports, note := "Collectively, these studies have revealed that the unique pattern of low-grade astrocytoma development (predominantly in the optic pathway/brainstem of children) reflects the coupling of at least two requirements: (1) Nf1 loss in specific neuroglial progenitor cells (third ventricle or brainstem) during a defined temporal window (embryonic development) (Lee et al. 2010, 2012) and (2) a supportive local microenvironment composed of critical molecular signals (Warrington et al. 2007, 2010) and non-neoplastic cell types (Daginakatte and Gutmann 2007; Daginakatte et al. 2008)." }
  ]

-- st_opticGliomaMTORDependentMaintenance_glioma: no sound quote, no statement.

def st_glialProgenitorHyperproliferation_glioma : Statement where
  id := "st_glialProgenitorHyperproliferation_glioma"
  text := "glial progenitor hyperproliferation raises glioma"
  claim := .effect s_glialProgenitorHyperproliferation .pos (.phenotype p_glioma)
  evidence := [
    { pmid := 38308315, year := 2024, kind := .mechanistic, polarity := .supports, note := "Nf1OPG mice harbor a germline Nf1 gene mutation (neomycin targeted disruption of exon 31) and Cre-mediated Nf1 loss in neuroglial progenitor cells at E16.5, which results in a well-defined temporal and spatial pattern of gliomagenesis [19, 55]." },
    { pmid := 38816530, year := 2024, kind := .mechanistic, polarity := .supports, note := "In another example of dysregulated oligodendroglial precursor proliferation leading to disease, OPCs can serve as a cell of origin for both low- and high-grade gliomas11–14." }
  ]

def st_schwannCellNeurofibromaInitiation_spinalNeurofibroma : Statement where
  id := "st_schwannCellNeurofibromaInitiation_spinalNeurofibroma"
  text := "schwann cell neurofibroma initiation raises spinal neurofibroma"
  claim := .effect s_schwannCellNeurofibromaInitiation .pos (.phenotype p_spinalNeurofibroma)
  evidence := [
    { pmid := 41680443, year := 2026, kind := .mechanistic, polarity := .supports, note := "Current models include mice with tissue-specific Nf1 ablation using Cre recombinase under a Schwann cell promoter (e.g., Krox-20, Dhh, Plp1, Hoxb7, Postn, Sox10), leading to para-spinal neurofibroma with high penetrance within 4–12 months3–8." }
  ]

-- st_mastCellRichNeurofibromaMicroenvironment_spinalNeurofibroma: no sound quote, no statement.

-- st_osteoblastOsteoclastRemodelingDefect_boneCyst: no sound quote, no statement.

-- st_neurodevelopmentalGABAergicPlasticityDefect_neurodevelopmentalDelay: no sound quote, no statement.

-- st_melanocytePigmentationProgramActivation_inguinalFreckling: no sound quote, no statement.

-- st_schwannCellNeurofibromaInitiation_subcutaneousNeurofibroma: no sound quote, no statement.

-- st_mastCellRichNeurofibromaMicroenvironment_subcutaneousNeurofibroma: no sound quote, no statement.

-- st_osteoblastOsteoclastRemodelingDefect_sphenoidWingDysplasia: no sound quote, no statement.

def st_opticPathwayGlioma_abnormalityOfVision : Statement where
  id := "st_opticPathwayGlioma_abnormalityOfVision"
  text := "optic nerve glioma raises abnormality of vision"
  claim := .effect p_opticPathwayGlioma .pos (.phenotype p_abnormalityOfVision)
  evidence := [
    { pmid := 27923908, year := 2017, kind := .mechanistic, polarity := .supports, note := "In children with NF1, optical coherence tomography (OCT) is often used to monitor visual dysfunction secondary to OPG (Fisher et al., 2012)." },
    { pmid := 38804352, year := 2024, kind := .review, polarity := .supports, note := "OPGs can occur anywhere along the optic pathway, from the optic nerve to the optic chiasm, and they can cause visual disturbances that can be either anatomical (strabismus-eye misalignment) or functional (by decreasing the visual field or visual acuity) [17]." },
    { pmid := 40331046, year := 2025, kind := .review, polarity := .supports, note := "One of the most common brain tumors in NF1 patients is optic pathway gliomas, which are slow-growing pilocytic astrocytomas that can involve the optic nerves, chiasm, or tracts, often leading to vision problems [3, 18]." },
    { pmid := 41971934, year := 2026, kind := .observational, polarity := .supports, note := "Annual clinical screening for common NF1-related conditions is recommended to prevent complications such as vision problems due to OPG or stroke from vascular abnormalities (3,5,7)." }
  ]

def st_opticPathwayGlioma_proptosis : Statement where
  id := "st_opticPathwayGlioma_proptosis"
  text := "optic nerve glioma raises proptosis"
  claim := .effect p_opticPathwayGlioma .pos (.phenotype p_proptosis)
  evidence := [
    { pmid := 27257370, year := 2016, kind := .review, polarity := .supports, note := "Optic nerve glioma may cause strabismus and proptosis, and palpebral neurofibroma may reach considerable size and occasionally show malignant transformation." },
    { pmid := 32014052, year := 2020, kind := .review, polarity := .supports, note := "OPG can cause a rapid onset of proptosis associated with moderate-to-severe visual loss in the affected eye; or to abnormal ophthalmological examinations without any visual symptoms [123, 127, 129].." },
    { pmid := 34566848, year := 2021, kind := .review, polarity := .supports, note := "The majority of OPG patients suffer in childhood, younger than 7 years of age, and this lesion, localized within the optic pathway or brainstem, can result in unilateral proptosis, visual acuity loss, or field defects (100)." },
    { pmid := 34909339, year := 2021, kind := .observational, polarity := .supports, note := "LGOPGs can be asymptomatic or unprogressive; over time, however, it can lead to eye proptosis, vision loss, and precocious puberty in about 50% of pediatric patients with females affected three to five times more than males [8]." },
    { pmid := 35791167, year := 2022, kind := .observational, polarity := .supports, note := "Ocular manifestations include iris Lisch nodules (do not interfere with vision), and optic nerve gliomas (causing vision loss and proptosis).[1]" },
    { pmid := 37465080, year := 2023, kind := .review, polarity := .supports, note := "However, due to their location within the optic pathway, ~20-30% of those harboring NF1-OPGs will experience symptoms, including progressive vision loss, proptosis, diplopia, and precocious puberty." },
    { pmid := 40274012, year := 2025, kind := .review, polarity := .supports, note := "Symptomatically, optic pathway gliomas can cause proptosis and vision loss if located along the optic nerve." },
    { pmid := 41069021, year := 2026, kind := .observational, polarity := .supports, note := "Exophthalmos is frequently caused by an intraorbital mass formed by plexiform neurofibroma or glioma." }
  ]

def st_plexiformNeurofibromas_proptosis : Statement where
  id := "st_plexiformNeurofibromas_proptosis"
  text := "plexiform neurofibroma raises proptosis"
  claim := .effect p_plexiformNeurofibromas .pos (.phenotype p_proptosis)
  evidence := [
    { pmid := 40551856, year := 2025, kind := .observational, polarity := .supports, note := "PN represent a less common manifestation of NF1 and can cause ptosis, strabismus, proptosis, and decreased vision [6, 7]." },
    { pmid := 41069021, year := 2026, kind := .observational, polarity := .supports, note := "Exophthalmos is frequently caused by an intraorbital mass formed by plexiform neurofibroma or glioma." },
    { pmid := 42491403, year := 2026, kind := .review, polarity := .supports, note := "Upper eyelid plexiform neurofibromas are an important manifestation of NF1 and can lead to facial disfigurement, ptosis, visual obstruction, and even proptosis and compressive optic neuropathy in severe cases." }
  ]

def st_spinalNeurofibroma_paraparesis : Statement where
  id := "st_spinalNeurofibroma_paraparesis"
  text := "spinal neurofibroma raises paraparesis"
  claim := .effect p_spinalNeurofibroma .pos (.phenotype p_paraparesis)
  evidence := [
    { pmid := 15080963, year := 2004, kind := .observational, polarity := .supports, note := "Paraparesis was due to an intraspinal neurofibroma causing cord compression at the cervicodorsal junction." },
    { pmid := 22939192, year := 2012, kind := .observational, polarity := .supports, note := "To the best of our knowledge, rapid paraparesis caused by a spinal neurofibroma has never been reported in a peripartum setting." }
  ]

def st_spinalNeurofibroma_paresthesia : Statement where
  id := "st_spinalNeurofibroma_paresthesia"
  text := "spinal neurofibroma raises paresthesia"
  claim := .effect p_spinalNeurofibroma .pos (.phenotype p_paresthesia)
  evidence := [
    { pmid := 28867317, year := 2017, kind := .observational, polarity := .supports, note := "The majority of NF1-associated spine neurofibromas are asymptomatic; however, a minority of patients will experience neurologic symptoms that can range from mild paresthesia, radiculopathy, myelopathy, and focal weakness to quadriplegia in extreme cases." }
  ]

def st_spinalNeurofibroma_lowerLimbMuscleWeakness : Statement where
  id := "st_spinalNeurofibroma_lowerLimbMuscleWeakness"
  text := "spinal neurofibroma raises lower limb muscle weakness"
  claim := .effect p_spinalNeurofibroma .pos (.phenotype p_lowerLimbMuscleWeakness)
  evidence := [
    { pmid := 35140902, year := 2022, kind := .observational, polarity := .supports, note := "In addition to deformity affecting appearance and movement, symptoms such as pain, lower extremity numbness, lower extremity weakness, and urinary disturbance cauda equina compression are also the reasons why patients are seen, often because of a deformed spine or a paravertebral neurofibroma compressing the spinal canal and nerve roots inward [6]." }
  ]

def st_contiguousGeneDeletionAt17q112_tallStature : Statement where
  id := "st_contiguousGeneDeletionAt17q112_tallStature"
  text := "contiguous-gene deletion at 17q11.2 raises tall stature"
  claim := .effect v_contiguousGeneDeletionAt17q112 .pos (.phenotype p_tallStature)
  evidence := [
    { pmid := 17632510, year := 2007, kind := .observational, polarity := .supports, note := "17q11 microdeletions that encompass NF1 cause 5%-10% of cases of neurofibromatosis type 1, and individuals with microdeletions are typically taller than individuals with intragenic NF1 mutations, suggesting that deletion of a neighboring gene might promote human growth." },
    { pmid := 28213670, year := 2017, kind := .review, polarity := .supports, note := "Since intragenic NF1 mutations lead to shorter height, and total loss of the NF1 gene plus flanking genes often results in tall-for-age stature, it may be concluded that haploinsufficiency of a gene or genes co-deleted in patients with NF1 microdeletions causes this overgrowth phenotype (Mautner et al. 2010)." },
    { pmid := 34566848, year := 2021, kind := .review, polarity := .supports, note := "In addition, both loss-of-function mutations of ring finger protein 135 (RNF135) and microdeletion of NF1-REPa to REPb including RNF135 contribute to an overgrowth syndrome including tall stature, macrocephaly, dysmorphic features, and variable additional features in NF1 patients (38)." }
  ]

-- st_contiguousGeneDeletionAt17q112_largeHands: no sound quote, no statement.

-- st_contiguousGeneDeletionAt17q112_jointHypermobility: no sound quote, no statement.

def st_contiguousGeneDeletionAt17q112_overgrowth : Statement where
  id := "st_contiguousGeneDeletionAt17q112_overgrowth"
  text := "contiguous-gene deletion at 17q11.2 raises overgrowth"
  claim := .effect v_contiguousGeneDeletionAt17q112 .pos (.phenotype p_overgrowth)
  evidence := [
    { pmid := 28213670, year := 2017, kind := .review, polarity := .supports, note := "Since intragenic NF1 mutations lead to shorter height, and total loss of the NF1 gene plus flanking genes often results in tall-for-age stature, it may be concluded that haploinsufficiency of a gene or genes co-deleted in patients with NF1 microdeletions causes this overgrowth phenotype (Mautner et al. 2010)." },
    { pmid := 34535841, year := 2021, kind := .review, polarity := .supports, note := "Thus, the loss of SUZ12 is likely to contribute significantly to the facial dysmorphic features, overgrowth, severe global developmental delay and the cognitive disabilities which are frequently noted in patients with type-1 NF1 deletions or other types of NF1 microdeletion that encompass the suppressor of zeste (SUZ12) gene." },
    { pmid := 34681033, year := 2021, kind := .review, polarity := .supports, note := "Thus, it may be inferred that the heterozygous loss of SUZ12 resulting in SUZ12 haploinsufficiency is likely to contribute to the overgrowth phenotype observed in patients with type 1 NF1 microdeletions." },
    { pmid := 38448973, year := 2024, kind := .observational, polarity := .supports, note := "Altogether, SUZ12 haploinsufficiency can more certainly be at least in part responsible for the learning disabilities and the overgrowth phenotype observed in some NF1-deleted patients." }
  ]

def st_contiguousGeneDeletionAt17q112_abnormalFacialShape : Statement where
  id := "st_contiguousGeneDeletionAt17q112_abnormalFacialShape"
  text := "contiguous-gene deletion at 17q11.2 raises abnormal facial shape"
  claim := .effect v_contiguousGeneDeletionAt17q112 .pos (.phenotype p_abnormalFacialShape)
  evidence := [
    { pmid := 28213670, year := 2017, kind := .review, polarity := .supports, note := "A dysmorphic facial appearance is the most commonly observed feature in patients with NF1 microdeletions (Table 1) and is probably caused by haploinsufficiency for a gene or genes located within the deletion interval." },
    { pmid := 34535841, year := 2021, kind := .review, polarity := .supports, note := "Thus, the loss of SUZ12 is likely to contribute significantly to the facial dysmorphic features, overgrowth, severe global developmental delay and the cognitive disabilities which are frequently noted in patients with type-1 NF1 deletions or other types of NF1 microdeletion that encompass the suppressor of zeste (SUZ12) gene." },
    { pmid := 34681033, year := 2021, kind := .observational, polarity := .supports, note := "Hemizygosity of SUZ12 is likely to contribute to the facial dysmorphic features of patients with type 1 NF1 deletions." }
  ]

def st_contiguousGeneDeletionAt17q112_macrocephaly : Statement where
  id := "st_contiguousGeneDeletionAt17q112_macrocephaly"
  text := "contiguous-gene deletion at 17q11.2 raises macrocephaly"
  claim := .effect v_contiguousGeneDeletionAt17q112 .pos (.phenotype p_macrocephaly)
  evidence := [
    { pmid := 34566848, year := 2021, kind := .review, polarity := .supports, note := "In addition, both loss-of-function mutations of ring finger protein 135 (RNF135) and microdeletion of NF1-REPa to REPb including RNF135 contribute to an overgrowth syndrome including tall stature, macrocephaly, dysmorphic features, and variable additional features in NF1 patients (38)." }
  ]

def st_rasMAPKPathwayHyperactivation_pheochromocytoma : Statement where
  id := "st_rasMAPKPathwayHyperactivation_pheochromocytoma"
  text := "ras-mapk pathway hyperactivation raises pheochromocytoma"
  claim := .effect s_rasMAPKPathwayHyperactivation .pos (.phenotype p_pheochromocytoma)
  evidence := [
    { pmid := 40741550, year := 2025, kind := .observational, polarity := .supports, note := "In the context of pheochromocytoma, tumor development is believed to result from biallelic inactivation of the NF1 gene in chromaffin cells, leading to unchecked Ras/MAPK pathway activation and cellular proliferation." }
  ]

def st_plexiformNeurofibromas_hearingImpairment : Statement where
  id := "st_plexiformNeurofibromas_hearingImpairment"
  text := "plexiform neurofibroma raises hearing impairment"
  claim := .effect p_plexiformNeurofibromas .pos (.phenotype p_hearingImpairment)
  evidence := [
    { pmid := 39720298, year := 2025, kind := .observational, polarity := .supports, note := "Symptoms vary based on PN location, including impairments in vision or hearing, airway obstruction, speech and swallowing difficulties, motor dysfunction, gastrointestinal or bladder issues, deformities, as well as common symptoms such as pain and reduced mobility (11)." },
    { pmid := 41645458, year := 2026, kind := .review, polarity := .supports, note := "Common complications include disfigurement, pain, motor dysfunction, visual or hearing impairments, airway obstruction, speech and swallowing difficulties, bowel or bladder dysfunction, and, rarely, hemorrhages.4,39,48,49 Tumors involving the abdominopelvic region, brachial plexus, or lumbosacral plexus pose particularly high morbidity risk due to their proximity to critical anatomical structures.7,46 In the NCI Natural History study, 88% of patients experienced at least 1 PN-related morbidity, often emerging early in life and typically requiring intervention.40 The most common baseline findings were pain (51%), the need for PN-related surgery (44%), and motor dysfunction (27%).40 Over time, more than 52% (30 of 57) of PNs exhibited an increase in associated functional morbidities between baseline and maximum PN volume assessment.40 Importantly, the study population had higher tumor and overall disease burden compared to the general NF1 population.40 Larger tumors are generally associated with more severe functional impairments, although smaller tumors can still cause significant morbidity depending on location.40 Symptomatic PNs and their associated morbidities tend to worsen over time if untreated." }
  ]

def st_nf1TumorSuppressorLoss_nf1Vasculopathy : Statement where
  id := "st_nf1TumorSuppressorLoss_nf1Vasculopathy"
  text := "regulation of Ras protein signal transduction lowers nf1 vasculopathy"
  claim := .effect s_nf1TumorSuppressorLoss .neg (.phenotype p_nf1Vasculopathy)
  evidence := [
    { pmid := 24952383, year := 2014, kind := .observational, polarity := .supports, note := "Based on microscopic evaluation of the affected vessels, it has been proposed that the vasculopathy of NF-1 patients results from abnormal neurofibromin function that leads to excessive proliferation of vascular smooth muscle cells during normal maintenance of the vessel." },
    { pmid := 26180607, year := 2015, kind := .review, polarity := .supports, note := "The loss of NF1 can evoke inappropriate proliferation of vascular endothelial cells and smooth muscle cells leading to vascular wall thickening and stenosis." },
    { pmid := 30214218, year := 2018, kind := .observational, polarity := .supports, note := "Vascular abnormalities that can occur in NF1 patients are stenosis, aneurysms, and arteriovenous malformations due to cellular proliferation, degeneration, healing, and smooth-muscle loss and fibrosis caused by deficiency in neurofibromin with proliferation of the vessel wall." },
    { pmid := 32683805, year := 2021, kind := .review, polarity := .supports, note := "The pathogenesis of NF1-related vasculopathy is poorly understood; however, impaired neurofibromin expression in vascular endothelial cells is likely to result in abnormal vascular proliferation and growth [29]." },
    { pmid := 34934133, year := 2021, kind := .mechanistic, polarity := .supports, note := "Loss of neurofibromin enhances neutrophil and macrophage function and induces robust neointima formation, but the individual contributions of these differentiated myeloid cells to arterial stenosis in NF1 is poorly understood." },
    { pmid := 36127977, year := 2022, kind := .review, polarity := .supports, note := "Neurofibromatosis type 1, an autosomal dominant disorder, results in the stenosis of the vertebral artery due to the altered function of neurofibromin." },
    { pmid := 36239750, year := 2022, kind := .observational, polarity := .supports, note := "The vasculopathy mechanisms in NF1 are not well known, but probably the defect in neurofibromin production causes proliferation of smooth muscle cells and consequent hyperplasia of the intima of the vessel and occlusion of the lumen." },
    { pmid := 36831560, year := 2023, kind := .review, polarity := .supports, note := "The loss of neurofibromin by some means underlies NF1 vasculopathy, which can affect any blood vessel and district." },
    { pmid := 36980803, year := 2023, kind := .observational, polarity := .supports, note := "It has been shown that the loss of neurofibromin in human endothelial cells increases migration and proliferation in response to growth factors via hyperactivation of the Ras pathway, which could contribute to the development of arterial stenosis (narrowing of the arteries) and other vascular pathologies [29]." },
    { pmid := 37345107, year := 2023, kind := .review, polarity := .supports, note := "The loss of neurofibromin in vascular smooth muscle cells leads to the neointimal proliferation of smooth muscle and subsequent vasculopathy [66]." },
    { pmid := 38131619, year := 2024, kind := .observational, polarity := .supports, note := "Loss of neurofibromin expression by these cells is believed to be responsible for the development of NF1‐related vasculopathy (Norton et al., 1995)." },
    { pmid := 38316674, year := 2024, kind := .observational, polarity := .supports, note := "The main hypothesis is that the loss of neurofibromin, the protein encoded by the NF1 gene, in vascular endothelial cells may be responsible for the excessive proliferation of vascular smooth muscle cells causing stenosis of the carotid arteries [7, 5]." },
    { pmid := 38680880, year := 2024, kind := .review, polarity := .supports, note := "Instead, the loss of neurofibromin 1, the protein encoded by the NF1 gene, is likely responsible for the excessive proliferation of vascular smooth muscle cells, eventually causing arterial stenosis (i).75 Furthermore, it has been suggested that Selumetinib, a drug used for treating severe NF1-related tumors, may interfere with cerebral neovascularization in patients with MMS requiring surgical revascularization.76 In terms of surgical management, there has been indication that patients with a positive overall prognosis and initial cerebrovascular disease could benefit from prophylactic surgical revascularization to prevent cognitive impairment due to the progression of vasculopathy.77 Lastly, it has been found that the spatial coefficient of variation of arterial spin labeling cerebral blood flow (ASL-CoV) may contribute to predict surgical outcomes in pediatric MMS patients undergoing encephalo-duro-arterio-myo-synangiosis (EDAMS).78 These findings underscore the importance of understanding the unique challenges and considerations in managing NF1-associated cerebral vasculopathy." },
    { pmid := 41752873, year := 2026, kind := .review, polarity := .supports, note := "Thus, dysfunction of vascular smooth muscle cells due to neurofibromin deficiency may contribute to the development of vasculopathy." },
    { pmid := 41959909, year := 2026, kind := .observational, polarity := .supports, note := "Furthermore, the loss of neurofibromin, the protein product of the NF1 gene, in the endothelium causes these patients to develop vasculopathy over time (37–39)." }
  ]

def st_nf1Vasculopathy_hypertension : Statement where
  id := "st_nf1Vasculopathy_hypertension"
  text := "nf1 vasculopathy raises hypertension"
  claim := .effect p_nf1Vasculopathy .pos (.phenotype p_hypertension)
  evidence := [
    { pmid := 34988040, year := 2021, kind := .observational, polarity := .supports, note := "Hypertension is not rare in patients with NF-1 (with a prevalence of 16–19% in children), no matter whether it is the essential form or secondary to renal or aortic vasculopathy, or pheochromocytoma (6, 7)." },
    { pmid := 35677927, year := 2022, kind := .observational, polarity := .supports, note := "The incidence of hypertension in NF1 patients is approximately 16%, 2 , 3 and it is mostly caused by renal artery stenosis 4 , 5 and pheochromocytoma/paraganglioma 6 , 7 in children." },
    { pmid := 37562365, year := 2023, kind := .observational, polarity := .supports, note := "Renal vasculopathy is the primary cause of refractory renovascular hypertension in patients with NF-1, accounting for approximately 1% of patients [25, 26]." },
    { pmid := 38022201, year := 2023, kind := .observational, polarity := .supports, note := "Among patients with NF1, vascular involvement is uncommon, including renal artery stenosis resulting in secondary hypertension, vessel occlusion resulting in organ infarcts, aneurysms, and arteriovenous fistula resulting in spontaneous hemorrhage." },
    { pmid := 38131619, year := 2024, kind := .observational, polarity := .supports, note := "Secondary hypertension in patients with NF1 is frequent since NF1‐associated vasculopathy may manifest as a renal artery stenosis leading to renovascular hypertension (Ferner et al., 2007; Friedman et al., 2002)." },
    { pmid := 39659826, year := 2025, kind := .observational, polarity := .supports, note := "Neurofibromatosis type 1 (NF1) is a congenital vasculopathy that can affect the renal arteries, causing renovascular hypertension." },
    { pmid := 39799317, year := 2025, kind := .observational, polarity := .supports, note := "The incidence of hypertension in patients with NF1 is approximately 16%, and is mostly due to renal artery stenosis." },
    { pmid := 40301971, year := 2025, kind := .observational, polarity := .supports, note := "Background Renal artery stenosis due to neurofibromatosis type 1 is a known important source of secondary renovascular hypertension in pediatric patients." },
    { pmid := 40568288, year := 2025, kind := .observational, polarity := .supports, note := "Additionally, NF1 can cause vascular abnormalities, skeletal dysplasia (such as scoliosis and tibial dysplasia), cognitive impairment, and hypertension due to renal artery stenosis or pheochromocytomas [1]." },
    { pmid := 41752873, year := 2026, kind := .review, polarity := .supports, note := "The causes of arterial hypertension in these patients can include renal artery stenosis and, less commonly, underlying pheochromocytoma." },
    { pmid := 41975758, year := 2026, kind := .observational, polarity := .supports, note := "NF1 is a recognized cause of hypertension due to renal artery stenosis [1]." }
  ]

def st_glioma_ataxia : Statement where
  id := "st_glioma_ataxia"
  text := "glioma raises ataxia"
  claim := .effect p_glioma .pos (.phenotype p_ataxia)
  evidence := [
    { pmid := 38385109, year := 2024, kind := .review, polarity := .supports, note := "In detail, cerebellar PAs are generally characterised by symptoms due to loss of balance and coordination such as ataxia, dizziness and gait instability (7)." },
    { pmid := 41943761, year := 2026, kind := .observational, polarity := .supports, note := "The absence of a prior NF1 diagnosis and the predominance of symptoms attributable to the tumor's anatomical location (e.g., nausea, vomiting, ataxia, diplopia) may contribute to delayed recognition [1,4]. Importantly, the presence of glioma-related symptoms at diagnosis is recognized as an adverse prognostic factor associated with increased mortality [4]." }
  ]

def st_opticPathwayGlioma_headache : Statement where
  id := "st_opticPathwayGlioma_headache"
  text := "optic nerve glioma raises headache"
  claim := .effect p_opticPathwayGlioma .pos (.phenotype p_headache)
  evidence := [
    { pmid := 35545829, year := 2022, kind := .review, polarity := .supports, note := "Depending on their location, OPGs can result in a variety of symptoms and signs, including decreased visual acuity (VA), proptosis, strabismus, nystagmus, headaches, seizures, and precocious puberty." },
    { pmid := 39857730, year := 2025, kind := .observational, polarity := .supports, note := "OPGs are primarily low-grade pilocytic astrocytomas that can arise anywhere along the optic pathway, and lead to a range of clinical manifestations depending on the location of the tumor. Symptoms may include unilateral proptosis, decreased visual acuity, visual field defects, and, in rare cases, obstructive hydrocephalus with headache, nausea, and vomiting [37]." }
  ]

def st_glioma_aqueductalStenosis : Statement where
  id := "st_glioma_aqueductalStenosis"
  text := "glioma raises aqueductal stenosis"
  claim := .effect p_glioma .pos (.phenotype p_aqueductalStenosis)
  evidence := [
    { pmid := 31655505, year := 2019, kind := .observational, polarity := .supports, note := "3D-SPACE (T2W with variant FA mode) (A, B) and contrast-material enhanced MPRAGE (C–F) images of an NF-1 patient with optic pathway glioma (arrows) and aqueduct stenosis due to tectal glioma (dashed arrow)." },
    { pmid := 41703635, year := 2026, kind := .review, polarity := .supports, note := "Most are asymptomatic, however tectal gliomas may obstruct the aqueduct of Sylvius, leading to hydrocephalus [5, 27]." }
  ]

def st_nf1TumorSuppressorLoss_dopaminergicDeficit : Statement where
  id := "st_nf1TumorSuppressorLoss_dopaminergicDeficit"
  text := "regulation of Ras protein signal transduction lowers dopaminergic deficit"
  claim := .effect s_nf1TumorSuppressorLoss .neg (.phenotype p_dopaminergicDeficit)
  evidence := [
    { pmid := 26032208, year := 2015, kind := .review, polarity := .supports, note := "Decreased dopamine levels in the striatum have also been identified in a further Nf1+/- mouse model with bi-allelic NF1 inactivation in glia[46]." },
    { pmid := 28694877, year := 2017, kind := .review, polarity := .supports, note := "Consistent with this, NF1-deficient mice perform poorly on spatial and learning tasks that are dependent upon dopaminergic function, and neural progenitor cells from NF1 patients exhibit reduced dopamine levels [88]." },
    { pmid := 31915440, year := 2019, kind := .observational, polarity := .supports, note := "Recent studies suggest that neurofibromin deficiencies lead to reduced dopamine signaling, which might be responsible not only for impairments in learning and memory [9], but even more so for attention problems in NF1 [10]." },
    { pmid := 35188187, year := 2022, kind := .review, polarity := .supports, note := "NF1 mutation in both human and mouse neurons leads to reduced levels of the neurotransmitter, dopamine (Anastasaki et al., 2015; Brown et al., 2010a; Diggs-Andrews et al., 2013), and pharmacological elevation of dopamine (L-DOPA) reverses spatial learning and memory abnormalities exhibited by heterozygous Nf1-mutant mice (Diggs-Andrews et al., 2013)." },
    { pmid := 36037004, year := 2022, kind := .review, polarity := .supports, note := "At baseline, the frequency of spontaneous dopaminergic transients (Box 1) was lower in Nf1+/− mice." },
    { pmid := 40801272, year := 2026, kind := .mechanistic, polarity := .supports, note := "For example, several lines of evidence indicate that mutation of nf1 results in impaired dopamine signaling." }
  ]

def st_dopaminergicDeficit_attentionDeficitHyperactivityDisorder : Statement where
  id := "st_dopaminergicDeficit_attentionDeficitHyperactivityDisorder"
  text := "dopaminergic deficit raises attention deficit hyperactivity disorder"
  claim := .effect p_dopaminergicDeficit .pos (.phenotype p_attentionDeficitHyperactivityDisorder)
  evidence := [
    { pmid := 23762458, year := 2013, kind := .mechanistic, polarity := .supports, note := "Previously, we demonstrated that Nf1 OPG mice have mild spatial learning and memory impairments, as well as significant nonselective and selective attention deficits that result from reduced striatal dopamine levels [5]." },
    { pmid := 28262833, year := 2017, kind := .observational, polarity := .supports, note := "Several lines of evidence from animal models suggest that NF1 is associated with dysfunctional dopaminergic neural transmission16171819, likely leading to deficits in attentional selection processes and hyperkinetic symptoms161720." },
    { pmid := 31600280, year := 2019, kind := .mechanistic, polarity := .supports, note := "A conditional NF1 deletion in neuroglial progenitor cells (Nf1+/–GFAP conditional knockout mice) was originally developed to model optic pathway gliomas [63], but these mice also display attention and memory deficits that result from reduced striatal dopamine levels [42,64,65]." },
    { pmid := 31915440, year := 2019, kind := .observational, polarity := .supports, note := "Recent studies suggest that neurofibromin deficiencies lead to reduced dopamine signaling, which might be responsible not only for impairments in learning and memory [9], but even more so for attention problems in NF1 [10]." },
    { pmid := 35869419, year := 2022, kind := .mechanistic, polarity := .supports, note := "In specific types of Nf1 +/− mice, decreased exploratory and attentional behaviors were found to be a consequence of reduced striatal dopamine, and both the neurochemical and behavioral deficits were reversed by treatment with methylphenidate [8, 86]." },
    { pmid := 36037004, year := 2022, kind := .review, polarity := .supports, note := "These mice have defects in dopaminergic projections to the striatum, and defects in behavioral responses to novel objects and environmental stimuli – considered to be measures of attention in rodents (Fig. 3) (Brown et al., 2010a). Treatment of Nf1+/−GFAP CKO mice with methylphenidate or the dopamine precursor l-DOPA rescues the behavioral responses." },
    { pmid := 39407332, year := 2024, kind := .observational, polarity := .supports, note := "Animal model studies suggest that dopaminergic dysfunction in NF1 contributes to attentional deficits [38]." },
    { pmid := 40801272, year := 2026, kind := .mechanistic, polarity := .supports, note := "In addition, Nf1 mutant mice have reduced striatal dopamine and attention defects that are normalized by treatment with drugs that promote dopamine signaling (eg, methylphenidate) [89], and nf1 mutant Drosophila show hyperactivity at night due to impaired dopaminergic signaling that is rescued by treatment with methylphenidate [90]." }
  ]

end BioLean.Diseases.NeurofibromatosisType1
