import BioLean.Lib.Diseases.ChronicGranulomatousDisease.JoinStatements

/-! Rendered by `scripts/diseases/render_joins.py` from `data/evidence/chronic_granulomatous_disease_join_links.json`. Do not edit by hand.
One derivation per checklist gene, treatment or symptom whose link has a statement (tasks G3.8, G3.13). -/

namespace BioLean.Diseases.ChronicGranulomatousDisease
open Derivation

def join_gene_CYBB_nadphOxidaseAssemblyFailure : Derivation (.effect g_cybb .neg (.phenotype s_nadphOxidaseNOX2ComplexAssemblyFailure)) := lit gene_CYBB_nadphOxidaseAssemblyFailure
def join_gene_CYBA_nadphOxidaseAssemblyFailure : Derivation (.effect g_cyba .neg (.phenotype s_nadphOxidaseNOX2ComplexAssemblyFailure)) := lit gene_CYBA_nadphOxidaseAssemblyFailure
def join_gene_NCF1_nadphOxidaseAssemblyFailure : Derivation (.effect g_ncf1 .neg (.phenotype s_nadphOxidaseNOX2ComplexAssemblyFailure)) := lit gene_NCF1_nadphOxidaseAssemblyFailure
def join_gene_NCF2_nadphOxidaseAssemblyFailure : Derivation (.effect g_ncf2 .neg (.phenotype s_nadphOxidaseNOX2ComplexAssemblyFailure)) := lit gene_NCF2_nadphOxidaseAssemblyFailure
def join_gene_NCF4_nadphOxidaseAssemblyFailure : Derivation (.effect g_ncf4 .neg (.phenotype s_nadphOxidaseNOX2ComplexAssemblyFailure)) := lit gene_NCF4_nadphOxidaseAssemblyFailure
def join_gene_CYBC1_failedRespiratoryBurst : Derivation (.effect g_cybc1 .neg (.phenotype s_failedRespiratoryBurstAndROSDeficiency)) := lit gene_CYBC1_failedRespiratoryBurst
-- drug_interferonGamma1b_impairedMicrobialKilling: a treatment stated directly on its target; the statement is the join.

end BioLean.Diseases.ChronicGranulomatousDisease
