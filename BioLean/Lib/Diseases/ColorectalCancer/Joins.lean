import BioLean.Lib.Diseases.ColorectalCancer.JoinStatements
import BioLean.Lib.Diseases.ColorectalCancer.Statements

/-! Rendered by `scripts/diseases/render_joins.py` from `data/evidence/colorectal_cancer_join_links.json`. Do not edit by hand.
One derivation per checklist gene, treatment or symptom whose link has a statement (tasks G3.8, G3.13). -/

namespace BioLean.Diseases.ColorectalCancer
open Derivation

-- gene_AMER1_wntAndRASPathwayCooperation: no statement, no join.
def join_gene_APC_wntAndRASPathwayCooperation : Derivation (.effect g_apc .neg (.phenotype s_wntAndRASPathwayCooperation)) := lit gene_APC_wntAndRASPathwayCooperation
def join_gene_AXIN2_emtLinkedInvasiveDissemination : Derivation (.effect g_axin2 .pos (.phenotype s_emtLinkedInvasiveDissemination)) := lit gene_AXIN2_emtLinkedInvasiveDissemination
def join_gene_BMP2_emtLinkedInvasiveDissemination : Derivation (.effect g_bmp2 .pos (.phenotype s_emtLinkedInvasiveDissemination)) := lit gene_BMP2_emtLinkedInvasiveDissemination
def join_gene_BMP4_angiogenicRemodeling : Derivation (.effect g_bmp4 .pos (.process s_angiogenicRemodeling)) := lit gene_BMP4_angiogenicRemodeling
-- gene_BRAF_wntAndRASPathwayCooperation: no statement, no join.
def join_gene_BRCA1_angiogenicRemodeling : Derivation (.effect g_brca1 .pos (.process s_angiogenicRemodeling)) := lit gene_BRCA1_angiogenicRemodeling
def join_gene_CTNNB1_wntAndRASPathwayCooperation : Derivation (.effect g_ctnnb1 .pos (.phenotype s_wntAndRASPathwayCooperation)) := lit gene_CTNNB1_wntAndRASPathwayCooperation
-- gene_DUSP10_wntAndRASPathwayCooperation: no statement, no join.
-- gene_EP300_wntAndRASPathwayCooperation: no statement, no join.
def join_gene_ERBB2_pi3kAktMTORActivationUnderChemotherapeuticStress : Derivation (.effect g_erbb2 .pos (.process s_pi3kAktMTORActivationUnderChemotherapeuticStress)) := lit gene_ERBB2_pi3kAktMTORActivationUnderChemotherapeuticStress
def join_gene_FBXO11_emtLinkedInvasiveDissemination : Derivation (.effect g_fbxo11 .neg (.phenotype s_emtLinkedInvasiveDissemination)) := lit gene_FBXO11_emtLinkedInvasiveDissemination
def join_gene_FGFR2_angiogenicRemodeling : Derivation (.effect g_fgfr2 .pos (.process s_angiogenicRemodeling)) := lit gene_FGFR2_angiogenicRemodeling
def join_gene_FGFR3_pi3kAktMTORActivationUnderChemotherapeuticStress : Derivation (.effect g_fgfr3 .pos (.process s_pi3kAktMTORActivationUnderChemotherapeuticStress)) := lit gene_FGFR3_pi3kAktMTORActivationUnderChemotherapeuticStress
def join_gene_FLCN_pi3kAktMTORActivationUnderChemotherapeuticStress : Derivation (.effect g_flcn .neg (.process s_pi3kAktMTORActivationUnderChemotherapeuticStress)) := lit gene_FLCN_pi3kAktMTORActivationUnderChemotherapeuticStress
-- gene_NRAS_wntAndRASPathwayCooperation: no statement, no join.
def join_gene_PIK3CA_pi3kAktMTORActivationUnderChemotherapeuticStress : Derivation (.effect g_pik3ca .pos (.process s_pi3kAktMTORActivationUnderChemotherapeuticStress)) := lit gene_PIK3CA_pi3kAktMTORActivationUnderChemotherapeuticStress
-- gene_PTGER4_wntAndRASPathwayCooperation: no statement, no join.
def join_gene_SH2B3_pi3kAktMTORActivationUnderChemotherapeuticStress : Derivation (.effect g_sh2b3 .neg (.process s_pi3kAktMTORActivationUnderChemotherapeuticStress)) := lit gene_SH2B3_pi3kAktMTORActivationUnderChemotherapeuticStress
def join_gene_SMAD4_adenomaCarcinomaSequence : Derivation (.effect g_smad4 .neg (.phenotype s_adenomaCarcinomaSequence)) := lit gene_SMAD4_adenomaCarcinomaSequence
def join_gene_SMAD7_seedAndSoilMicroenvironmentSupport : Derivation (.effect g_smad7 .neg (.process s_seedAndSoilMicroenvironmentSupport)) := lit gene_SMAD7_seedAndSoilMicroenvironmentSupport
def join_gene_TGFBR2_angiogenicRemodeling : Derivation (.effect g_tgfbr2 .pos (.process s_angiogenicRemodeling)) := lit gene_TGFBR2_angiogenicRemodeling
-- drug_bevacizumab_angiogenicRemodeling: a treatment stated directly on its target; the statement is the join.
-- drug_aflibercept_angiogenicRemodeling: a treatment stated directly on its target; the statement is the join.
-- drug_fruquintinib_angiogenicRemodeling: a treatment stated directly on its target; the statement is the join.
-- drug_regorafenib_angiogenicRemodeling: a treatment stated directly on its target; the statement is the join.
-- drug_cetuximab_wntAndRASPathwayCooperation: a treatment stated directly on its target; the statement is the join.
-- drug_panitumumab_wntAndRASPathwayCooperation: a treatment stated directly on its target; the statement is the join.
-- drug_encorafenib_wntAndRASPathwayCooperation: a treatment stated directly on its target; the statement is the join.
-- drug_panitumumab_pi3kAktMTORActivationUnderChemotherapeuticStress: a treatment stated directly on its target; the statement is the join.
-- drug_cetuximab_pi3kAktMTORActivationUnderChemotherapeuticStress: a treatment stated directly on its target; the statement is the join.
def join_gene_MLH1_mismatchRepair :=
  viaProcess (lit gene_MLH1_mismatchRepair) (lit st_mismatchRepair_adenomaCarcinomaSequence)
def join_gene_MLH3_mismatchRepair :=
  viaProcess (lit gene_MLH3_mismatchRepair) (lit st_mismatchRepair_adenomaCarcinomaSequence)
def join_gene_MSH2_mismatchRepair :=
  viaProcess (lit gene_MSH2_mismatchRepair) (lit st_mismatchRepair_adenomaCarcinomaSequence)
def join_gene_MSH6_mismatchRepair :=
  viaProcess (lit gene_MSH6_mismatchRepair) (lit st_mismatchRepair_adenomaCarcinomaSequence)
def join_gene_PMS2_mismatchRepair :=
  viaProcess (lit gene_PMS2_mismatchRepair) (lit st_mismatchRepair_adenomaCarcinomaSequence)
def join_gene_EPCAM_mismatchRepair :=
  viaProcess (lit gene_EPCAM_mismatchRepair) (lit st_mismatchRepair_adenomaCarcinomaSequence)
def join_gene_TP53_adenomaCarcinomaSequence : Derivation (.effect g_tp53 .neg (.phenotype s_adenomaCarcinomaSequence)) := lit gene_TP53_adenomaCarcinomaSequence
def join_gene_MUTYH_adenomaCarcinomaSequence : Derivation (.effect g_mutyh .neg (.phenotype s_adenomaCarcinomaSequence)) := lit gene_MUTYH_adenomaCarcinomaSequence
def join_gene_POLE_adenomaCarcinomaSequence : Derivation (.effect g_pole .neg (.phenotype s_adenomaCarcinomaSequence)) := lit gene_POLE_adenomaCarcinomaSequence
def join_gene_POLD1_adenomaCarcinomaSequence : Derivation (.effect g_pold1 .neg (.phenotype s_adenomaCarcinomaSequence)) := lit gene_POLD1_adenomaCarcinomaSequence

end BioLean.Diseases.ColorectalCancer
