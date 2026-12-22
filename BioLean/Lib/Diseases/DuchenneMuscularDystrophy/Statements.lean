import BioLean
import BioLean.Lib.Diseases.DuchenneMuscularDystrophy

/-! Rendered by `scripts/evidence/link_evidence.py` from `data/evidence/duchenne_muscular_dystrophy/links/marks.tsv`. Do not edit by hand.
Only quotes the checker marked sound are used; each note is the quote, found word for word in
the cited paper. No person has checked these marks. -/

namespace BioLean.Diseases.DuchenneMuscularDystrophy

def st_dmdLossOfFunctionVariants_dystrophinDeficiency : Statement where
  id := "st_dmdLossOfFunctionVariants_dystrophinDeficiency"
  text := "dmd loss-of-function variants raises dystrophin deficiency"
  claim := .effect s_dmdLossOfFunctionVariants .pos (.phenotype s_dystrophinDeficiency)
  evidence := [
    { pmid := 22262036, year := 2012, kind := .review, polarity := .supports, note := "In a majority of cases of DMD the deletions disrupt the translational reading frame, abrogating expression of dystrophin protein." },
    { pmid := 26721684, year := 2016, kind := .mechanistic, polarity := .supports, note := "DMD mutations are often deletions of one or more exons in the dystrophin gene that disrupt the reading frame of the gene and lead to a complete loss of functional dystrophin expression." },
    { pmid := 26721686, year := 2016, kind := .mechanistic, polarity := .supports, note := "Duchenne muscular dystrophy (DMD) is a progressive muscle degenerative disease caused by point mutations, deletions, or duplications in the DMD gene that cause genetic frame-shift or loss of protein expression (1)." },
    { pmid := 29395989, year := 2018, kind := .review, polarity := .supports, note := "Duchenne muscular dystrophy (DMD) is a lethal X-linked recessive neuromuscular disorder caused by mutations in the dystrophin gene that result in absent or insufficient functional dystrophin, a cytoskeletal protein that enables the strength, stability, and functionality of myofibres." },
    { pmid := 33602943, year := 2021, kind := .review, polarity := .supports, note := "The disease is caused by mutations in DMD (encoding dystrophin) that abolish the production of dystrophin in muscle." },
    { pmid := 41341687, year := 2025, kind := .observational, polarity := .supports, note := "The reading-frame rule, proposed by Dr. Monaco and his colleagues,3 posits that exonic deletions or duplications in DMD gene disrupting the open reading frame are typically associated with the severe DMD phenotype, as they result in the formation of unstable dystrophin mRNA with a premature stop codon and, therefore, lead to the absence of dystrophin or production of extremely low levels of truncated and non-functional dystrophin." },
    { pmid := 42589580, year := 2026, kind := .inVitro, polarity := .supports, note := "Duchenne muscular dystrophy (DMD) is caused by mutations in the DMD gene that abolish dystrophin expression." },
    { pmid := 42706580, year := 2026, kind := .review, polarity := .supports, note := "Duchenne muscular dystrophy (DMD) is a severe X-linked neuromuscular disorder caused by mutations in the dystrophin gene that result in the absence of functional dystrophin, leading to progressive muscle degeneration, loss of ambulation, respiratory failure, cardiomyopathy, and premature mortality." },
    { pmid := 42784045, year := 2026, kind := .review, polarity := .supports, note := "Historically, the severe DMD phenotype versus the milder BMD phenotype was explained by quantitative dystrophin levels: out-of-frame mutations result in a complete absence of the protein, while in-frame mutations allow for partially functional, truncated dystrophin expression [5]." },
    { pmid := 43009840, year := 2026, kind := .observational, polarity := .supports, note := "Its clinical manifestations are similar to Duchenne muscular dystrophy (DMD), both stemming from a deficiency in dystrophin protein due to mutations in the DMD gene." },
    { pmid := 43091743, year := 2026, kind := .inVitro, polarity := .supports, note := "Out-of-frame mutations (i.e., mutations that disrupt the open reading frame) in the DMD gene generally prevent the production of functional dystrophin, whereas in-frame mutations may allow the synthesis of a shortened but partially functional protein." }
  ]

def st_dmdLossOfFunctionVariants_exonSkippingAmenableDMDPreMRNAProcessingVulnerability : Statement where
  id := "st_dmdLossOfFunctionVariants_exonSkippingAmenableDMDPreMRNAProcessingVulnerability"
  text := "dmd loss-of-function variants raises exon-skipping-amenable dmd pre-mrna processing vulnerability"
  claim := .effect s_dmdLossOfFunctionVariants .pos (.phenotype s_exonSkippingAmenableDMDPreMRNAProcessingVulnerability)
  evidence := [
    { pmid := 29752304, year := 2018, kind := .observational, polarity := .supports, note := "Clinical study 202 was an observational, open-label extension of the randomized, controlled study 201 assessing the safety and efficacy of eteplirsen in patients with DMD with a confirmed mutation in the DMD gene amenable to correction by skipping of exon 51." },
    { pmid := 33602943, year := 2021, kind := .review, polarity := .supports, note := "ASO-mediated exon skipping uses weekly systemic administration of ASO in boys with DMD who harbour eligible out-of-frame deletions to manipulate pre-mRNA by removing one exon adjacent to the deletion to generate an in-frame mutation." },
    { pmid := 42324661, year := 2026, kind := .review, polarity := .supports, note := "As a specific example of DMD, the deletion of exon 52 disrupts the reading frame, resulting in an out-of-frame mRNA sequence between exons 51 and 53 that prevents protein production (middle). To treat this, an ASO is used to induce exon 51 skipping, intentionally removing the additional exon to restore the reading frame between exons 50 and 53." },
    { pmid := 42745513, year := 2026, kind := .inVitro, polarity := .supports, note := "Targeting the SAS of exon 51 or exon 53 in a DMD Δ52 background aims to induce exon skipping, thereby restoring the open reading frame, in effect converting the severe DMD phenotype into a milder Becker muscular dystrophy (BMD)-like phenotype." }
  ]

def st_dmdLossOfFunctionVariants_cnsDystrophinIsoformDeficiency : Statement where
  id := "st_dmdLossOfFunctionVariants_cnsDystrophinIsoformDeficiency"
  text := "dmd loss-of-function variants raises cns dystrophin isoform deficiency"
  claim := .effect s_dmdLossOfFunctionVariants .pos (.phenotype s_cnsDystrophinIsoformDeficiency)
  evidence := [
    { pmid := 19194511, year := 2009, kind := .observational, polarity := .supports, note := "Splicing between promoter-specific first exons and exons 30, 45, 56, 63 generate respectively the dystrophin isoforms Dp260, Dp140, DP116, and Dp71. Mutations before exon 30 only affect full length dystrophin. In addition to it, the other isoforms are successively affected, as the mutation progresses after exon 29 towards the C terminus." },
    { pmid := 33602943, year := 2021, kind := .review, polarity := .supports, note := "As previously mentioned, mutations that prevent the production of muscle dystrophin also prevent the production of two other full-length and, depending on the location of the mutation, one or more shorter brain isoforms of dystrophin." },
    { pmid := 41002406, year := 2025, kind := .mechanistic, polarity := .supports, note := "Although the mutation in mdx5cv mice results in the absence of Dp427, while Dp140 is also involved in mdx52 mice, qPCR and BaseScope data still detect some Dmd mRNA expression of the respective missing isoforms." },
    { pmid := 41595432, year := 2025, kind := .observational, polarity := .supports, note := "Variants between exons 31 and 44 disrupt the isoform Dp260 (expressed predominantly in the retina [13]), those between exons 45 and 62 affect Dp140 (expressed at high levels in the brain during fetal development and adult kidneys [14,15]) and Dp116 (expressed in adult peripheral nerves [16]), and mutations occurring downstream of exon 63 affect all dystrophin gene products including isoform Dp71 (the most abundant isoform expressed in the brain, even from fetal life [17]) (Figure 1)." },
    { pmid := 40734375, year := 2026, kind := .review, polarity := .supports, note := "Depending on the location of the mutation, the number of dystrophins affected varies. Thus, a proximal mutation will affect only Dp427, and the more distal the mutation, the more it will also affect the shorter isoforms (Figure 1)." },
    { pmid := 42035144, year := 2026, kind := .mechanistic, polarity := .supports, note := "Depending on the location of the mutation, possibly other dystrophin isoforms, Dp260, Dp140 and Dp71 (the number indicating the molecular weight of the protein) are affected. These distinct dystrophins are produced by independent internal promoters (Fig. 1A). The further downstream the mutation is located on the DMD gene, the more dystrophins are lost." },
    { pmid := 42542656, year := 2026, kind := .review, polarity := .supports, note := "Brain comorbidities have been linked to the mutation sites along the gene, with severity and frequency of phenotypes being higher for patients carrying pathogenic variants located in the distal part of the DMD gene, leading to a cumulative loss of dystrophin isoforms.18,19" },
    { pmid := 42784045, year := 2026, kind := .review, polarity := .supports, note := "Consequently, neuropsychiatric disorders are most frequently associated with variants in the distal region of the DMD gene (beyond exon 45), which impair the expression of Dp140 and Dp71 [33]." },
    { pmid := 43145379, year := 2026, kind := .observational, polarity := .supports, note := "This association may be explained by the fact that mutations affecting the distal regions of the gene can disrupt dystrophin isoforms expressed in the brain, particularly the Dp140 isoform [7]." }
  ]

def st_exonSkippingAmenableDMDPreMRNAProcessingVulnerability_dmdASODirectedExonSkipping : Statement where
  id := "st_exonSkippingAmenableDMDPreMRNAProcessingVulnerability_dmdASODirectedExonSkipping"
  text := "exon-skipping-amenable dmd pre-mrna processing vulnerability raises dmd aso-directed exon skipping"
  claim := .effect s_exonSkippingAmenableDMDPreMRNAProcessingVulnerability .pos (.process s_dmdASODirectedExonSkipping)
  evidence := [
    { pmid := 26593421, year := 2016, kind := .review, polarity := .supports, note := "DMD mutations are often multiexon deletions that cause frameshifts, and a common deletion results in a frameshift at exon 51. However, the reading frame can be restored by skipping of exon 51, mediated by ASOs that target an exon 51 ESE." }
  ]

def st_dmdASODirectedExonSkipping_restoredInFrameDMDTranscriptAndDystrophinExpression : Statement where
  id := "st_dmdASODirectedExonSkipping_restoredInFrameDMDTranscriptAndDystrophinExpression"
  text := "dmd aso-directed exon skipping raises restored in-frame dmd transcript and dystrophin expression"
  claim := .effect s_dmdASODirectedExonSkipping .pos (.process s_restoredInFrameDMDTranscriptAndDystrophinExpression)
  evidence := [
    { pmid := 32139505, year := 2020, kind := .observational, polarity := .supports, note := "Sanger DNA sequence analysis of PCR-amplified products of the exon-skipped bands across the new exon junction formed by skipping exon 53 confirmed restoration of reading frame in the dystrophin transcript in 100% of assessed patients (data not shown)." }
  ]

def st_cnsDystrophinIsoformDeficiency_delayedSpeechAndLanguageDevelopment : Statement where
  id := "st_cnsDystrophinIsoformDeficiency_delayedSpeechAndLanguageDevelopment"
  text := "cns dystrophin isoform deficiency raises delayed speech and language development"
  claim := .effect s_cnsDystrophinIsoformDeficiency .pos (.phenotype p_delayedSpeechAndLanguageDevelopment)
  evidence := [
    { pmid := 26754139, year := 2016, kind := .review, polarity := .supports, note := "Delayed speech is also frequently observed in young boys with DMD, probably due to the absence of a brain isoform of dystrophin." },
    { pmid := 31836945, year := 2020, kind := .review, polarity := .supports, note := "Most recently, it is reported that, in steroid-naïve boys with dystrophinopathy, speech delay and learning difficulties are more common in boys with mutations downstream of DMD exon 45 [39]." },
    { pmid := 40527545, year := 2025, kind := .observational, polarity := .supports, note := "In our cohort, the risk of neurodevelopmental and mental disorders did not appear to consistently increase with the concomitant involvement of Dp140 and Dp71, which has been associated with an increased risk for ID and4 5 17 speech delay.18" }
  ]

def st_cnsDystrophinIsoformDeficiency_globalDevelopmentalDelay : Statement where
  id := "st_cnsDystrophinIsoformDeficiency_globalDevelopmentalDelay"
  text := "cns dystrophin isoform deficiency raises global developmental delay"
  claim := .effect s_cnsDystrophinIsoformDeficiency .pos (.phenotype p_globalDevelopmentalDelay)
  evidence := [
    { pmid := 35905042, year := 2022, kind := .observational, polarity := .supports, note := "Patients with involvement of all three isoforms are more likely to achieve lower performances on the NSAA(8) and to develop global developmental delay [15], acquiring motor skills at a later age than those with the involvement of Dp427 and Dp140 or of Dp427 only." }
  ]

def st_cnsDystrophinIsoformDeficiency_specificLearningDisability : Statement where
  id := "st_cnsDystrophinIsoformDeficiency_specificLearningDisability"
  text := "cns dystrophin isoform deficiency raises specific learning disability"
  claim := .effect s_cnsDystrophinIsoformDeficiency .pos (.phenotype p_specificLearningDisability)
  evidence := [
    { pmid := 33602943, year := 2021, kind := .review, polarity := .supports, note := "As previously mentioned, mutations that prevent the production of muscle dystrophin also prevent the production of two other full-length and, depending on the location of the mutation, one or more shorter brain isoforms of dystrophin. It is therefore not surprising that many patients with DMD have cognitive deficits. Indeed, one-third of patients with DMD have cognitive impairment and learning difficulties and behavioural issues are also common110." }
  ]

def st_cnsDystrophinIsoformDeficiency_cognitiveImpairment : Statement where
  id := "st_cnsDystrophinIsoformDeficiency_cognitiveImpairment"
  text := "cns dystrophin isoform deficiency raises cognitive impairment"
  claim := .effect s_cnsDystrophinIsoformDeficiency .pos (.phenotype p_cognitiveImpairment)
  evidence := [
    { pmid := 25167861, year := 2014, kind := .observational, polarity := .supports, note := "The association of cognitive impairment with DMD/BMD has been extensively reported and correlated to truncating mutations affecting Dp71, yet never in the absence of a muscular phenotype." },
    { pmid := 25740330, year := 2015, kind := .review, polarity := .supports, note := "Dp71-specific knockout mice have also been generated and, interestingly, they show more severe learning impairment than mdx mice (Daoud et al., 2009b; Sarig et al., 1999)." },
    { pmid := 33602943, year := 2021, kind := .review, polarity := .supports, note := "As previously mentioned, mutations that prevent the production of muscle dystrophin also prevent the production of two other full-length and, depending on the location of the mutation, one or more shorter brain isoforms of dystrophin. It is therefore not surprising that many patients with DMD have cognitive deficits." },
    { pmid := 39900900, year := 2025, kind := .review, polarity := .supports, note := "Brain dystrophin-gene products are also transcribed via internal promoters. Their deficiency contributes to comorbidities, including intellectual disability ( ~ 22% of patients), autism ( ~ 6%) and attention deficit disorders ( ~ 18%), representing a major unmet need for patients and families." },
    { pmid := 40747772, year := 2025, kind := .review, polarity := .supports, note := "In addition to muscle pathology, ∼30% of individuals with DMD experience cognitive and behavioural deficits that are caused by the absence of brain-specific dystrophin isoforms." },
    { pmid := 41595432, year := 2025, kind := .observational, polarity := .supports, note := "Several studies pointed out that mutations in the second part of the dystrophin gene are associated with cognitive impairment and neuropsychiatric comorbidities as they affect more dystrophin gene products. Therefore, patients with 3′ end variants present a more severe neurodevelopmental phenotype following the cumulative loss of brain isoforms [19,20,21,22]." },
    { pmid := 40734375, year := 2026, kind := .review, polarity := .supports, note := "A meta-analysis found that intellectual impairment prevalence is linked to cumulative dystrophin loss: 12% with Dp427 loss alone, 29% with combined Dp427 and Dp140 loss, and 84% when Dp427, Dp140, and Dp71 are all missing." },
    { pmid := 42035144, year := 2026, kind := .mechanistic, polarity := .supports, note := "It has been demonstrated that the lack of Dp140 in the brain is associated with worsening of the cognitive dysfunction and neuropsychiatric outcomes found in approximately 30% of the DMD patients [48, 49]." },
    { pmid := 42126026, year := 2026, kind := .observational, polarity := .supports, note := "Dp140- subgroup had lower working memory index (WMI) than Dp140+ DMD (81.63 ± 15.48 vs. 90.78 ± 15.31; p = 0.01, Cohen's d = 0.179)." },
    { pmid := 42650332, year := 2026, kind := .observational, polarity := .supports, note := "In parallel, genotype–phenotype correlations indicate that pathogenic variants affecting the more distal brain isoforms confer a higher risk of intellectual disability and psychiatric comorbidities [6,10,13]." },
    { pmid := 42784045, year := 2026, kind := .review, polarity := .supports, note := "Furthermore, the loss of both Dp140 and Dp71 is associated with an average IQ of less than 50 [39]." },
    { pmid := 43145379, year := 2026, kind := .observational, polarity := .supports, note := "Distal DMD mutations affecting brain dystrophin isoforms have been linked to an increased risk of cognitive difficulties." }
  ]

def st_dystrophinDeficiency_dystrophinGlycoproteinComplexDestabilization : Statement where
  id := "st_dystrophinDeficiency_dystrophinGlycoproteinComplexDestabilization"
  text := "dystrophin deficiency raises dystrophin-glycoprotein complex destabilization"
  claim := .effect s_dystrophinDeficiency .pos (.phenotype s_dystrophinGlycoproteinComplexDestabilization)
  evidence := [
    { pmid := 19198614, year := 2009, kind := .mechanistic, polarity := .supports, note := "Loss of dystrophin results in disruption of a large dystrophin glycoprotein complex, leading to pathological calcium (Ca2+)-dependent signals that damage muscle cells." },
    { pmid := 33602943, year := 2021, kind := .review, polarity := .supports, note := "Dystrophin deficiency results in the disassembly of the DAPC and in loss of the interaction between F-actin and the extracellular matrix." },
    { pmid := 40422224, year := 2025, kind := .review, polarity := .supports, note := "As already mentioned, the partial or total loss of dystrophin found in DMD destabilizes the DGC, causing sarcolemma fragility and the activation of pro-inflammatory pathways, eventually leading to an increase in pro-inflammatory cytokines [45,46]." },
    { pmid := 41742301, year := 2026, kind := .mechanistic, polarity := .supports, note := "The lack of full-length dystrophin protein led to an expected reduction in sarcolemmal localization and protein levels of dystrophin glycoprotein complex (DGC) components– β-dystroglycan, α-dystrobrevin, α-sarcoglycan, and syntrophins (Fig. 1E-F, S1B)." },
    { pmid := 41964102, year := 2026, kind := .review, polarity := .supports, note := "On the other hand, the dystrophin absence in DMD inhibits the DGC-nNOS pathway which entails a downstream pathological cascade: dystrophin deficiency downregulates and delocalizes nNOS, which alters the nitrosylation of HDAC2, causing defective release of HDAC2 from its chromatin hold, and ultimately preventing NO production [162]." },
    { pmid := 42123686, year := 2026, kind := .mechanistic, polarity := .supports, note := "Duchenne muscular dystrophy (DMD) is a devastating neuromuscular disorder driven by dystrophin deficiency and subsequent disruption of the dystrophin-glycoprotein complex (DGC), leading to sarcolemmal instability, muscle pathology, and functional impairment [11,12]." },
    { pmid := 42596096, year := 2026, kind := .mechanistic, polarity := .supports, note := "In DMD, loss of dystrophin disrupts DGC integrity and leads to mislocalization of nNOS from the sarcolemma to the cytosol." },
    { pmid := 42737844, year := 2026, kind := .review, polarity := .supports, note := "DMD, caused by mutations and loss of dystrophin, destabilizes the whole complex. Apart from that, mistargeting of β-dystroglycan, α-dystroglycan, sarcoglycans, dystrobrevins, and syntrophin occurs in such cardiomyopathies [10,95,96,97]." },
    { pmid := 42959861, year := 2026, kind := .mechanistic, polarity := .supports, note := "Loss of dystrophin destabilizes the DGC, rendering myofibers susceptible to damage during cycles of contraction and relaxation." }
  ]

def st_dystrophinGlycoproteinComplexDestabilization_sarcolemmalFragility : Statement where
  id := "st_dystrophinGlycoproteinComplexDestabilization_sarcolemmalFragility"
  text := "dystrophin-glycoprotein complex destabilization lowers plasma membrane organization"
  claim := .effect s_dystrophinGlycoproteinComplexDestabilization .neg (.process s_sarcolemmalFragility)
  evidence := [
    { pmid := 15117830, year := 2004, kind := .review, polarity := .supports, note := "Animal models of DGC mutants have shown that destabilization of the DGC leads to membrane fragility and loss of membrane integrity, resulting in degeneration of skeletal muscle and cardiomyocytes." }
  ]

def st_dystrophinGlycoproteinComplexDestabilization_cardiacMyocyteInjury : Statement where
  id := "st_dystrophinGlycoproteinComplexDestabilization_cardiacMyocyteInjury"
  text := "dystrophin-glycoprotein complex destabilization raises cardiac myocyte injury"
  claim := .effect s_dystrophinGlycoproteinComplexDestabilization .pos (.phenotype s_cardiacMyocyteInjury)
  evidence := [
    { pmid := 15117830, year := 2004, kind := .review, polarity := .supports, note := "Animal models of DGC mutants have shown that destabilization of the DGC leads to membrane fragility and loss of membrane integrity, resulting in degeneration of skeletal muscle and cardiomyocytes." }
  ]

def st_sarcolemmalFragility_calciumInflux : Statement where
  id := "st_sarcolemmalFragility_calciumInflux"
  text := "plasma membrane organization lowers calcium influx"
  claim := .effect s_sarcolemmalFragility .neg (.process s_calciumInflux)
  evidence := [
    { pmid := 33602943, year := 2021, kind := .review, polarity := .supports, note := "Calcium overloading is partially caused by abnormal sarcolemmal calcium entry through the calcium channels (stretch-activated, store-operated, voltage-gated and receptor-operated channels), plasma membrane Ca2+ ATPase (PMCA), sodium-calcium exchanger (NCX) and microtears on the sarcolemma56." },
    { pmid := 40361216, year := 2025, kind := .mechanistic, polarity := .supports, note := "The absence of dystrophin stands as a pivotal pathological hallmark in DMD, leading to heightened membrane permeability, facilitating calcium influx, and subsequent myofiber damage [19]." },
    { pmid := 41469190, year := 2026, kind := .review, polarity := .supports, note := "These Ca2+ elevations are further amplified by sarcolemmal microtears, allowing uncontrolled extracellular Ca2+ entry into dystrophic fibres." },
    { pmid := 41957840, year := 2026, kind := .inVitro, polarity := .supports, note := "These microtears in the sarcolemma facilitate intracellular calcium influx, a pathological driver of muscle degeneration in DMD [8]. Indeed, semiquantitative analysis using Indo-1 AM revealed significantly elevated cytosolic calcium concentrations in dystrophic constructs (Fig. 3C, right graph), supporting the presence of calcium overload at the cellular level, which might explain the enhanced contraction in the early stages of our in vitro dystrophic system (Fig. 1B)." },
    { pmid := 42199922, year := 2026, kind := .review, polarity := .supports, note := "Loss of dystrophin leads to microtears in the sarcolemma during contraction, allowing uncontrolled calcium influx that overwhelms buffering systems." },
    { pmid := 42596096, year := 2026, kind := .mechanistic, polarity := .supports, note := "Loss of dystrophin destabilizes the sarcolemma, resulting in increased membrane fragility and permeability during muscle contraction. This membrane instability leads to dysregulated calcium handling, including excessive calcium influx and impaired calcium homeostasis, which in turn activates calcium-dependent proteases and downstream degenerative pathways." },
    { pmid := 42737597, year := 2026, kind := .review, polarity := .supports, note := "Early studies showed that muscle fibres lacking dystrophin were more susceptible to stretch-induced membrane damage, resulting in Ca2+ leakage into the sarcoplasm. This finding initially supported the interpretation that normal levels of physical activity were sufficient in muscle lacking dystrophin to produce membrane tears that led to the non-discriminate leakage of Ca2+ into the sarcoplasm [10,26]." }
  ]

def st_sarcolemmalFragility_trpcSOCEMediatedCalciumEntry : Statement where
  id := "st_sarcolemmalFragility_trpcSOCEMediatedCalciumEntry"
  text := "plasma membrane organization lowers trpc/soce-mediated calcium entry"
  claim := .effect s_sarcolemmalFragility .neg (.phenotype s_trpcSOCEMediatedCalciumEntry)
  evidence := [
    { pmid := 41469190, year := 2026, kind := .review, polarity := .supports, note := "When dystrophin is lost, the sarcolemma becomes unstable and mechanosensitive and stretch-activated ion channels, including TRPC1/3/6 and store-operated calcium entry (SOCE) channels, such as STIM1-Orai1, are inappropriately activated, leading to a sustained rise in cytosolic Ca2+." },
    { pmid := 42057222, year := 2026, kind := .review, polarity := .supports, note := "In skeletal muscle, TRPC1 forms a stretch-activated Ca2+ conducting channel whose activity is elevated in dystrophic myotubes from mdx mice [188], contributing to excessive Ca2+ influx and ROS-dependent muscle damage." },
    { pmid := 42737597, year := 2026, kind := .review, polarity := .supports, note := "A corollary to this hypothesis asserts that the absence of dystrophin at the DGC shifts the gating threshold of stretch-activated channels to lower levels [16,17], resulting in exaggerated resting Ca2+ entry at resting membrane tensions." }
  ]

def st_calciumInflux_myofiberNecrosis : Statement where
  id := "st_calciumInflux_myofiberNecrosis"
  text := "calcium influx raises myofiber necrosis"
  claim := .effect s_calciumInflux .pos (.phenotype s_myofiberNecrosis)
  evidence := [
    { pmid := 19198614, year := 2009, kind := .mechanistic, polarity := .supports, note := "It has been proposed that elevated [Ca2+]cyt contributes to myofiber death at a rate that cannot be compensated for by recruitment of progenitor (satellite) muscle cells and regeneration and differentiation of new muscle cells 3." },
    { pmid := 41009414, year := 2025, kind := .review, polarity := .supports, note := "The resulting sustained hypercalcemia, observed in both patient muscles and animal models, activates calpains—calcium-dependent proteases that initiate intracellular protein degradation. In addition, calcium-dependent phospholipases are thought to become activated, leading to impaired membrane organization. Collectively, these processes cause the proteolysis of structural components, proteotoxic and oxidative stress, muscle fiber necrosis, secondary inflammation, and fibrosis [1,2]." },
    { pmid := 42199922, year := 2026, kind := .review, polarity := .supports, note := "Contraction-induced microtears allow unregulated calcium influx, activating calpains and other proteases, triggering mitochondrial permeability transition, and leading to myofiber necrosis.10,11" },
    { pmid := 42400221, year := 2026, kind := .review, polarity := .supports, note := "An important consequence of dystrophin loss at the myofibre level is the destabilisation of sarcolemmal integrity, which results in dysregulated Ca2+ influx and abnormally elevated cytosolic calcium concentrations [10]. Ca2+ overload contributes to mitochondrial dysfunction, including mitochondrial swelling, loss of membrane potential and impaired energy production, ultimately promoting myofibre damage and cell death." },
    { pmid := 42706580, year := 2026, kind := .review, polarity := .supports, note := "Increased sarcolemmal permeability allows excessive influx of Ca2+ into muscle fibers, overwhelming intracellular buffering systems. Elevated cytosolic calcium activates proteases such as calpains and disrupts normal cellular processes, contributing to myofiber necrosis [13]." },
    { pmid := 42737597, year := 2026, kind := .review, polarity := .supports, note := "More recently, the mechanosensitive cation channel class most closely implicated as the source of maladaptive Ca2+ influx driving dystrophic muscle fibre degeneration has been identified as the mechanosensitive TRPC channels, particularly, the TRPC1 and TRPC3 channel pair [26,33,34,35,36,37]." }
  ]

def st_calciumInflux_mitochondrialDysfunction : Statement where
  id := "st_calciumInflux_mitochondrialDysfunction"
  text := "calcium influx raises mitochondrial dysfunction"
  claim := .effect s_calciumInflux .pos (.phenotype s_mitochondrialDysfunction)
  evidence := [
    { pmid := 37435300, year := 2023, kind := .review, polarity := .supports, note := "Instability in the DMD muscle membrane triggers extracellular Ca2+ inflow, leading to mitochondrial Ca2+ overload (Turner et al., 1988; Mareedu et al., 2021; Garcia-Castaneda et al., 2022). Although Ca2+ buffering is another key function of the mitochondria in the muscle through the mitochondrial Ca2+ uniporter (MCU), pathogenically high levels of cytoplasmic [Ca2+] can lead to Ca2+ overload in the mitochondria and trigger the opening of the mitochondrial permeability transition pore (mPTP) (Hurst et al., 2017; Briston et al., 2019)." }
  ]

def st_mitochondrialDysfunction_myofiberNecrosis : Statement where
  id := "st_mitochondrialDysfunction_myofiberNecrosis"
  text := "mitochondrial dysfunction raises myofiber necrosis"
  claim := .effect s_mitochondrialDysfunction .pos (.phenotype s_myofiberNecrosis)
  evidence := [
    { pmid := 26088163, year := 2015, kind := .review, polarity := .supports, note := "Calcium- and ROS-induced MPTP-opening results in depolarization and swelling of the mitochondria leading to loss of energy production and ultimately the rupture of this organelle and myofiber necrosis (Figure 1)." }
  ]

def st_trpcSOCEMediatedCalciumEntry_myofiberNecrosis : Statement where
  id := "st_trpcSOCEMediatedCalciumEntry_myofiberNecrosis"
  text := "trpc/soce-mediated calcium entry raises myofiber necrosis"
  claim := .effect s_trpcSOCEMediatedCalciumEntry .pos (.phenotype s_myofiberNecrosis)
  evidence := [
    { pmid := 26088163, year := 2015, kind := .review, polarity := .supports, note := "Furthermore, overexpression of wild-type TRPC3, which is known to increase calcium influx, generated abundant store-operated calcium entry that fully induced skeletal muscle pathology in vivo that was highly reminiscent of MD (Table 2).81" }
  ]

def st_myofiberNecrosis_failedSatelliteCellRegeneration : Statement where
  id := "st_myofiberNecrosis_failedSatelliteCellRegeneration"
  text := "myofiber necrosis raises failed satellite cell regeneration"
  claim := .effect s_myofiberNecrosis .pos (.phenotype s_failedSatelliteCellRegeneration)
  evidence := [
    { pmid := 12963705, year := 2003, kind := .mechanistic, polarity := .refutes, note := "The total number of quiescent satellite cells remains constant over repeated cycles of degeneration and regeneration, suggesting that the steady-state satellite cell population is maintained by self-renewal (Yoshida et al., 1998; Schmalbruch and Lewis, 2000; Heslop et al., 2001)." }
  ]

def st_myofiberNecrosis_chronicMuscleInflammation : Statement where
  id := "st_myofiberNecrosis_chronicMuscleInflammation"
  text := "myofiber necrosis raises chronic muscle inflammation"
  claim := .effect s_myofiberNecrosis .pos (.process s_chronicMuscleInflammation)
  evidence := [
    { pmid := 41899422, year := 2026, kind := .mechanistic, polarity := .supports, note := "This muscle inflammation results from the continuous release of cytoplasmic content from dystrophic fibers, activating the innate immune system and perpetuating the recruitment of inflammatory cells [51]." },
    { pmid := 42939999, year := 2026, kind := .review, polarity := .supports, note := "Recurrent myofiber injury sustains sterile inflammation through damage-associated innate immune signaling and downstream pathways including NF-κB and inflammasome activation." },
    { pmid := 43155828, year := 2026, kind := .review, polarity := .supports, note := "DMD disrupts this physiological sequence because myofiber injury is continuous rather than self-limited. Repeated DAMP release sustains monocyte recruitment and pro-inflammatory signaling while pro-resolving and profibrotic programs coexist." }
  ]

def st_failedSatelliteCellRegeneration_progressiveMuscleDegeneration : Statement where
  id := "st_failedSatelliteCellRegeneration_progressiveMuscleDegeneration"
  text := "failed satellite cell regeneration raises progressive muscle degeneration"
  claim := .effect s_failedSatelliteCellRegeneration .pos (.phenotype s_progressiveMuscleDegeneration)
  evidence := [
    { pmid := 26569381, year := 2015, kind := .mechanistic, polarity := .supports, note := "Our findings indicate that muscle wasting in DMD not only is caused by myofiber fragility, but also is exacerbated by impaired regeneration owing to intrinsic satellite cell dysfunction." },
    { pmid := 33602943, year := 2021, kind := .review, polarity := .supports, note := "The failure to regenerate underlies muscle wasting, fibrosis and fat replacement in DMD." },
    { pmid := 42706580, year := 2026, kind := .review, polarity := .supports, note := "These cell-autonomous defects impair the regenerative potential of satellite cells despite their increased numbers, resulting in an inability to adequately repair repeated cycles of muscle damage and ultimately promoting fibrosis, chronic inflammation, and progressive muscle wasting [19]." },
    { pmid := 42939999, year := 2026, kind := .review, polarity := .supports, note := "Thus, DMD is a dynamic multicellular disease in which immune, stromal, and stem cell dysfunction contribute to irreversible muscle degeneration." }
  ]

def st_chronicMuscleInflammation_fibrofattyMuscleReplacement : Statement where
  id := "st_chronicMuscleInflammation_fibrofattyMuscleReplacement"
  text := "chronic muscle inflammation raises fibrofatty muscle replacement"
  claim := .effect s_chronicMuscleInflammation .pos (.phenotype s_fibrofattyMuscleReplacement)
  evidence := [
    { pmid := 23620650, year := 2012, kind := .review, polarity := .supports, note := "Inflammatory processes following muscular necrosis lead to fibrotic remodelling and finally fatty cell replacement." }
  ]

def st_fibrofattyMuscleReplacement_progressiveMuscleDegeneration : Statement where
  id := "st_fibrofattyMuscleReplacement_progressiveMuscleDegeneration"
  text := "fibrofatty muscle replacement raises progressive muscle degeneration"
  claim := .effect s_fibrofattyMuscleReplacement .pos (.phenotype s_progressiveMuscleDegeneration)
  evidence := [
    { pmid := 21798099, year := 2011, kind := .review, polarity := .supports, note := "Fibrosis and loss of muscle tissue in dystrophies not only reduces motile and contractile functions, but also diminishes the amount of target tissue available for therapeutic intervention, or impairs the efficiency of these therapies [5]." },
    { pmid := 42400221, year := 2026, kind := .review, polarity := .supports, note := "These processes are accompanied by the early activation of multiple downstream pathological mechanisms that act as major amplifiers of disease progression, including abnormal calcium influx, impaired calcium homeostasis, contraction‐induced damage, mitochondrial dysfunction, chronic inflammation and fibrosis. Together, these mutually reinforcing events exacerbate muscle degeneration and accelerate disease progression [4]." },
    { pmid := 42706580, year := 2026, kind := .review, polarity := .supports, note := "Over time, this environment promotes fibrosis, characterized by excessive deposition of extracellular matrix components such as collagen, ultimately replacing functional muscle tissue and reducing contractile capacity [23]." },
    { pmid := 42913715, year := 2026, kind := .observational, polarity := .supports, note := "In the absence of functional dystrophin, skeletal muscles undergo chronic damage, followed by progressive fibrosis and fatty infiltration, ultimately leading to motor weakness and irreversible loss of functional capacity." },
    { pmid := 42956744, year := 2026, kind := .mechanistic, polarity := .supports, note := "Current therapies do not address chronic inflammation and muscle fibrosis, key pathologies creating a pathological muscle microenvironment that impairs dystrophic muscle function and regeneration." },
    { pmid := 43095806, year := 2026, kind := .review, polarity := .supports, note := "Progressive wasting of proximal skeletal muscles, in combination with fatty infiltration and fibrotic scarring, causes both lower and upper body weakness and mobility challenges that eventually lead to loss of ambulation." }
  ]

def st_fibrofattyMuscleReplacement_pseudohypertrophyOfCalves : Statement where
  id := "st_fibrofattyMuscleReplacement_pseudohypertrophyOfCalves"
  text := "fibrofatty muscle replacement raises calf muscle pseudohypertrophy"
  claim := .effect s_fibrofattyMuscleReplacement .pos (.phenotype p_pseudohypertrophyOfCalves)
  evidence := [
    { pmid := 33039707, year := 2020, kind := .review, polarity := .supports, note := "Other clinical hallmarks that manifest in these patients include the accumulation of intramuscular fatty and fibrotic tissue resulting in excessive enlargement (i.e., pseudohypertrophy), particularly of the gastrocnemius muscle, as well as a positive Gowers’ sign that presents as a predictable difficulty rising from a lying supine position." },
    { pmid := 35070564, year := 2021, kind := .observational, polarity := .supports, note := "BMD is a late-onset and slowly progressive disease with pseudohypertrophy of the calf muscles (enlarged but weak calf muscles due to deposition of fat and connective tissue) and a positive Gower’s sign that results from hip muscle weakness." },
    { pmid := 38283433, year := 2023, kind := .review, polarity := .supports, note := "Additionally, pseudohypertrophy of calf muscles may be present, in which muscle fibers are replaced by adipose tissue." }
  ]

def st_progressiveMuscleDegeneration_progressiveMuscleWeakness : Statement where
  id := "st_progressiveMuscleDegeneration_progressiveMuscleWeakness"
  text := "progressive muscle degeneration raises progressive muscle weakness"
  claim := .effect s_progressiveMuscleDegeneration .pos (.phenotype p_progressiveMuscleWeakness)
  evidence := [
    { pmid := 29395989, year := 2018, kind := .review, polarity := .supports, note := "Progressive muscular damage and degeneration occurs in people with DMD, resulting in muscular weakness, associated motor delays, loss of ambulation, respiratory impairment, and cardiomyopathy." },
    { pmid := 42596096, year := 2026, kind := .review, polarity := .supports, note := "These events collectively drive progressive myofiber damage, chronic inflammation, and muscle degeneration, ultimately contributing to muscle weakness, fatigue, and functional decline (5,6)." },
    { pmid := 43095806, year := 2026, kind := .review, polarity := .supports, note := "Progressive wasting of proximal skeletal muscles, in combination with fatty infiltration and fibrotic scarring, causes both lower and upper body weakness and mobility challenges that eventually lead to loss of ambulation." }
  ]

def st_progressiveMuscleDegeneration_gowersSign : Statement where
  id := "st_progressiveMuscleDegeneration_gowersSign"
  text := "progressive muscle degeneration raises gowers sign"
  claim := .effect s_progressiveMuscleDegeneration .pos (.phenotype p_gowersSign)
  evidence := [
    { pmid := 35626905, year := 2022, kind := .observational, polarity := .supports, note := "The most predominant feature of DMD is progressive proximal muscle weakness and this leads to boys unable to, in most cases, jump, run, or get up from the floor without adopting a Gower’s manoeuvre." },
    { pmid := 36430887, year := 2022, kind := .observational, polarity := .supports, note := "The weakness of the hip muscles causes the child to show the “Gowers’ sign”, a particular way of using the hands resting on the thighs to get up from the ground or a sitting position." },
    { pmid := 40724990, year := 2025, kind := .review, polarity := .supports, note := "Duchenne muscular dystrophy (DMD) should be suspected in young boys between the ages of 2 and 4 who present with delayed motor milestones, muscle weakness, calf hypertrophy, and the Gowers’ sign—a clinical feature where a child uses their hands to climb up their legs when rising from the floor, due to weakness in the upper leg and hip muscles." },
    { pmid := 41074937, year := 2025, kind := .review, polarity := .supports, note := "A characteristic feature is the Gowers’ sign, where weakness in the proximal muscles forces the child to use their hands to rise from a lying position." }
  ]

def st_progressiveMuscleDegeneration_respiratoryMuscleWeakness : Statement where
  id := "st_progressiveMuscleDegeneration_respiratoryMuscleWeakness"
  text := "progressive muscle degeneration lowers skeletal muscle contraction"
  claim := .effect s_progressiveMuscleDegeneration .neg (.process s_respiratoryMuscleWeakness)
  evidence := [
    { pmid := 22683340, year := 2012, kind := .mechanistic, polarity := .supports, note := "Duchenne muscular dystrophy (DMD) is characterized by myofiber death from apoptosis or necrosis, leading in many patients to fatal respiratory muscle weakness." },
    { pmid := 42852007, year := 2026, kind := .mechanistic, polarity := .supports, note := "Loss of dystrophin results in contraction-induced injury, inflammation, and fibrosis driving global progressive muscle wasting and weakness. In the majority of patients with DMD, this weakness in the cardiac and respiratory muscles results in cardiorespiratory failure.3–6" }
  ]

def st_progressiveMuscleDegeneration_lossOfAmbulation : Statement where
  id := "st_progressiveMuscleDegeneration_lossOfAmbulation"
  text := "progressive muscle degeneration raises loss of ambulation"
  claim := .effect s_progressiveMuscleDegeneration .pos (.phenotype p_lossOfAmbulation)
  evidence := [
    { pmid := 28446219, year := 2017, kind := .review, polarity := .supports, note := "Children with DMD typically need a wheelchair by the age of 8–14 years, as muscle weakening results in loss of ambulation." },
    { pmid := 29395989, year := 2018, kind := .review, polarity := .supports, note := "Progressive muscular damage and degeneration occurs in people with DMD, resulting in muscular weakness, associated motor delays, loss of ambulation, respiratory impairment, and cardiomyopathy." },
    { pmid := 33309881, year := 2021, kind := .review, polarity := .supports, note := "Over the course of the disease, loss of dystrophin results in membrane fragility, cycles of necrosis and regeneration, diminished regenerative capacity, and muscle replacement by fibrosis.20 Clinically, progressive muscle weakness results in loss of ambulation at 9−14 years of age and cardio-respiratory insufficiency leading to death in the second or third decade." },
    { pmid := 41595440, year := 2025, kind := .observational, polarity := .supports, note := "Over time, muscle tissue is progressively replaced by fibrofatty tissue, leading to weakness, loss of ambulation, cardiomyopathy, and respiratory failure." },
    { pmid := 42010352, year := 2026, kind := .observational, polarity := .supports, note := "DMD is an X-linked recessive disorder involving progressive muscle tissue loss with replacement by fat and fibrotic tissue, leading in most cases to loss of ambulation (LOA) by early to mid-adolescence." },
    { pmid := 43123190, year := 2026, kind := .observational, polarity := .supports, note := "Caused by a genetic defect in the DMD gene leading to a severe deficiency or the complete absence of functional dystrophin protein, the disease is clinically characterized by progressive muscle weakness, leading to a loss of ambulation in early adolescence, and subsequent respiratory and cardiac failure." }
  ]

def st_progressiveMuscleDegeneration_motorDelay : Statement where
  id := "st_progressiveMuscleDegeneration_motorDelay"
  text := "progressive muscle degeneration raises motor delay"
  claim := .effect s_progressiveMuscleDegeneration .pos (.phenotype p_motorDelay)
  evidence := [
    { pmid := 42707926, year := 2026, kind := .observational, polarity := .supports, note := "Common symptoms include delayed motor milestones, frequent stumbles, difficulty getting up from the floor (Gowers′ maneuver), and toe walking due to proximal muscle weakness." }
  ]

def st_progressiveMuscleDegeneration_proximalMuscleWeakness : Statement where
  id := "st_progressiveMuscleDegeneration_proximalMuscleWeakness"
  text := "progressive muscle degeneration raises proximal muscle weakness"
  claim := .effect s_progressiveMuscleDegeneration .pos (.phenotype p_proximalMuscleWeakness)
  evidence := [
    { pmid := 43095806, year := 2026, kind := .review, polarity := .supports, note := "Progressive wasting of proximal skeletal muscles, in combination with fatty infiltration and fibrotic scarring, causes both lower and upper body weakness and mobility challenges that eventually lead to loss of ambulation." }
  ]

def st_progressiveMuscleDegeneration_waddlingGait : Statement where
  id := "st_progressiveMuscleDegeneration_waddlingGait"
  text := "progressive muscle degeneration raises waddling gait"
  claim := .effect s_progressiveMuscleDegeneration .pos (.phenotype p_waddlingGait)
  evidence := [
    { pmid := 37970286, year := 2023, kind := .observational, polarity := .supports, note := "While hip abductors tend to be weaker than hip adductors in DMD and most other LGMDs, resulting in the typical waddling gait." },
    { pmid := 40757533, year := 2023, kind := .review, polarity := .supports, note := "Atrophy of Gluteus medius (Gmed) muscle causing waddling gait was severe in R3–6 and R19, with relatively mild impairment in R2 and R12." },
    { pmid := 38356676, year := 2024, kind := .observational, polarity := .supports, note := "Patients with LGMDD4 usually manifest with gradual, progressive weakness and atrophy of proximal muscles more than distal muscles, leading to difficulties in walking and running, a waddling gait, scapular winging and respiratory failure at the advanced stages of the disease (6)." },
    { pmid := 39051216, year := 2024, kind := .review, polarity := .supports, note := "Proximal muscle weakness results in waddling gait and challenges in activities like sprinting, leaping, climbing stairs, and rising from a crouch." }
  ]

def st_progressiveMuscleDegeneration_skeletalMuscleAtrophy : Statement where
  id := "st_progressiveMuscleDegeneration_skeletalMuscleAtrophy"
  text := "progressive muscle degeneration raises skeletal muscle atrophy"
  claim := .effect s_progressiveMuscleDegeneration .pos (.phenotype p_skeletalMuscleAtrophy)
  evidence := [
    { pmid := 23904456, year := 2013, kind := .mechanistic, polarity := .supports, note := "The resultant myofibre degeneration and necrosis lead to a progressive loss of muscle mass, increased fibrosis and ultimately fatal weakness." },
    { pmid := 25652448, year := 2015, kind := .mechanistic, polarity := .supports, note := "Duchenne muscular dystrophy (DMD) is characterized by progressive muscle wasting secondary to repeated muscle damage and inadequate repair." },
    { pmid := 42769620, year := 2026, kind := .observational, polarity := .supports, note := "In patients with DMD, muscle cells are gradually replaced by fatty and fibrotic tissue, manifesting as progressive muscle fiber necrosis and muscle atrophy (1)." }
  ]

def st_progressiveMuscleDegeneration_flexionContracture : Statement where
  id := "st_progressiveMuscleDegeneration_flexionContracture"
  text := "progressive muscle degeneration raises flexion contracture"
  claim := .effect s_progressiveMuscleDegeneration .pos (.phenotype p_flexionContracture)
  evidence := [
    { pmid := 41391909, year := 2025, kind := .review, polarity := .supports, note := "By the age of 10-12 years, most patients require wheelchairs due to muscle degeneration, which often leads to spinal deformities and joint contractures." },
    { pmid := 41752033, year := 2026, kind := .review, polarity := .supports, note := "In DMD, the earliest biomechanical failure is often at the ankle–plantarflexor interface, where eccentric loading during gait promotes preferential gastrocnemius–soleus degeneration → equinus contracture → altered gait kinematics → hip/knee flexion contractures [20,33]." },
    { pmid := 42784053, year := 2026, kind := .observational, polarity := .supports, note := "The traditional paradigm posits that muscle tissue in DMD undergoes degenerative changes primarily postnatally, when muscles begin to experience active mechanical loading. This results in pseudohypertrophy, followed by muscle weakness, contractures, and secondary orthopedic deformities." }
  ]

def st_progressiveMuscleDegeneration_scoliosis : Statement where
  id := "st_progressiveMuscleDegeneration_scoliosis"
  text := "progressive muscle degeneration raises scoliosis"
  claim := .effect s_progressiveMuscleDegeneration .pos (.phenotype p_scoliosis)
  evidence := [
    { pmid := 42496146, year := 2026, kind := .observational, polarity := .supports, note := "While the exact cause of scoliosis in DMD is not fully known, it is thought that declining mobility and progressive muscle weakness lead to changes in the trunk and ultimately to scoliosis." },
    { pmid := 42807138, year := 2026, kind := .review, polarity := .supports, note := "Low-tone NMS, as in spinal muscular atrophy (SMA) and muscular dystrophy presents with hypotonia and truncal weakness, leading to more flexible, long curves often with significant kyphosis." }
  ]

def st_respiratoryMuscleWeakness_respiratoryInsufficiency : Statement where
  id := "st_respiratoryMuscleWeakness_respiratoryInsufficiency"
  text := "skeletal muscle contraction lowers respiratory insufficiency"
  claim := .effect s_respiratoryMuscleWeakness .neg (.phenotype p_respiratoryInsufficiency)
  evidence := [
    { pmid := 41391907, year := 2025, kind := .review, polarity := .supports, note := "Progressive weakness of inspiratory and expiratory muscles leads to ineffective cough, mucus retention, sleep-disordered breathing, nocturnal hypoventilation, and ultimately chronic respiratory failure." },
    { pmid := 41386560, year := 2026, kind := .review, polarity := .supports, note := "Respiratory complications in NMDs can eventually lead to ventilatory insufficiency. This insufficiency is due to the progressive weakness of the respiratory muscles, such as the diaphragm, intercostal, bulbar, and glottic muscles, leading to hypoventilation, impaired cough, airway collapse, and an inability to control secretions, which can result in aspiration pneumonia[2, 3, 4]." },
    { pmid := 42326131, year := 2026, kind := .observational, polarity := .supports, note := "Due to respiratory muscle weakness, patients with NMD are susceptible to recurrent chest infections, aspiration, atelectasis, sleep disordered breathing (SDB), and progression to respiratory failure [2,3]." },
    { pmid := 42469579, year := 2026, kind := .observational, polarity := .supports, note := "Children with NMD develop loss of respiratory muscle strength resulting in progressive restrictive lung disease, ineffective cough, chronic atelectasis, and chronic respiratory insufficiency [2]." },
    { pmid := 42707926, year := 2026, kind := .observational, polarity := .supports, note := "Progressive respiratory muscle weakness leads to chronic respiratory insufficiency and ultimately to reliance on mechanical ventilation." },
    { pmid := 42788628, year := 2026, kind := .review, polarity := .supports, note := "Progressive respiratory muscle weakness leads to hypoventilation during sleep and impaired clearance of respiratory secretions. Alveolar hypoventilation and hypercapnia ultimately extend into wakefulness [17]." },
    { pmid := 42852007, year := 2026, kind := .mechanistic, polarity := .supports, note := "Loss of dystrophin results in global muscle weakness, including in the muscles of respiration. As a result, respiratory failure is a leading cause of morbidity and mortality in patients with DMD." }
  ]

def st_cardiacMyocyteInjury_myocardialFibrosis : Statement where
  id := "st_cardiacMyocyteInjury_myocardialFibrosis"
  text := "cardiac myocyte injury raises myocardial fibrosis"
  claim := .effect s_cardiacMyocyteInjury .pos (.process s_myocardialFibrosis)
  evidence := [
    { pmid := 41923738, year := 2026, kind := .review, polarity := .supports, note := "In the early stages of injury, dying cardiomyocytes release pro-inflammatory cytokines such as Tumor Necrosis Factor-alpha (TNF-α) and Interleukin-6 (IL-6), which attract immune cells to the site of damage [15]. These immune cells, including macrophages and neutrophils, exacerbate the inflammatory state by secreting additional cytokines and matrix-degrading enzymes. Over time, the persistent inflammation leads to activation of cardiac fibroblasts, which deposit ECM proteins to form fibrosis [16]." },
    { pmid := 42363603, year := 2026, kind := .mechanistic, polarity := .supports, note := "Cardiomyocyte loss caused by dystrophin deficiency leads to replacement of the contractile cells by fibrotic tissue, resulting in a progressive reduction in heart function.11" }
  ]

def st_myocardialFibrosis_cardiomyopathy : Statement where
  id := "st_myocardialFibrosis_cardiomyopathy"
  text := "myocardial fibrosis raises dilated cardiomyopathy"
  claim := .effect s_myocardialFibrosis .pos (.phenotype p_cardiomyopathy)
  evidence := [
    { pmid := 42524785, year := 2026, kind := .review, polarity := .supports, note := "Over time, progressive myocardial fibrosis leads to ventricular dilation, systolic dysfunction, impaired diastolic relaxation, and an increased risk of ventricular arrhythmias." },
    { pmid := 42634433, year := 2026, kind := .review, polarity := .supports, note := "The most common manifestation of cardiac involvement in BMD is dilated cardiomyopathy (dCMP), which results from the replacement of cardiomyocytes by fibrous tissue, leading to impaired contractility and thus dilation of the left and right ventricles (Table 1)." },
    { pmid := 42851489, year := 2026, kind := .observational, polarity := .supports, note := "Even when left ventricular ejection fraction remains preserved, late gadolinium enhancement (late gadolinium enhancement, LGE) can reveal the burden of myocardial fibrosis and has been linked to increasing age and subsequent deterioration in left ventricular systolic function (3, 4)." }
  ]

def st_exonSkippingAmenableDMDPreMRNAProcessingVulnerability_dystrophinDeficiency : Statement where
  id := "st_exonSkippingAmenableDMDPreMRNAProcessingVulnerability_dystrophinDeficiency"
  text := "exon-skipping-amenable dmd pre-mrna processing vulnerability raises dystrophin deficiency"
  claim := .effect s_exonSkippingAmenableDMDPreMRNAProcessingVulnerability .pos (.phenotype s_dystrophinDeficiency)
  evidence := [
    { pmid := 34180420, year := 2021, kind := .review, polarity := .supports, note := "A boys with DMD is shown as having a deletion mutation of exon 52, and when this patient’s dystrophin mRNA splices together the remaining exons (exon 51 to exon 52), this leads to a frame shift, mRNA out-of-frame, and no dystrophin protein." },
    { pmid := 37305116, year := 2023, kind := .inVitro, polarity := .supports, note := "The deletion of exons 45 to 52 (Del45-52) in the DMD gene leads to a frameshift in exon 53 resulting in the formation of a premature stop codon and absence of the dystrophin expression under the sarcolemma." },
    { pmid := 40747772, year := 2025, kind := .review, polarity := .supports, note := "(B) In the mdx52 model, exon 52 of the Dmd gene is deleted, which disrupts the reading frame, thereby preventing the synthesis of Dp427 and Dp140, whereas that of Dp71/Dp40 remains unaffected." },
    { pmid := 42324661, year := 2026, kind := .review, polarity := .supports, note := "In DMD with exon 52 deletion, exons 50, 51 and 53 are present, resulting in an out-of-frame mRNA and no dystrophin production." },
    { pmid := 42706869, year := 2026, kind := .mechanistic, polarity := .supports, note := "A common DMD-causing mutation in humans is exon 52 deletion (DMDΔ52), which disrupts the reading frame and abolishes dystrophin expression." }
  ]

end BioLean.Diseases.DuchenneMuscularDystrophy
