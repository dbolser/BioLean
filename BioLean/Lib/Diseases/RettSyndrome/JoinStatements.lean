import BioLean
import BioLean.Lib.Diseases.RettSyndrome.JoinEntities

/-! Rendered by `scripts/evidence/link_evidence.py` from `data/evidence/rett_syndrome/joins/marks.tsv`. Do not edit by hand.
Only quotes the checker marked sound are used; each note is the quote, found word for word in
the cited paper. No person has checked these marks. -/

namespace BioLean.Diseases.RettSyndrome

def drug_trofinetide_reducedSynapseAndDendriticSpineDensity : Statement where
  id := "drug_trofinetide_reducedSynapseAndDendriticSpineDensity"
  text := "trofinetide lowers reduced synapse and dendritic spine density (reported to increase dendritic branching)"
  claim := .effect trofinetide .neg (.phenotype s_reducedSynapseAndDendriticSpineDensity)
  evidence := [
    { pmid := 37568516, year := 2023, kind := .review, polarity := .supports, note := "According to the sponsor (Acadia Pharmaceuticals and Neuren Pharmaceuticals), Trofinetide improves neuronal and synaptic functioning (synaptic plasticity signals) and morphology (increased branching of dendrites) [35,36,37,38]." }
  ]

def gene_MECP2_lossOfMeCP2EpigeneticRegulation : Statement where
  id := "gene_MECP2_lossOfMeCP2EpigeneticRegulation"
  text := "MECP2 lowers loss of MeCP2 epigenetic regulation (its normal product regulates chromatin and transcription by binding methylated DNA)"
  claim := .effect g_mecp2 .neg (.phenotype s_lossOfMeCP2EpigeneticRegulation)
  evidence := [
    { pmid := 10508514, year := 1999, kind := .observational, polarity := .supports, note := "MeCP2 selectively binds CpG dinucleotides in the mammalian genome and mediates transcriptional repression through interaction with histone deacetylase and the corepressor SIN3A (refs 12,13)." },
    { pmid := 29037228, year := 2017, kind := .review, polarity := .supports, note := "Indeed, in vitro, MeCP2 was found to repress transcription of reporter genes in a methyl-DNA-dependent manner through its association with Sin3a, a transcriptional repressor, and histone deacetylases (HDACs), which facilitate chromatin compaction [87–89]." },
    { pmid := 29445033, year := 2018, kind := .review, polarity := .supports, note := "A transcriptional repressor domain (TRD) occurs in amino acids 207–310, and contains the NCoR-interaction domain (NID), which facilitates binding of MeCP2 to the NCoR1/SMRT co-repressor complex [68–71]." },
    { pmid := 38719804, year := 2024, kind := .inVitro, polarity := .supports, note := "Experiments in cell lines and transgenic mice indicate that MeCP2 acts as a molecular 'bridge' between methylated DNA and the co-repressor complex NCoR to restrain expression of large numbers of neuronal genes16–18." },
    { pmid := 38879605, year := 2024, kind := .mechanistic, polarity := .supports, note := "Although MeCP2 is best known for binding CpG methylated DNA and influencing the expression of an adjacent gene, MeCP2 also binds coding and non-coding RNAs in the brain, including with high affinity to Rncr343, although the mechanism underlying the physical association of RNAs and MeCP2 remains poorly understood44,45." },
    { pmid := 39113793, year := 2024, kind := .mechanistic, polarity := .supports, note := "MeCP2 recruits the negative regulators HDAC2 and Sin3A to form a repressor complex that promotes the deacetylation of histone tails, leading to gene silencing 26." },
    { pmid := 39251501, year := 2024, kind := .review, polarity := .supports, note := "The complete roster of genes regulated by MECP2 is not completely evident, but this ability to regulate other genes is crucial in producing the neurodevelopmental abnormalities in RTT." },
    { pmid := 39511247, year := 2024, kind := .review, polarity := .supports, note := "MeCP2, the protein product of MECP2, is known to regulate gene expression and is highly expressed in the brain." },
    { pmid := 40048660, year := 2025, kind := .mechanistic, polarity := .supports, note := "SLC31A1 inhibition due to increased MeCP2-recognized methylating CpG islands of SLC31A1 in the promoter region restrains its transcription. Conversely, MeCP2 knockdown rescued SLC31A1 expression, resulting in contradictory effects." },
    { pmid := 40943197, year := 2025, kind := .review, polarity := .supports, note := "Second, MECP2 regulates gene expression by interacting with co-repressors such as histone deacetylases (HDACs), switch-independent 3A (SIN3A), nuclear receptor co-repressor (NCoR), and silencing mediator of retinoic acid and thyroid hormone receptor (SMRT) (Figure 2B) [42,43]." },
    { pmid := 41391149, year := 2025, kind := .review, polarity := .supports, note := "Methyl-CpG-binding protein 2 (MeCP2) is a broadly expressed epigenetic regulator known for its high-affinity binding to methylated DNA across the genome,1-3 mediating both transcriptional repression4,5 and activation.6" }
  ]

end BioLean.Diseases.RettSyndrome
