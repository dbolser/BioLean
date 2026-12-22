import BioLean
import BioLean.Lib.Diseases.DuchenneMuscularDystrophy.JoinEntities

/-! Rendered by `scripts/evidence/link_evidence.py` from `data/evidence/duchenne_muscular_dystrophy/joins/marks.tsv`. Do not edit by hand.
Only quotes the checker marked sound are used; each note is the quote, found word for word in
the cited paper. No person has checked these marks. -/

namespace BioLean.Diseases.DuchenneMuscularDystrophy

def gene_DMD_cardiacMyocyteInjury : Statement where
  id := "gene_DMD_cardiacMyocyteInjury"
  text := "DMD lowers cardiac myocyte injury (dystrophin keeps the cardiomyocyte membrane whole under contraction)"
  claim := .effect g_dmd .neg (.phenotype s_cardiacMyocyteInjury)
  evidence := [
    { pmid := 42706580, year := 2026, kind := .review, polarity := .supports, note := "Dystrophin is a key structural and signaling protein essential for maintaining skeletal and cardiac muscle integrity." }
  ]

def gene_DMD_sarcolemmalFragility : Statement where
  id := "gene_DMD_sarcolemmalFragility"
  text := "DMD raises plasma membrane organization, sarcolemmal integrity (dystrophin stabilizes the muscle membrane)"
  claim := .effect g_dmd .pos (.process s_sarcolemmalFragility)
  evidence := [
    { pmid := 8475120, year := 1993, kind := .mechanistic, polarity := .supports, note := "In the present study, we demonstrate that dystrophin-deficient muscle fibers of the mdx mouse exhibit an increased susceptibility to contraction-induced sarcolemmal rupture." },
    { pmid := 42199922, year := 2026, kind := .review, polarity := .supports, note := "Loss of dystrophin disrupts this linkage, rendering the cell membranes (sarcolemma) surrounding skeletal muscle fibers and cardiomyocytes mechanically fragile.6,9" },
    { pmid := 42737597, year := 2026, kind := .review, polarity := .supports, note := "Early studies showed that muscle fibres lacking dystrophin were more susceptible to stretch-induced membrane damage, resulting in Ca2+ leakage into the sarcoplasm." },
    { pmid := 42737844, year := 2026, kind := .review, polarity := .supports, note := "Given that dystrophin loss destabilizes the dystrophin glycoprotein complex (DGC), resulting in cell membrane fragility, calcium overload, inflammation, fibrotic deposition, and heart failure, these therapies attempt to maintain the integrity of the DGC and reduce progression [142,143]." },
    { pmid := 43196835, year := 2026, kind := .observational, polarity := .supports, note := "Dystrophin deficiency destabilizes the sarcolemma, increasing susceptibility to damage during contraction and disrupting DGC‐associated signalling pathways [9, 10]." }
  ]

def drug_deflazacort_chronicMuscleInflammation : Statement where
  id := "drug_deflazacort_chronicMuscleInflammation"
  text := "deflazacort lowers chronic muscle inflammation (glucocorticoid receptor agonist)"
  claim := .effect deflazacort .neg (.process s_chronicMuscleInflammation)
  evidence := [
    { pmid := 30745312, year := 2019, kind := .inVitro, polarity := .supports, note := "Together, our in vitro data indicate that vamorolone, prednisolone, and deflazacort all possess a GR-dependent ability to inhibit inflammatory signaling in muscle, immune, and heart cells." }
  ]

def drug_vamorolone_chronicMuscleInflammation : Statement where
  id := "drug_vamorolone_chronicMuscleInflammation"
  text := "vamorolone lowers chronic muscle inflammation (NF-kB inhibition by the glucocorticoid receptor)"
  claim := .effect vamorolone .neg (.process s_chronicMuscleInflammation)
  evidence := [
    { pmid := 30745312, year := 2019, kind := .inVitro, polarity := .supports, note := "Together, our in vitro data indicate that vamorolone, prednisolone, and deflazacort all possess a GR-dependent ability to inhibit inflammatory signaling in muscle, immune, and heart cells." }
  ]

def drug_eteplirsen_exonSkipping : Statement where
  id := "drug_eteplirsen_exonSkipping"
  text := "eteplirsen raises DMD exon skipping (exon 51, RNA splicing)"
  claim := .effect eteplirsen .pos (.process s_dmdASODirectedExonSkipping)
  evidence := [
    { pmid := 34145432, year := 2021, kind := .review, polarity := .supports, note := "This technology is used in eteplirsen, a 30 nt ASO approved for treatment of Duchenne muscular dystrophy, which induces the skipping of exon 51 of dystrophin pre-mRNA in muscle cells, thereby removing a premature stop codon in a subset of eligible patients." },
    { pmid := 41898615, year := 2026, kind := .review, polarity := .supports, note := "Biopsies from Eteplirsen-treated patients showed clear levels of exon skipping and increased dystrophin production." },
    { pmid := 42324661, year := 2026, kind := .review, polarity := .supports, note := "Eteplirsen developed by Sarepta Therapeutics was the first exon-skipping ASO to receive FDA approval in 2016. It is designed to hybridize to and induce the skipping of exon 51." },
    { pmid := 42495247, year := 2026, kind := .observational, polarity := .supports, note := "Eteplirsen is designed to bind (or hybridize) to exon 51 of the DMD gene, causing this section to be skipped during splicing." }
  ]

def drug_golodirsen_exonSkipping : Statement where
  id := "drug_golodirsen_exonSkipping"
  text := "golodirsen raises DMD exon skipping (exon 53, RNA splicing)"
  claim := .effect golodirsen .pos (.process s_dmdASODirectedExonSkipping)
  evidence := [
    { pmid := 39614336, year := 2024, kind := .inVitro, polarity := .supports, note := "We found that golodirsen promoted exon skipping in all 25 treated patients’ cells with a range of efficiency between 13 and 86.16% and an average of 54.50% (Fig. 1A)." },
    { pmid := 41898615, year := 2026, kind := .review, polarity := .supports, note := "Golodirsen (Sarepta Therapeutics) is a PMO designed to induce skipping of exon 53 in the DMD gene, and theoretically, 7.7% of DMD patients would benefit from Golodirsen [28]. The drug received conditional approval from the FDA in 2019, supported by results from a phase 1/2 clinical trial (NCT02310906), which reported 18.95% exon 53 skipping, 1.02% dystrophin protein restoration, and 10.47% dystrophin-positive fibers after 48 weeks of therapy." },
    { pmid := 42324661, year := 2026, kind := .review, polarity := .supports, note := "In part 2, an open-label extension included the original 12 participants plus 13 additional patients (total n = 25), all receiving 30 mg/kg of golodirsen weekly for up to 168 weeks. The drug was well-tolerated, with a short plasma half-life of 3–6 hours even at the 30 mg/kg dose. By week 48, the mean level of exon skipping reached 18.95%, while the mean dystrophin level measured by Western blot reached 1.019% of normal, representing an approximate 16-fold rise from baseline [41]." },
    { pmid := 42974066, year := 2026, kind := .review, polarity := .supports, note := "Golodirsen is a PMO ASO administered by weekly intravenous infusion. It promotes exon 53 skipping during pre-mRNA splicing, thereby restoring the reading frame of the dystrophin transcript and enabling the production of a truncated but functional dystrophin protein." }
  ]

def drug_viltolarsen_exonSkipping : Statement where
  id := "drug_viltolarsen_exonSkipping"
  text := "viltolarsen raises DMD exon skipping (exon 53, RNA splicing)"
  claim := .effect viltolarsen .pos (.process s_dmdASODirectedExonSkipping)
  evidence := [
    { pmid := 32519222, year := 2020, kind := .review, polarity := .supports, note := "Viltolarsen binds to exon 53 of the dystrophin mRNA precursor and restores the amino acid open-reading frame by skipping exon 53, resulting in the production of a shortened dystrophin protein that contains essential functional portions." }
  ]

def drug_casimersen_exonSkipping : Statement where
  id := "drug_casimersen_exonSkipping"
  text := "casimersen raises DMD exon skipping (exon 45, RNA splicing)"
  claim := .effect casimersen .pos (.process s_dmdASODirectedExonSkipping)
  evidence := [
    { pmid := 41898615, year := 2026, kind := .review, polarity := .supports, note := "Casimersen (Amondys 45, Sarepta Therapeutics) is a PMO exon-skipping therapy targeting exon 45 of the DMD gene. The drug received FDA conditional approval in 2021, following evidence from a randomized, double-blind, placebo-controlled phase 1/2 trial (NCT02530905) [54]. After 48 weeks of treatment, patients demonstrated significant molecular improvements, including increases in exon 45 skipping from 0.41% to 2.02%, dystrophin expression from 0.93% to 1.74%, and dystrophin-positive fibers from 6.46% to 15.26%." },
    { pmid := 42324661, year := 2026, kind := .review, polarity := .supports, note := "Notably, an interim analysis of this trial at week 48 served as the primary basis for the FDA’s accelerated approval of casimersen in 2021; the analysis demonstrated biomarker improvement – with all 27 patients in the casimersen group exhibiting exon 45 skipping and an increase in dystrophin protein levels from 0.93% to 1.74% [61,62]." }
  ]

def drug_ataluren_dystrophinExpression : Statement where
  id := "drug_ataluren_dystrophinExpression"
  text := "ataluren raises dystrophin translation (readthrough of premature stop codons)"
  claim := .effect ataluren .pos (.process s_restoredInFrameDMDTranscriptAndDystrophinExpression)
  evidence := [
    { pmid := 25193627, year := 2014, kind := .review, polarity := .supports, note := "Ataluren appears to allow cellular machinery to read through premature stop codons in mRNA, enabling the translation process to produce full-length, functional proteins." },
    { pmid := 27702906, year := 2016, kind := .inVitro, polarity := .supports, note := "We find that ataluren's likely target is the ribosome and that it produces full-length protein by promoting insertion of near-cognate tRNAs at the site of the nonsense codon without apparent effects on transcription, mRNA processing, mRNA stability, or protein stability." }
  ]

def drug_givinostat_fibrofattyMuscleReplacement : Statement where
  id := "drug_givinostat_fibrofattyMuscleReplacement"
  text := "givinostat lowers fibrofatty muscle replacement (histone deacetylase inhibition)"
  claim := .effect givinostat .neg (.phenotype s_fibrofattyMuscleReplacement)
  evidence := [
    { pmid := 33602943, year := 2021, kind := .review, polarity := .supports, note := "Givinostat was tested in a small open-label study, where treatment reduced fibrosis in all patients based on muscle biopsies taken before and after the clinical trial217." },
    { pmid := 34875199, year := 2021, kind := .review, polarity := .supports, note := "Preclinical trials on mdx mice showed that HDAC inhibitors such as trichostatin A (TSA) or givinostat reduce fibrosis and promote muscle regeneration and function [121–123]. A phase 2 clinical trial also showed that givinostat induces a reduction in fibrosis in DMD boys [124]." },
    { pmid := 42161423, year := 2026, kind := .review, polarity := .supports, note := "Givinostat, an approved first-in-class histone deacetylase (HDAC) inhibitor for use in DMD, has been shown to slow the rate of progression of muscle weakness and fibro-fatty replacement in skeletal muscle compared with matched historical controls.10" },
    { pmid := 42400221, year := 2026, kind := .review, polarity := .supports, note := "Givinostat treatment in mdx animals reduced necrosis (EBD+ areas), increased myofibres size, reduced inflammation (MPO staining), fibrosis (calculated on Masson trichrome staining) and ameliorated fatigue resistance of animals in the treadmill test [61]." },
    { pmid := 42864443, year := 2026, kind := .mechanistic, polarity := .supports, note := "The pan-HDAC inhibitor, Givinostat, has been recently approved for its clinical use in patients with DMD (Mozzetta et al, 2024). Use of this drug improves muscle function and suppresses muscle atrophy, fibrosis, and fatty degeneration in both mdx mice models and DMD patients (Bettica et al, 2016; Consalvi et al, 2013; Mercuri et al, 2024; Minetti et al, 2006)." },
    { pmid := 42939999, year := 2026, kind := .review, polarity := .supports, note := "In an early clinical study of 20 ambulant boys with DMD receiving stable corticosteroid treatment, more than 12 months of givinostat therapy increased the fraction of muscle tissue in biopsy specimens while reducing fibrosis, tissue necrosis, and fatty replacement [83]." }
  ]

def drug_delandistrogene_dystrophinDeficiency : Statement where
  id := "drug_delandistrogene_dystrophinDeficiency"
  text := "delandistrogene moxeparvovec lowers dystrophin deficiency (expresses micro-dystrophin in muscle)"
  claim := .effect delandistrogene .neg (.phenotype s_dystrophinDeficiency)
  evidence := [
    { pmid := 32539076, year := 2020, kind := .observational, polarity := .supports, note := "This trial showed rAAVrh74.MHCK7.micro-dystrophin to be well tolerated and have minimal adverse events; the safe delivery of micro-dystrophin transgene; the robust expression and correct localization of micro-dystrophin protein; and improvements in creatine kinase levels and NSAA scores." },
    { pmid := 37670674, year := 2023, kind := .mechanistic, polarity := .supports, note := "rAAVrh74.MHCK7.micro-dystrophin provided the most robust transgene expression and significantly increased specific force output in the tibialis anterior muscle." },
    { pmid := 42237476, year := 2026, kind := .observational, polarity := .supports, note := "Early‐phase and phase 3 clinical studies demonstrated a manageable safety profile for delandistrogene moxeparvovec with robust micro‐dystrophin expression up to 64 weeks post‐treatment [7, 8, 9, 10, 11]." },
    { pmid := 42384320, year := 2026, kind := .observational, polarity := .supports, note := "In patients with Duchenne muscular dystrophy (DMD), the gene transfer therapy delandistrogene moxeparvovec delivers a functional form of dystrophin, which has been shown to stabilize or slow disease progression." },
    { pmid := 42396397, year := 2026, kind := .review, polarity := .supports, note := "For this outcome, delandistrogene moxeparvovec demonstrated a statistically significant increase in muscle dystrophin content compared with the control group (MD: 28.39%, 95% CI 15.39–41.39; I2 = 0.0%; p < 0.01) (additional data are listed in eFigure 3)." },
    { pmid := 42840036, year := 2026, kind := .review, polarity := .supports, note := "The first substantial systemic advance came with delandistrogene moxeparvovec, which uses an rAAVrh74 capsid and the MHCK7 promoter to drive microdystrophin expression (Mendell et al., 2020). In an early-phase setting it achieved body-wide intravenous administration with microdystrophin detectable in post-treatment biopsies, reduced serum creatine kinase, and NSAA trajectories numerically more favourable than matched natural-history data, in a small uncontrolled cohort (Mendell et al., 2020), establishing that clinically relevant systemic delivery was achievable in patients." }
  ]

end BioLean.Diseases.DuchenneMuscularDystrophy
