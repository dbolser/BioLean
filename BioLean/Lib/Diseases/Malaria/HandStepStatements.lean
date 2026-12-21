import BioLean
import BioLean.Lib.Diseases.Malaria

/-! Rendered by `scripts/evidence/link_evidence.py` from `data/evidence/malaria/hand-steps/marks.tsv`. Do not edit by hand.
Only quotes the checker marked sound are used; each note is the quote, found word for word in
the cited paper. No person has checked these marks. -/

namespace BioLean.Diseases.Malaria

def st_cerebrovascularCD8PositiveTCellEngagement_bloodBrainBarrierDysfunctionInCerebralMalaria : Statement where
  id := "st_cerebrovascularCD8PositiveTCellEngagement_bloodBrainBarrierDysfunctionInCerebralMalaria"
  text := "cerebrovascular cd8-positive t-cell engagement raises blood-brain barrier dysfunction in cerebral malaria"
  claim := .effect s_cerebrovascularCD8PositiveTCellEngagement .pos (.phenotype s_bloodBrainBarrierDysfunctionInCerebralMalaria)
  evidence := [
    { pmid := 34456927, year := 2021, kind := .mechanistic, polarity := .supports, note := "Overexpressed chemokines and adhesion molecules in the brain recruit CD8+T cells which through the cytotoxic effector molecule granzyme B, causes injury to the brain’s blood-brain barrier as well as ECM symptoms (53, 54)." },
    { pmid := 36395123, year := 2022, kind := .review, polarity := .supports, note := "This triggers the CD8+ T cell–mediated cell death of endothelial cells mediated by granzyme B. These molecular events in tandem disrupt the BBB integrity and contribute to CM pathogenesis." },
    { pmid := 37253744, year := 2023, kind := .mechanistic, polarity := .supports, note := "Our observations are in accordance with previous studies showing that brain endothelial cell cross-presentation of parasite Ags during experimental cerebral malaria (CM) induces CD8+ T cell mediated BBB dysfunction36." },
    { pmid := 37697956, year := 2024, kind := .mechanistic, polarity := .supports, note := "Parasite‐specific CD8+ T cells mediate the destruction of brain microvascular endothelial cells (BMECs), which is directly responsible for the loss of BBB integrity observed in the ECM." },
    { pmid := 40607809, year := 2025, kind := .review, polarity := .supports, note := "Cross-presentation of parasite antigens by the brain endothelial cells to cytotoxic CD8+ T cells and the secretion of perforins and granzymes by the CD8+ T cells induce BBB disruption and subsequent death of mice during ECM (12)." },
    { pmid := 40801595, year := 2025, kind := .review, polarity := .supports, note := "While animal models show large accumulations of CD8+ T cells as key drivers of pathology, post-mortem analyses of human CM have detected CD8+ T cells in contact with cerebral endothelial cells, where they may contribute to BBB disruption and inflammation." }
  ]

def st_placentalSequestrationViaVAR2CSACSABinding_anemia : Statement where
  id := "st_placentalSequestrationViaVAR2CSACSABinding_anemia"
  text := "placental sequestration via var2csa-csa binding raises anemia"
  claim := .effect s_placentalSequestrationViaVAR2CSACSABinding .pos (.phenotype p_anemia)
  evidence := [
    { pmid := 33452495, year := 2021, kind := .review, polarity := .supports, note := "Placental malaria is caused by the accumulation of Plasmodium falciparum-infected erythrocytes in the placenta of pregnant women, resulting in high rates of maternal anemia, low birth weight, stillbirth and spontaneous pregnancy loss1–3." },
    { pmid := 33968015, year := 2021, kind := .observational, polarity := .supports, note := "Sequestration of Plasmodium falciparum -infected erythrocytes expressing the VAR2CSA antigen in the placenta results in poor pregnancy outcomes, including low birth weight and maternal anemia." },
    { pmid := 38437239, year := 2024, kind := .review, polarity := .supports, note := "Placental accumulation of Plasmodium falciparum infected erythrocytes results in maternal anemia, low birth weight, and pregnancy loss." },
    { pmid := 40399982, year := 2025, kind := .review, polarity := .supports, note := "Parasite sequestration in the placenta can cause maternal anemia and increase the risk of mortality both during and after childbirth." },
    { pmid := 41972578, year := 2026, kind := .review, polarity := .supports, note := "Parasite adhesion to chondroitin sulfate A through VAR2CSA-expressing infected erythrocytes leads to impaired nutrient and oxygen transfer, the precipitation of maternal anaemia, fetal growth restriction, premature delivery, and perinatal loss [97]." },
    { pmid := 42286496, year := 2026, kind := .observational, polarity := .supports, note := "Placental sequestration promotes local inflammation and impaired placental function, contributing to maternal anaemia, fetal growth restriction, low birth weight, preterm delivery, and increased neonatal mortality [2, 4]." }
  ]

def st_artemisininPartialResistance_erythrocyticSchizontRuptureAndMalariaParoxysm : Statement where
  id := "st_artemisininPartialResistance_erythrocyticSchizontRuptureAndMalariaParoxysm"
  text := "artemisinin partial resistance raises erythrocytic schizont rupture and malaria paroxysm"
  claim := .effect s_artemisininPartialResistance .pos (.phenotype s_erythrocyticSchizontRuptureAndMalariaParoxysm)
  evidence := [
    { pmid := 32854686, year := 2020, kind := .observational, polarity := .supports, note := "Artemisinin resistance affects the ring stage, and dormant ring-stage parasites are able to endure the onslaught of artemisinins and later cause recrudescence of the disease [24]." },
    { pmid := 36579133, year := 2023, kind := .inVitro, polarity := .supports, note := "Delayed clearance, growth retardation, and recrudescence from DHA-induced growth arrest of Pfkelch13-mutated parasite" },
    { pmid := 38543034, year := 2024, kind := .inVitro, polarity := .supports, note := "The parasite recrudescence observed after drug removal was due to the quiescence phenomenon of a parasite sub-population, as the parasites used were artemisinin-resistant." },
    { pmid := 42374417, year := 2026, kind := .observational, polarity := .supports, note := "In addition, artemisinin partial resistance associated with Plasmodium falciparum (P. falciparum) kelch13 (Pfkelch13) mutations causes a significantly increased parasite clearance time which may then result in parasites persisting 72 h after the start of treatment [2, 9, 10]." },
    { pmid := 43167249, year := 2026, kind := .inVitro, polarity := .supports, note := "Taken together, these data indicate that resistance-associated k13 mutations attenuate the morphological and mechanical alterations of RBCs induced by P. falciparum, thereby favoring the persistence of a subset of Pfk13-mut parasites in circulation." }
  ]

end BioLean.Diseases.Malaria
