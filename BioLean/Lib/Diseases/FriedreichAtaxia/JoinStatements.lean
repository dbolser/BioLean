import BioLean
import BioLean.Lib.Diseases.FriedreichAtaxia.JoinEntities

/-! Rendered by `scripts/evidence/link_evidence.py` from `data/evidence/friedreich_ataxia/joins/marks.tsv`. Do not edit by hand.
Only quotes the checker marked sound are used; each note is the quote, found word for word in
the cited paper. No person has checked these marks. -/

namespace BioLean.Diseases.FriedreichAtaxia

def drug_omaveloxolone_mitochondrialBioenergeticFailureAndOxidativeStress : Statement where
  id := "drug_omaveloxolone_mitochondrialBioenergeticFailureAndOxidativeStress"
  text := "omaveloxolone lowers mitochondrial bioenergetic failure and oxidative stress"
  claim := .effect omaveloxolone .neg (.phenotype s_mitochondrialBioenergeticFailureAndOxidativeStress)
  evidence := [
    { pmid := 42325926, year := 2026, kind := .inVitro, polarity := .supports, note := "By increasing Nrf2 activity, RTA-408 can reduce oxidative stress and inflammation in the tumor microenvironment, thereby reversing tumor-induced immune evasion and inhibiting tumor growth and metastasis (19)." },
    { pmid := 42621215, year := 2026, kind := .inVitro, polarity := .refutes, note := "RTA-408 increased the nuclear-to-cytoplasmic Nrf2 ratio and upregulated NQO1, HO-1, and SOD2 without significantly altering intracellular or mitochondrial reactive oxygen species levels." },
    { pmid := 43105379, year := 2026, kind := .observational, polarity := .supports, note := "Omaveloxolone activates the nuclear factor erythroid 2‐related factor 2 (Nrf2) pathway, enhancing mitochondrial function and cellular defense against oxidative stress." },
    { pmid := 43121619, year := 2026, kind := .inVitro, polarity := .refutes, note := "Flow cytometric analysis showed that bardoxolone and omaveloxolone increased DCFH-DA-associated ROS and MitoSOX fluorescence compared with UBM alone, whereas auranofin co-treatment attenuated these responses (Figures 6A,B; Supplementary Figures S5A,B)." }
  ]

def gene_FXN_frataxinDeficiencyAndIronSulfurClusterAssemblyDefect : Statement where
  id := "gene_FXN_frataxinDeficiencyAndIronSulfurClusterAssemblyDefect"
  text := "FXN lowers frataxin deficiency and iron-sulfur cluster assembly defect"
  claim := .effect g_fxn .neg (.phenotype s_frataxinDeficiencyAndIronSulfurClusterAssemblyDefect)
  evidence := [
    { pmid := 12785837, year := 2003, kind := .review, polarity := .supports, note := "Holo frataxin is also shown to mediate the transfer of iron from holo frataxin to nucleation sites for [2Fe-2S] cluster formation on ISU." },
    { pmid := 18160053, year := 2008, kind := .inVitro, polarity := .supports, note := "To verify if this occurs also in mammals, we silenced frataxin in HeLa cells. This caused a reduction of growth, inhibition of the activity of aconitase and superoxide dismutase-2 and reduction of cytosolic ferritins without alteration of mitochondrial iron content." },
    { pmid := 24971490, year := 2014, kind := .review, polarity := .supports, note := "Previous in vitro results revealed a role for human FXN in activating the cysteine desulfurase and Fe-S cluster biosynthesis activities of the Fe-S assembly complex." },
    { pmid := 29576242, year := 2018, kind := .review, polarity := .supports, note := "However, upon the addition of both l-cysteine and a reductant (either reduced FDX2 or DTT), Fe 2+ is released from FXN as consistent with Fe 2+ -FXN being the proximal source of iron for Fe-S cluster assembly." }
  ]

end BioLean.Diseases.FriedreichAtaxia
