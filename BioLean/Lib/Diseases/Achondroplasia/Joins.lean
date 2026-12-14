import BioLean.Lib.Diseases.Achondroplasia.JoinStatements

/-! Rendered by `scripts/diseases/render_joins.py` from `data/evidence/achondroplasia_join_links.json`. Do not edit by hand.
One derivation per checklist gene, treatment or symptom whose link has a statement (tasks G3.8, G3.13). -/

namespace BioLean.Diseases.Achondroplasia
open Derivation

-- drug_vosoritide_cnpNPR2CounterRegulationOfFGFR3MAPKSignaling: a treatment stated directly on its target; the statement is the join.
def join_gene_FGFR3_prolongedFGFR3SignalingInGrowthPlateChondrocytes : Derivation (.effect g_fgfr3 .pos (.phenotype s_prolongedFGFR3SignalingInGrowthPlateChondrocytes)) := lit gene_FGFR3_prolongedFGFR3SignalingInGrowthPlateChondrocytes

end BioLean.Diseases.Achondroplasia
