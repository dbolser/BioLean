import BioLean
import BioLean.Lib.Diseases.ChronicGranulomatousDisease.JoinEntities

/-! Rendered by `scripts/evidence/link_evidence.py` from `data/evidence/chronic_granulomatous_disease/joins/marks.tsv`. Do not edit by hand.
Only quotes the checker marked sound are used; each note is the quote, found word for word in
the cited paper. No person has checked these marks. -/

namespace BioLean.Diseases.ChronicGranulomatousDisease

def gene_CYBB_nadphOxidaseAssemblyFailure : Statement where
  id := "gene_CYBB_nadphOxidaseAssemblyFailure"
  text := "CYBB lowers NADPH oxidase (NOX2) complex assembly failure (gp91phox, NOX2 is a subunit of the phagocyte oxidase)"
  claim := .effect g_cybb .neg (.phenotype s_nadphOxidaseNOX2ComplexAssemblyFailure)
  evidence := [
    { pmid := 15338276, year := 2004, kind := .inVitro, polarity := .supports, note := "The His303Asn/Pro304Arg gp91 phox transgenic PLB-985 cells exactly mimic the phenotype of the neutrophils of the X(+) CGD patient. The His303Asn mutation is sufficient to inhibit oxidase activity in intact cells and in a broken cell system, whereas in the Pro304Arg mutant, residual activity suggests that the Pro304Arg substitution is less devastating to oxidase activity than the His303Asn mutation." },
    { pmid := 24494191, year := 2014, kind := .mechanistic, polarity := .supports, note := "As a proof that Nox2-KO mice lack the ability to generate ROS in a manner similar to X-linked CGD patients (i.e. Nox2 defects), we stimulated white blood cells with 5 µM phorbol-12-myristate-13-acetate (PMA) and showed that neutrophils derived from Nox2-KO mice failed to generate ROS (Fig. 1B)." },
    { pmid := 36241643, year := 2022, kind := .review, polarity := .supports, note := "The putative oxygen reduction center in NOX2 is located between the outer heme 7-propionate group and three highly conserved positively charged residues (Fig. 1d), where an Arg54Ser mutation in CGD patients renders NOX2 non-functional38, identifying a key role for this residue in supporting superoxide generation." },
    { pmid := 37379662, year := 2023, kind := .review, polarity := .supports, note := "The most prominent clinical manifestation of NOX2-deficiency in humans is the high susceptibility to a number of specific pathogens due to impaired production of microbicidal ROS in phagocytes." }
  ]

def gene_CYBA_nadphOxidaseAssemblyFailure : Statement where
  id := "gene_CYBA_nadphOxidaseAssemblyFailure"
  text := "CYBA lowers NADPH oxidase (NOX2) complex assembly failure (p22phox is a subunit of the phagocyte oxidase)"
  claim := .effect g_cyba .neg (.phenotype s_nadphOxidaseNOX2ComplexAssemblyFailure)
  evidence := [
    { pmid := 34205998, year := 2021, kind := .review, polarity := .supports, note := "NOX1 activity requires p22phox, NOXO1, NOXA1 and the small GTPase Rac; NOX2 requires p22phox, p47phox, p67phox and Rac." },
    { pmid := 42758005, year := 2026, kind := .review, polarity := .supports, note := "Most alleles cause loss of p22phox expression, leading to secondary loss of gp91phox and complete absence of NADPH oxidase activity." },
    { pmid := 43025341, year := 2026, kind := .mechanistic, polarity := .supports, note := "Consistent with impaired NADPH oxidase function, leukocytes from p22phoxKO mice exhibited markedly reduced LPS-induced superoxide generation, as assessed by electron paramagnetic resonance (EPR) spectroscopy, accompanied by loss of p22phox and reduced NOX2 protein abundance (Supplementary Fig. 2)." }
  ]

def gene_NCF1_nadphOxidaseAssemblyFailure : Statement where
  id := "gene_NCF1_nadphOxidaseAssemblyFailure"
  text := "NCF1 lowers NADPH oxidase (NOX2) complex assembly failure (p47phox is a subunit of the phagocyte oxidase)"
  claim := .effect g_ncf1 .neg (.phenotype s_nadphOxidaseNOX2ComplexAssemblyFailure)
  evidence := [
    { pmid := 2547247, year := 1989, kind := .inVitro, polarity := .supports, note := "A 47-kilodalton neutrophil cytosol factor (NCF-47k), required for activation of nicotinamide adenine dinucleotide phosphate (NADPH) oxidase superoxide (O2-.) production, is absent in most patients with autosomal recessive chronic granulomatous disease (AR-CGD)." },
    { pmid := 42637892, year := 2026, kind := .review, polarity := .supports, note := "Upon activation, p47phox [Neutrophil Cytosolic Factor 1 (NCF1)] interacts with p67phox(NCF2), p40phox(NCF4), and the small GTPase Rac2, driving the production of superoxide radicals." },
    { pmid := 42656715, year := 2026, kind := .review, polarity := .supports, note := "The phagocyte NADPH oxidase (NOX2) complex is the primary source of ROS in neutrophils, and its activation is critically dependent on the cytosolic subunit p47phox. Studies have shown that p47phox-/- smooth muscle cells exhibit reduced superoxide production and a diminished proliferative response to growth factors." },
    { pmid := 42758005, year := 2026, kind := .review, polarity := .supports, note := "Studies in cell-free systems showed that the cytosolic subunits p47phox and p67phox, encoded by NCF1 and NCF2, respectively, together with the small GTPase RAC2, were essential for activation of the phagocyte NADPH oxidase (17, 18, 19)." }
  ]

def gene_NCF2_nadphOxidaseAssemblyFailure : Statement where
  id := "gene_NCF2_nadphOxidaseAssemblyFailure"
  text := "NCF2 lowers NADPH oxidase (NOX2) complex assembly failure (p67phox is a subunit of the phagocyte oxidase)"
  claim := .effect g_ncf2 .neg (.phenotype s_nadphOxidaseNOX2ComplexAssemblyFailure)
  evidence := [
    { pmid := 8280052, year := 1993, kind := .inVitro, polarity := .supports, note := "It consists of a membrane-bound flavocytochrome b that lies dormant until activated by the translocation to the plasma membrane of cytosolic proteins, p47phox (phox for phagocyte oxidase), p67phox and p21rac, a small GTP-binding protein." },
    { pmid := 12716910, year := 2003, kind := .inVitro, polarity := .supports, note := "The cytochrome becomes activated by interacting with the adaptor proteins p47phox and p67phox as well as the small GTPase Rac." },
    { pmid := 41115068, year := 2025, kind := .mechanistic, polarity := .supports, note := "We have previously reported that, relative to salt-sensitive wild-type littermates, SSp67phox−/− rats (which are unable to generate superoxide via NADPH-oxidase) have an attenuated hypertensive response, reduced renal injury and maintained glomerular filtration rate (GFR) when fed a high-salt diet5,9." },
    { pmid := 42758005, year := 2026, kind := .review, polarity := .supports, note := "P67phox, encoded by NCF2, is one of the cytosolic regulatory subunits of the phagocyte NADPH oxidase complex. It is essential for enzyme activation." }
  ]

def gene_NCF4_nadphOxidaseAssemblyFailure : Statement where
  id := "gene_NCF4_nadphOxidaseAssemblyFailure"
  text := "NCF4 lowers NADPH oxidase (NOX2) complex assembly failure (p40phox is a subunit of the phagocyte oxidase)"
  claim := .effect g_ncf4 .neg (.phenotype s_nadphOxidaseNOX2ComplexAssemblyFailure)
  evidence := [
    { pmid := 42405795, year := 2026, kind := .review, polarity := .supports, note := "Subsequent studies further reported that NOX2 functional activation relies on a multi-subunit assembly system, successively identifying major components, including the membrane subunit p22phox [16] and cytosolic regulatory subunits p47phox, p67phox, p40phox, and the small GTPase Rac [17–20]." },
    { pmid := 42758005, year := 2026, kind := .review, polarity := .supports, note := "P40phox-deficient neutrophils and monocytes had low to normal levels of DHR staining in tests performed after PMA stimulation, whereas ROS production was much lower in response to S. aureus or E. coli (Table 2) (110, 111, 115)." }
  ]

def gene_CYBC1_failedRespiratoryBurst : Statement where
  id := "gene_CYBC1_failedRespiratoryBurst"
  text := "CYBC1 lowers failed respiratory burst and ROS deficiency (EROS is needed for gp91phox and p22phox expression)"
  claim := .effect g_cybc1 .neg (.phenotype s_failedRespiratoryBurstAndROSDeficiency)
  evidence := [
    { pmid := 30361506, year := 2018, kind := .observational, polarity := .supports, note := "We show that homozygosity for p.Tyr2Ter results in complete loss of CYBC1, and reduced expression of gp91phox, NADPH oxidase’s main subunit, leading to an impaired oxidative burst." }
  ]

def drug_interferonGamma1b_impairedMicrobialKilling : Statement where
  id := "drug_interferonGamma1b_impairedMicrobialKilling"
  text := "interferon gamma-1b lowers impaired microbial killing and recurrent infection (prophylaxis cuts serious infections)"
  claim := .effect interferonGamma1b .neg (.phenotype s_impairedMicrobialKillingAndRecurrentInfection)
  evidence := [
    { pmid := 1846940, year := 1991, kind := .observational, polarity := .supports, note := "For patients with chronic granulomatous disease, interferon gamma therapy is an effective and well-tolerated treatment that reduces the frequency of serious infections." },
    { pmid := 40674716, year := 2025, kind := .observational, polarity := .supports, note := "Prophylactic immunotherapy with recombinant human interferon gamma (rIFN-γ) has been found to reduce the relative risk of developing serious infections in patients with CGD by 67%." }
  ]

end BioLean.Diseases.ChronicGranulomatousDisease
