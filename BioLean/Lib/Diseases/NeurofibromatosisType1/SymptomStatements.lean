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

-- st_neurodevelopmentalGABAergicPlasticityDefect_attentionDeficitHyperactivityDisorder: no sound quote, no statement.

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

end BioLean.Diseases.NeurofibromatosisType1
