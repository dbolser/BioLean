import BioLean
import BioLean.Lib.Diseases.CysticFibrosis.SymptomEntities

/-! Rendered by `scripts/evidence/link_evidence.py` from `data/evidence/cystic_fibrosis/symptoms/marks.tsv`. Do not edit by hand.
Only quotes the checker marked sound are used; each note is the quote, found word for word in
the cited paper. No person has checked these marks. -/

namespace BioLean.Diseases.CysticFibrosis

def st_impairedPancreaticOrganogenesis_exocrinePancreaticInsufficiency : Statement where
  id := "st_impairedPancreaticOrganogenesis_exocrinePancreaticInsufficiency"
  text := "pancreas development lowers exocrine pancreatic insufficiency"
  claim := .effect s_impairedPancreaticOrganogenesis .neg (.phenotype p_exocrinePancreaticInsufficiency)
  evidence := [
    { pmid := 35935370, year := 2022, kind := .review, polarity := .supports, note := "A handful patients present isolated or syndromic pancreas agenesis and subsequent exocrine and endocrine pancreatic insufficiency related to mutations in genes coding for transcription factors playing a critical role in early cell fate and pancreas development." },
    { pmid := 36245741, year := 2022, kind := .review, polarity := .supports, note := "A case report described a homozygous point deletion mutation in PDX1 resulting in pancreatic agenesis with resulting exocrine and endocrine insufficiency." },
    { pmid := 41393705, year := 2025, kind := .observational, polarity := .supports, note := "Congenital pancreatic agenesis is an exceptionally rare developmental disorder characterized by the complete absence of pancreatic tissue, resulting in permanent neonatal diabetes mellitus (PNDM) and exocrine pancreatic insufficiency (EPI)." }
  ]

-- st_pancreaticDuctObstruction_exocrinePancreaticInsufficiency_2: no sound quote, no statement.

-- st_exocrinePancreaticTissueDestruction_exocrinePancreaticInsufficiency_2: no sound quote, no statement.

-- st_cfRelatedDiabetes_exocrinePancreaticInsufficiency: no sound quote, no statement.

-- st_fatMalabsorption_diarrhea: no sound quote, no statement.

-- st_fatMalabsorption_fatSolubleVitaminDeficiency_2: no sound quote, no statement.

def st_neutrophilicAirwayInflammation_chronicLungDisease : Statement where
  id := "st_neutrophilicAirwayInflammation_chronicLungDisease"
  text := "neutrophilic airway inflammation raises chronic lung disease"
  claim := .effect s_neutrophilicAirwayInflammation .pos (.phenotype p_chronicLungDisease)
  evidence := [
    { pmid := 32616918, year := 2020, kind := .inVitro, polarity := .supports, note := "Additionally, increased mucin content is associated with neutrophil recruitment and inflammatory markers in the bronchoalveolar lavage of young children with CF4 and CFTR knockout ferrets5. These changes in airway pH, bacterial clearance, and inflammatory milieu facilitate chronic lung disease and bacterial infection over the lifetime of the CF patient6." },
    { pmid := 35197267, year := 2022, kind := .review, polarity := .supports, note := "Neutrophilic inflammation has a key role in the pathophysiology of multiple chronic lung diseases." }
  ]

-- st_chronicBacterialInfection_recurrentPneumonia: no sound quote, no statement.

-- st_airwaySurfaceLiquidDepletion_recurrentPneumonia: no sound quote, no statement.

def st_airwaySurfaceLiquidAcidification_recurrentPneumonia : Statement where
  id := "st_airwaySurfaceLiquidAcidification_recurrentPneumonia"
  text := "airway surface liquid acidification raises recurrent pneumonia"
  claim := .effect s_airwaySurfaceLiquidAcidification .pos (.phenotype p_recurrentPneumonia)
  evidence := [
    { pmid := 34867864, year := 2021, kind := .mechanistic, polarity := .supports, note := "Nonetheless, it was reported that without the innate proton pump ATP12A activity and airway acidification, CFTR-deficient mice are free from opportunistic Staphylococcus aureus respiratory infection (Shah et al., 2016), which makes airway acidification the deciding factor of murine opportunistic lung infections." }
  ]

-- st_smallAirwayObstruction_recurrentPneumonia: no sound quote, no statement.

-- st_airwayRemodeling_recurrentPneumonia: no sound quote, no statement.

-- st_bronchiectasis_recurrentPneumonia: no sound quote, no statement.

-- st_chronicBacterialInfection_recurrentBronchopulmonaryInfections: no sound quote, no statement.

-- st_airwaySurfaceLiquidDepletion_recurrentBronchopulmonaryInfections: no sound quote, no statement.

-- st_airwaySurfaceLiquidAcidification_recurrentBronchopulmonaryInfections: no sound quote, no statement.

-- st_smallAirwayObstruction_recurrentBronchopulmonaryInfections: no sound quote, no statement.

-- st_airwayRemodeling_recurrentBronchopulmonaryInfections: no sound quote, no statement.

-- st_bronchiectasis_recurrentBronchopulmonaryInfections: no sound quote, no statement.

def st_sweatGlandDysfunction_elevatedSweatChloride : Statement where
  id := "st_sweatGlandDysfunction_elevatedSweatChloride"
  text := "chloride transport lowers elevated sweat chloride"
  claim := .effect s_sweatGlandDysfunction .neg (.phenotype p_elevatedSweatChloride)
  evidence := [
    { pmid := 6823316, year := 1983, kind := .observational, polarity := .supports, note := "We have microperfused isolated sweat ducts from control subjects and cystic fibrosis patients, and report here results which suggest that abnormally low Cl- permeability in cystic fibrosis leads to poor reabsorption of NaCl in the sweat duct, and hence to a high concentration of NaCl in the sweat." }
  ]

def st_smallAirwayObstruction_reducedForcedExpiratoryVolumeInOneSecond : Statement where
  id := "st_smallAirwayObstruction_reducedForcedExpiratoryVolumeInOneSecond"
  text := "small-airway obstruction raises reduced forced expiratory volume in one second"
  claim := .effect s_smallAirwayObstruction .pos (.phenotype p_reducedForcedExpiratoryVolumeInOneSecond)
  evidence := [
    { pmid := 26180315, year := 2015, kind := .observational, polarity := .supports, note := "Preterm children with BPD have substantially reduced pulmonary function, a reflection of airway obstruction in the large and small airways which is the cause of significantly lower FEV1,FEV1/FVC, PEF, and FEF25–75%." },
    { pmid := 41977039, year := 2026, kind := .observational, polarity := .supports, note := "BOS, a phenotype of CLAD, was defined as ≥20% decrease in FEV1 from the post-transplant baseline persisting ≥3 weeks due to persistent small airway obstruction, with other causes ruled out [13,14]." }
  ]

-- st_neutrophilicAirwayInflammation_reducedForcedExpiratoryVolumeInOneSecond: no sound quote, no statement.

-- st_smallAirwayObstruction_decreasedForcedExpiratoryFlow2575: no sound quote, no statement.

-- st_respiratoryFailure_clubbingOfFingers: no sound quote, no statement.

def st_enacHyperactivityAndSodiumHyperabsorption_hyperpolarizedTransepithelialNasalPotentialDifference : Statement where
  id := "st_enacHyperactivityAndSodiumHyperabsorption_hyperpolarizedTransepithelialNasalPotentialDifference"
  text := "enac hyperactivity and sodium hyperabsorption raises hyperpolarized transepithelial nasal potential difference"
  claim := .effect s_enacHyperactivityAndSodiumHyperabsorption .pos (.phenotype p_hyperpolarizedTransepithelialNasalPotentialDifference)
  evidence := [
    { pmid := 21594779, year := 2011, kind := .review, polarity := .supports, note := "At the beginning of the measurement with buffered Ringer’s, the basal PD in CF is much more negative due to increased ENaC activity, thought to be due to the absence of regulation of ENaC function by CFTR." }
  ]

-- st_sweatGlandDysfunction_saltyTastingSkin: no sound quote, no statement.

end BioLean.Diseases.CysticFibrosis
