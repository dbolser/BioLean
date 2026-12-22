import BioLean
import BioLean.Lib.Diseases.RheumatoidArthritis.SymptomEntities

/-!
# Entities for joining rheumatoid arthritis's checklist treatments and genes to its model (tasks G3.8c, G3.8d)

One chemical entity per checklist drug with a link in `data/evidence/rheumatoid_arthritis_join_links.json`,
carrying its ChEMBL compound id (`data/diseases/checklists/rheumatoid_arthritis/treatments.tsv`). The coverage
script finds a treatment by that id. Steps and symptoms come from `RheumatoidArthritis.lean` and
`SymptomEntities.lean`.
-/

namespace BioLean.Diseases.RheumatoidArthritis

def tolmetin : Entity .chemical := ⟨"CHEMBL.COMPOUND:CHEMBL1020", "tolmetin"⟩
def nabumetone : Entity .chemical := ⟨"CHEMBL.COMPOUND:CHEMBL1070", "nabumetone"⟩
def oxaprozin : Entity .chemical := ⟨"CHEMBL.COMPOUND:CHEMBL1071", "oxaprozin"⟩
def celecoxib : Entity .chemical := ⟨"CHEMBL.COMPOUND:CHEMBL118", "celecoxib"⟩
def diclofenac : Entity .chemical := ⟨"CHEMBL.COMPOUND:CHEMBL139", "diclofenac"⟩
def fenoprofen : Entity .chemical := ⟨"CHEMBL.COMPOUND:CHEMBL1297", "fenoprofen"⟩
def naproxen : Entity .chemical := ⟨"CHEMBL.COMPOUND:CHEMBL154", "naproxen"⟩
def sulindac : Entity .chemical := ⟨"CHEMBL.COMPOUND:CHEMBL15770", "sulindac"⟩
def meclofenamicAcid : Entity .chemical := ⟨"CHEMBL.COMPOUND:CHEMBL509", "meclofenamic acid"⟩
def ibuprofen : Entity .chemical := ⟨"CHEMBL.COMPOUND:CHEMBL521", "ibuprofen"⟩
def piroxicam : Entity .chemical := ⟨"CHEMBL.COMPOUND:CHEMBL527", "piroxicam"⟩
def ketoprofen : Entity .chemical := ⟨"CHEMBL.COMPOUND:CHEMBL571", "ketoprofen"⟩
def meloxicam : Entity .chemical := ⟨"CHEMBL.COMPOUND:CHEMBL599", "meloxicam"⟩
def indomethacin : Entity .chemical := ⟨"CHEMBL.COMPOUND:CHEMBL6", "indomethacin"⟩
def etodolac : Entity .chemical := ⟨"CHEMBL.COMPOUND:CHEMBL622", "etodolac"⟩
def valdecoxib : Entity .chemical := ⟨"CHEMBL.COMPOUND:CHEMBL865", "valdecoxib"⟩
def diflunisal : Entity .chemical := ⟨"CHEMBL.COMPOUND:CHEMBL898", "diflunisal"⟩
def aceclofenac : Entity .chemical := ⟨"CHEMBL.COMPOUND:CHEMBL93645", "aceclofenac"⟩
def methylprednisoloneHemisuccinate : Entity .chemical := ⟨"CHEMBL.COMPOUND:CHEMBL1201265", "methylprednisolone hemisuccinate"⟩
def dexamethasonePhosphoricAcid : Entity .chemical := ⟨"CHEMBL.COMPOUND:CHEMBL1201302", "dexamethasone phosphoric acid"⟩
def prednisolone : Entity .chemical := ⟨"CHEMBL.COMPOUND:CHEMBL131", "prednisolone"⟩
def methylprednisoloneAcetate : Entity .chemical := ⟨"CHEMBL.COMPOUND:CHEMBL1364144", "methylprednisolone acetate"⟩
def triamcinoloneAcetonide : Entity .chemical := ⟨"CHEMBL.COMPOUND:CHEMBL1504", "triamcinolone acetonide"⟩
def cortisoneAcetate : Entity .chemical := ⟨"CHEMBL.COMPOUND:CHEMBL1650", "cortisone acetate"⟩
def dexamethasone : Entity .chemical := ⟨"CHEMBL.COMPOUND:CHEMBL384467", "dexamethasone"⟩
def hydrocortisone : Entity .chemical := ⟨"CHEMBL.COMPOUND:CHEMBL389621", "hydrocortisone"⟩
def prednisone : Entity .chemical := ⟨"CHEMBL.COMPOUND:CHEMBL635", "prednisone"⟩
def methylprednisolone : Entity .chemical := ⟨"CHEMBL.COMPOUND:CHEMBL650", "methylprednisolone"⟩
def etanercept : Entity .chemical := ⟨"CHEMBL.COMPOUND:CHEMBL1201572", "etanercept"⟩
def adalimumab : Entity .chemical := ⟨"CHEMBL.COMPOUND:CHEMBL1201580", "adalimumab"⟩
def infliximab : Entity .chemical := ⟨"CHEMBL.COMPOUND:CHEMBL1201581", "infliximab"⟩
def certolizumabPegol : Entity .chemical := ⟨"CHEMBL.COMPOUND:CHEMBL1201831", "certolizumab pegol"⟩
def golimumab : Entity .chemical := ⟨"CHEMBL.COMPOUND:CHEMBL1201833", "golimumab"⟩
def tocilizumab : Entity .chemical := ⟨"CHEMBL.COMPOUND:CHEMBL1237022", "tocilizumab"⟩
def sarilumab : Entity .chemical := ⟨"CHEMBL.COMPOUND:CHEMBL2108730", "sarilumab"⟩
def anakinra : Entity .chemical := ⟨"CHEMBL.COMPOUND:CHEMBL1201570", "anakinra"⟩
def baricitinib : Entity .chemical := ⟨"CHEMBL.COMPOUND:CHEMBL2105759", "baricitinib"⟩
def tofacitinib : Entity .chemical := ⟨"CHEMBL.COMPOUND:CHEMBL221959", "tofacitinib"⟩
def filgotinib : Entity .chemical := ⟨"CHEMBL.COMPOUND:CHEMBL3301607", "filgotinib"⟩
def upadacitinib : Entity .chemical := ⟨"CHEMBL.COMPOUND:CHEMBL3622821", "upadacitinib"⟩
def hydroxychloroquine : Entity .chemical := ⟨"CHEMBL.COMPOUND:CHEMBL1535", "hydroxychloroquine"⟩
def methotrexate : Entity .chemical := ⟨"CHEMBL.COMPOUND:CHEMBL34259", "methotrexate"⟩
def sulfasalazine : Entity .chemical := ⟨"CHEMBL.COMPOUND:CHEMBL421", "sulfasalazine"⟩
def auranofin : Entity .chemical := ⟨"CHEMBL.COMPOUND:CHEMBL1366", "auranofin"⟩
def abatacept : Entity .chemical := ⟨"CHEMBL.COMPOUND:CHEMBL1201823", "abatacept"⟩
def leflunomide : Entity .chemical := ⟨"CHEMBL.COMPOUND:CHEMBL960", "leflunomide"⟩
def azathioprine : Entity .chemical := ⟨"CHEMBL.COMPOUND:CHEMBL1542", "azathioprine"⟩
def cyclosporine : Entity .chemical := ⟨"CHEMBL.COMPOUND:CHEMBL160", "cyclosporine"⟩
def rituximab : Entity .chemical := ⟨"CHEMBL.COMPOUND:CHEMBL1201576", "rituximab"⟩
def penicillamine : Entity .chemical := ⟨"CHEMBL.COMPOUND:CHEMBL1430", "penicillamine"⟩

/-! Checklist genes the DisMech skeleton lacks, placed on a step by their GO annotations (G3.8d,
`data/diseases/joins/gene_steps.tsv`). The coverage script finds a gene by its HGNC id. -/
def g_il12b : Entity .gene := ⟨"HGNC:5970", "IL12B"⟩
def g_il23r : Entity .gene := ⟨"HGNC:19100", "IL23R"⟩
def g_il12rb2 : Entity .gene := ⟨"HGNC:5972", "IL12RB2"⟩
def g_gata3 : Entity .gene := ⟨"HGNC:4172", "GATA3"⟩
def g_irf5 : Entity .gene := ⟨"HGNC:6120", "IRF5"⟩
def g_tnfsf4 : Entity .gene := ⟨"HGNC:11934", "TNFSF4"⟩
def g_ccn4 : Entity .gene := ⟨"HGNC:12769", "CCN4"⟩
def g_icos : Entity .gene := ⟨"HGNC:5351", "ICOS"⟩
def g_nfkbia : Entity .gene := ⟨"HGNC:7797", "NFKBIA"⟩
def g_eomes : Entity .gene := ⟨"HGNC:3372", "EOMES"⟩

/-! Checklist genes placed on a step by their GO annotations in G3.8f (the step chosen where the gene's GO process
and its best-known action agree; `docs/g3-joins.md`, "G3.8f"). -/
def g_aire : Entity .gene := ⟨"HGNC:360", "AIRE"⟩
def g_ccr6 : Entity .gene := ⟨"HGNC:1607", "CCR6"⟩
def g_fcgr2a : Entity .gene := ⟨"HGNC:3616", "FCGR2A"⟩
def g_il13 : Entity .gene := ⟨"HGNC:5973", "IL13"⟩
def g_macir : Entity .gene := ⟨"HGNC:25052", "MACIR"⟩
def g_ptpn2 : Entity .gene := ⟨"HGNC:9650", "PTPN2"⟩
def g_traf3ip2 : Entity .gene := ⟨"HGNC:1343", "TRAF3IP2"⟩
def g_runx1 : Entity .gene := ⟨"HGNC:10471", "RUNX1"⟩

/-! Checklist genes placed on a step by hand in G3.8r (no curated GO row reaches a step; the step is what the
protein is known to do, one decision row each in `gene_link_decisions.tsv`; `docs/g3-joins.md`, "G3.8r"). -/
def g_tnfrsf1a : Entity .gene := ⟨"HGNC:11916", "TNFRSF1A"⟩
def g_cd40 : Entity .gene := ⟨"HGNC:11919", "CD40"⟩
def g_nfkbie : Entity .gene := ⟨"HGNC:7799", "NFKBIE"⟩
def g_tnip1 : Entity .gene := ⟨"HGNC:16903", "TNIP1"⟩
def g_ifngr2 : Entity .gene := ⟨"HGNC:5440", "IFNGR2"⟩
def g_ifnar2 : Entity .gene := ⟨"HGNC:5433", "IFNAR2"⟩
def g_sh2b3 : Entity .gene := ⟨"HGNC:29605", "SH2B3"⟩
def g_il2ra : Entity .gene := ⟨"HGNC:6008", "IL2RA"⟩
def g_bcl2l11 : Entity .gene := ⟨"HGNC:994", "BCL2L11"⟩

/-! Checklist genes with a moderate or one-lab mechanism, placed on a step by hand in G3.8s (no curated GO row
reaches a step; the step is what the protein is reported to do, one decision row each in `gene_link_decisions.tsv`;
`docs/g3-joins.md`, "G3.8s"). -/
def g_tagap : Entity .gene := ⟨"HGNC:15669", "TAGAP"⟩
def g_ubash3a : Entity .gene := ⟨"HGNC:12462", "UBASH3A"⟩
def g_cd226 : Entity .gene := ⟨"HGNC:16961", "CD226"⟩
def g_blk : Entity .gene := ⟨"HGNC:1057", "BLK"⟩
def g_plcl2 : Entity .gene := ⟨"HGNC:9064", "PLCL2"⟩
def g_tnfsf15 : Entity .gene := ⟨"HGNC:11931", "TNFSF15"⟩
def g_ccl21 : Entity .gene := ⟨"HGNC:10620", "CCL21"⟩
def g_ncf2 : Entity .gene := ⟨"HGNC:7661", "NCF2"⟩
def g_lbh : Entity .gene := ⟨"HGNC:29532", "LBH"⟩
def g_clnk : Entity .gene := ⟨"HGNC:17438", "CLNK"⟩

/-! Placed by hand in G3.8s-next (sentence search first; `docs/g3-joins.md`, "G3.8s-next"). -/
def g_rasgrp1 : Entity .gene := ⟨"HGNC:9878", "RASGRP1"⟩
def g_cd83 : Entity .gene := ⟨"HGNC:1703", "CD83"⟩
def g_fcrl3 : Entity .gene := ⟨"HGNC:18506", "FCRL3"⟩

/-! FLT3, placed on step 2 by hand in G3.21a-d-i-t-a-c from its mouse ortholog Flt3's GO row (no human GO row reaches a
step; `docs/g3-joins.md`, "G3.21a-d-i-t-a-c"). -/
def g_flt3 : Entity .gene := ⟨"HGNC:3765", "FLT3"⟩

/-! Placed by hand in G3.8s-next-c (citation-sorted title search first; `docs/g3-joins.md`, "G3.8s-next-c"). MACIR
keeps its entity above and gains a second link. -/
def g_ankrd55 : Entity .gene := ⟨"HGNC:25681", "ANKRD55"⟩
def g_spred2 : Entity .gene := ⟨"HGNC:17722", "SPRED2"⟩
def g_arid5b : Entity .gene := ⟨"HGNC:17362", "ARID5B"⟩

end BioLean.Diseases.RheumatoidArthritis
