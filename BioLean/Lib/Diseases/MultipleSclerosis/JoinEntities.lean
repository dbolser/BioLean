import BioLean
import BioLean.Lib.Diseases.MultipleSclerosis

/-!
# Entities for joining multiple sclerosis's checklist items to its model (task G3.17m)

One entity per linked checklist gene or drug the DisMech skeleton lacks, for
`data/evidence/multiple_sclerosis_join_links.json`. Steps, symptoms and the skeleton's genes come from
`BioLean/Lib/Diseases/MultipleSclerosis.lean`.
-/

namespace BioLean.Diseases.MultipleSclerosis

-- Checklist genes placed on a step by curated GO (scripts/diseases/gene_steps.py links).
def g_cblb : Entity .gene := ⟨"HGNC:1542", "CBLB"⟩
def g_cd5 : Entity .gene := ⟨"HGNC:1685", "CD5"⟩
def g_cd86 : Entity .gene := ⟨"HGNC:1705", "CD86"⟩
def g_gata3 : Entity .gene := ⟨"HGNC:4172", "GATA3"⟩
def g_il12a : Entity .gene := ⟨"HGNC:5969", "IL12A"⟩
def g_tagap : Entity .gene := ⟨"HGNC:15669", "TAGAP"⟩
def g_tnfsf14 : Entity .gene := ⟨"HGNC:11930", "TNFSF14"⟩

-- Checklist treatments placed on step 1 (Demyelination) (task G3.17g-a-next-2).
def alemtuzumab : Entity .chemical := ⟨"CHEMBL.COMPOUND:CHEMBL1201587", "alemtuzumab"⟩
def cladribine : Entity .chemical := ⟨"CHEMBL.COMPOUND:CHEMBL1619", "cladribine"⟩
def corticotropin : Entity .chemical := ⟨"CHEMBL.COMPOUND:CHEMBL1201610", "corticotropin"⟩
def daclizumab : Entity .chemical := ⟨"CHEMBL.COMPOUND:CHEMBL1201605", "daclizumab"⟩
def dexamethasone : Entity .chemical := ⟨"CHEMBL.COMPOUND:CHEMBL384467", "dexamethasone"⟩
def dimethylFumarate : Entity .chemical := ⟨"CHEMBL.COMPOUND:CHEMBL2107333", "dimethyl fumarate"⟩
def diroximelFumarate : Entity .chemical := ⟨"CHEMBL.COMPOUND:CHEMBL3989944", "diroximel fumarate"⟩
def fingolimod : Entity .chemical := ⟨"CHEMBL.COMPOUND:CHEMBL314854", "fingolimod"⟩
def glatiramerAcetate : Entity .chemical := ⟨"CHEMBL.COMPOUND:CHEMBL1201507", "glatiramer acetate"⟩
def interferonBeta1a : Entity .chemical := ⟨"CHEMBL.COMPOUND:CHEMBL1201562", "interferon beta-1a"⟩
def interferonBeta1b : Entity .chemical := ⟨"CHEMBL.COMPOUND:CHEMBL1201563", "interferon beta-1b"⟩
def methylprednisolone : Entity .chemical := ⟨"CHEMBL.COMPOUND:CHEMBL650", "methylprednisolone"⟩
def methylprednisoloneHemisuccinate : Entity .chemical := ⟨"CHEMBL.COMPOUND:CHEMBL1201265", "methylprednisolone hemisuccinate"⟩
def mitoxantrone : Entity .chemical := ⟨"CHEMBL.COMPOUND:CHEMBL58", "mitoxantrone"⟩
def monomethylFumarate : Entity .chemical := ⟨"CHEMBL.COMPOUND:CHEMBL589586", "monomethyl fumarate"⟩
def natalizumab : Entity .chemical := ⟨"CHEMBL.COMPOUND:CHEMBL1201607", "natalizumab"⟩
def ocrelizumab : Entity .chemical := ⟨"CHEMBL.COMPOUND:CHEMBL2108041", "ocrelizumab"⟩
def ofatumumab : Entity .chemical := ⟨"CHEMBL.COMPOUND:CHEMBL1201836", "ofatumumab"⟩
def ozanimod : Entity .chemical := ⟨"CHEMBL.COMPOUND:CHEMBL3707247", "ozanimod"⟩
def peginterferonBeta1a : Entity .chemical := ⟨"CHEMBL.COMPOUND:CHEMBL2108677", "peginterferon beta-1a"⟩
def ponesimod : Entity .chemical := ⟨"CHEMBL.COMPOUND:CHEMBL1096146", "ponesimod"⟩
def prednisolone : Entity .chemical := ⟨"CHEMBL.COMPOUND:CHEMBL131", "prednisolone"⟩
def prednisone : Entity .chemical := ⟨"CHEMBL.COMPOUND:CHEMBL635", "prednisone"⟩
def siponimod : Entity .chemical := ⟨"CHEMBL.COMPOUND:CHEMBL2336071", "siponimod"⟩
def teriflunomide : Entity .chemical := ⟨"CHEMBL.COMPOUND:CHEMBL973", "teriflunomide"⟩

end BioLean.Diseases.MultipleSclerosis
