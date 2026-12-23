import BioLean
import BioLean.Lib.Diseases.CysticFibrosis

/-! Rendered by `scripts/evidence/link_evidence.py` from `data/evidence/cystic_fibrosis/links/marks.tsv`. Do not edit by hand.
Only quotes the checker marked sound are used; each note is the quote, found word for word in
the cited paper. No person has checked these marks. -/

namespace BioLean.Diseases.CysticFibrosis

def st_cftrDysfunction_airwaySurfaceLiquidDepletion : Statement where
  id := "st_cftrDysfunction_airwaySurfaceLiquidDepletion"
  text := "cftr dysfunction raises airway surface liquid depletion"
  claim := .effect s_cftrDysfunction .pos (.phenotype s_airwaySurfaceLiquidDepletion)
  evidence := [
    { pmid := 26169010, year := 2015, kind := .other, polarity := .supports, note := "Fig. 8(a) shows that decreasing CFTR activity significantly reduced PCL volume for all cases." },
    { pmid := 30340955, year := 2018, kind := .review, polarity := .supports, note := "CFTR dysfunction is characterized by abnormal mucociliary transport due to a dehydrated airway surface liquid (ASL) and hyperviscous mucus, among other pathologies of host defense. ASL depletion is caused by the absence of CFTR mediated chloride secretion along with continued activity of the epithelial sodium channel (ENaC) activity, which can also be affected by CFTR mediated anion conductance." },
    { pmid := 34064654, year := 2021, kind := .review, polarity := .supports, note := "Mutations in the CF transmembrane conductance regulator (CFTR) gene that result in abnormal CFTR Cl− channel expression/activity are also associated with exacerbated Na+ absorption [6] and lead to ASL volume depletion in CF." },
    { pmid := 34831067, year := 2021, kind := .review, polarity := .supports, note := "The loss of functional CFTR protein results in a dehydrated airway surface and in the production of viscous, acidic, muco-purulent secretions that are difficult to clear." },
    { pmid := 36219481, year := 2022, kind := .inVitro, polarity := .supports, note := "In cystic fibrosis (CF), loss of CFTR chloride channel function causes airway surface dehydration, bacterial infection, and inflammation." },
    { pmid := 37730992, year := 2023, kind := .mechanistic, polarity := .supports, note := "By comparing these models with cystic fibrosis ferrets3,4, we demonstrate that ionocytes control airway surface liquid absorption, secretion, pH and mucus viscosity-leading to reduced airway surface liquid volume and impaired mucociliary clearance in cystic fibrosis, FOXI1-KO and FOXI1-CreERT2::CFTRL/L ferrets. These processes are regulated by CFTR-dependent ionocyte transport of Cl- and HCO3-." },
    { pmid := 37895029, year := 2023, kind := .inVitro, polarity := .supports, note := "Interestingly, both acute and chronic cigarette smoke exposures result in ASL dehydration on HBEC surfaces that is caused by smoke-induced diminution of CFTR [32,41]." }
  ]

def st_cftrDysfunction_airwaySurfaceLiquidAcidification : Statement where
  id := "st_cftrDysfunction_airwaySurfaceLiquidAcidification"
  text := "cftr dysfunction raises airway surface liquid acidification"
  claim := .effect s_cftrDysfunction .pos (.phenotype s_airwaySurfaceLiquidAcidification)
  evidence := [
    { pmid := 22763554, year := 2012, kind := .mechanistic, polarity := .supports, note := "Without CFTR, airway epithelial HCO(3)(-) secretion is defective, the ASL pH falls and inhibits antimicrobial function, and thereby impairs the killing of bacteria that enter the newborn lung." }
  ]

def st_cftrDysfunction_macrophageCFTRDysfunction : Statement where
  id := "st_cftrDysfunction_macrophageCFTRDysfunction"
  text := "cftr dysfunction lowers phagocytosis"
  claim := .effect s_cftrDysfunction .neg (.process s_macrophageCFTRDysfunction)
  evidence := [
    { pmid := 17724021, year := 2007, kind := .inVitro, polarity := .refutes, note := "Our data indicate that phagolysosomal acidification in macrophages is not dependent on CFTR channel activity and do not support a proposed mechanism for cystic fibrosis lung disease involving defective phagosomal acidification and bacterial killing in alveolar macrophages." },
    { pmid := 28075361, year := 2017, kind := .review, polarity := .supports, note := "It has been suggested that the defective CFTR alters phagosome acidification, which negatively impacts on the ability of macrophages to kill pathogens [54,55,56]." },
    { pmid := 31270372, year := 2019, kind := .inVitro, polarity := .supports, note := "CFTR dysfunction has been shown to impair phagocytosis in CF MΦ33,34 in a manner that is reversible by the CFTR corrector lumacaftor35, raising the possibility that CFTR activity is required for optimal function of COPD MΦ as well." },
    { pmid := 32616918, year := 2020, kind := .inVitro, polarity := .supports, note := "Finally, CFTR dysfunction perturbs mitochondrial activity, anti-bacterial metabolite production, and reactive oxygen species (ROS) generation28,29, demonstrating broad implications for CF macrophage dysfunction." },
    { pmid := 36293274, year := 2022, kind := .review, polarity := .supports, note := "In macrophages and neutrophils, the CFTR dysfunction compromises both the intricate process of phagocytosis and the mechanisms of initiation and control of inflammation which then reverberates on the epithelial environment already burdened by the chronic colonization of pathogens leading to irreversible tissue damage." },
    { pmid := 36293274, year := 2022, kind := .review, polarity := .refutes, note := "Nevertheless, these data were subsequently confuted by two studies that showed that phagolysosomal acidification in alveolar macrophages is not dependent on CFTR channel activity [51,52]." },
    { pmid := 36265882, year := 2023, kind := .observational, polarity := .supports, note := "Abnormal macrophage function caused by dysfunctional cystic fibrosis transmembrane conductance regulator (CFTR) is a critical contributor to chronic airway infections and inflammation in people with cystic fibrosis (PWCF)." },
    { pmid := 38363865, year := 2024, kind := .inVitro, polarity := .supports, note := "Consistent with our previous observations assessing E. coli uptake and killing by CSF-1-derived macrophages (Fig. 1 A–D), pharmacological inhibition of CFTR significantly impaired the ability of GM-CSF-derived macrophages to take up P. aeruginosa (Fig. 5A and SI Appendix, Fig. S4A) and to subsequently kill this pathogen (Fig. 5 B and C and SI Appendix, Fig. S4A)." },
    { pmid := 39224705, year := 2024, kind := .inVitro, polarity := .supports, note := "CFTR mutations in CF patients strongly impair macrophage’s ability to perform an effective bacterial clearance, affecting all stages of phagocytosis." },
    { pmid := 39606224, year := 2024, kind := .inVitro, polarity := .supports, note := "iMacΔF508 showed impaired P. aeruginosa clearance and intracellular killing capacity in comparison to iMacWT." },
    { pmid := 39903773, year := 2025, kind := .mechanistic, polarity := .supports, note := "Evidence from bacterial studies in CF also show that CFTR dysfunction can lead to impaired microbe killing and greater inflammatory cytokine production in macrophages [26,30–32]." },
    { pmid := 39903773, year := 2025, kind := .inVitro, polarity := .refutes, note := "We did not observe any significant difference in phagocytosis between the WT and CFTR -/- BMDMs (Fig 5D)." },
    { pmid := 40415550, year := 2025, kind := .review, polarity := .supports, note := "Loss of CFTR function dysregulates alveolar macrophage phagocytosis and efferocytosis function, resulting in the inability of CF patients to successfully clear bacteria and other debris from their pulmonary space [41]." },
    { pmid := 42201963, year := 2026, kind := .observational, polarity := .supports, note := "Taken together, our findings suggest important roles for functional CFTR in internalization and killing of MABS within macrophages, with CFTR dysfunction supporting MABS survival and replication in macrophages." },
    { pmid := 42554051, year := 2026, kind := .review, polarity := .supports, note := "Loss of Cftr disrupts Nox2-dependent ROS production in macrophages, resulting in defective intracellular bacterial killing." },
    { pmid := 43011020, year := 2026, kind := .inVitro, polarity := .supports, note := "We provide evidence that CFTR dysfunction in primary human monocyte-derived macrophages impaired functional responses to MAB infection and the first evidence that CF macrophages infected with rough MAB showed heightened deficiencies relative to healthy macrophages as well as to CF macrophages infected with the smooth morphotype." }
  ]

def st_cftrDysfunction_enacHyperactivityAndSodiumHyperabsorption : Statement where
  id := "st_cftrDysfunction_enacHyperactivityAndSodiumHyperabsorption"
  text := "cftr dysfunction raises enac hyperactivity and sodium hyperabsorption"
  claim := .effect s_cftrDysfunction .pos (.process s_enacHyperactivityAndSodiumHyperabsorption)
  evidence := [
    { pmid := 23878362, year := 2013, kind := .review, polarity := .supports, note := "ENaC is negatively regulated by CFTR and, in patients with CF, the absence of CFTR results in a double hit of reduced Cl-/HCO3- and H2O secretion as well as ENaC hyperactivity and increased Na+ and H2O absorption." }
  ]

def st_cftrDysfunction_impairedPancreaticOrganogenesis : Statement where
  id := "st_cftrDysfunction_impairedPancreaticOrganogenesis"
  text := "cftr dysfunction lowers pancreas development"
  claim := .effect s_cftrDysfunction .neg (.process s_impairedPancreaticOrganogenesis)
  evidence := [
    { pmid := 42262528, year := 2026, kind := .review, polarity := .supports, note := "This therefore suggests that the CF transmembrane conductance regulator (CFTR) gene mutations that cause CF may impair pancreatic organogenesis, thus leading to CFRD." }
  ]

def st_cftrDysfunction_pancreaticDuctObstruction : Statement where
  id := "st_cftrDysfunction_pancreaticDuctObstruction"
  text := "cftr dysfunction lowers bicarbonate transport"
  claim := .effect s_cftrDysfunction .neg (.process s_pancreaticDuctObstruction)
  evidence := [
    { pmid := 10478873, year := 1999, kind := .review, polarity := .supports, note := "The primary ductal cell chloride channel abnormality results in dehydrated protein-rich secretions that obstruct the proximal ducts, leading to secondary acinar cell destruction, fibrosis, and exocrine pancreatic insufficiency in 85% of the CF population." },
    { pmid := 30759072, year := 2019, kind := .review, polarity := .supports, note := "When CFTR function is absent, these small ducts become dilated and plugged with the thick secretions representing the earliest pathology observed in CF pancreatic disease." },
    { pmid := 34394004, year := 2021, kind := .review, polarity := .supports, note := "In the exocrine pancreas, CFTR mutations lead to the obstruction of the pancreatic ductal canal, inflammation, and immune cell infiltration, ultimately causing the destruction of the exocrine pancreas and remodeling of islets." }
  ]

def st_cftrDysfunction_intestinalObstruction : Statement where
  id := "st_cftrDysfunction_intestinalObstruction"
  text := "cftr dysfunction raises intestinal obstruction"
  claim := .effect s_cftrDysfunction .pos (.phenotype s_intestinalObstruction)
  evidence := [
    { pmid := 31102574, year := 2019, kind := .review, polarity := .supports, note := "CFTR gene mutations manifest as epithelial cell dysfunction in the airways, biliary tract, pancreas, gut, sweat glands, paranasal sinuses, and genitourinary tract. The clinical manifestations of this dysfunction include respiratory tract infections, bronchiectasis, pancreatic insufficiency, malabsorption, intestinal obstruction, liver disease, and male infertility." }
  ]

def st_cftrDysfunction_sweatGlandDysfunction : Statement where
  id := "st_cftrDysfunction_sweatGlandDysfunction"
  text := "cftr dysfunction lowers chloride transport"
  claim := .effect s_cftrDysfunction .neg (.process s_sweatGlandDysfunction)
  evidence := [
    { pmid := 27768743, year := 2016, kind := .observational, polarity := .supports, note := "In 1984, Sato & Sato discovered that human eccrine sweat glands of people with CF failed to secrete to β-adrenergic agonists, but had apparently normal responses to cholinergic stimulation [8]. This complete absence of responding in the CF subjects suggested that the CF gene product (then unknown) was rate-limiting for β-sweat secretion, and this was confirmed by showing that CF carriers had half-normal β-sweat rates when those rates were expressed as ratios of their cholinergic sweat rates [9]." }
  ]

def st_cftrDysfunction_vasDeferensAgenesis : Statement where
  id := "st_cftrDysfunction_vasDeferensAgenesis"
  text := "cftr dysfunction raises vas deferens agenesis"
  claim := .effect s_cftrDysfunction .pos (.phenotype s_vasDeferensAgenesis)
  evidence := [
    { pmid := 24608905, year := 2014, kind := .mechanistic, polarity := .supports, note := "By six weeks of age, CFTR-/- males lacked the vas deferens bilaterally." },
    { pmid := 40065563, year := 2025, kind := .observational, polarity := .supports, note := "CAVD is predominantly caused by defects in the cystic fibrosis transmembrane conductance regulator (CFTR) gene,2 with the secondary causes including hemizygous variants in the adhesion G protein-coupled receptor G2 (ADGRG2) gene.3" }
  ]

def st_cftrDysfunction_hepatobiliaryObstruction : Statement where
  id := "st_cftrDysfunction_hepatobiliaryObstruction"
  text := "cftr dysfunction raises hepatobiliary obstruction"
  claim := .effect s_cftrDysfunction .pos (.phenotype s_hepatobiliaryObstruction)
  evidence := [
    { pmid := 30947876, year := 2019, kind := .review, polarity := .supports, note := "Thus, mutations in the CFTR protein can lead to impaired secretion of Cl- and thus lead to the development of viscous bile with reduced flow and alkalinity.14, 15 While the mechanism of the development of cirrhosis in CF is still unclear, it is felt that these changes can lead to stagnation of the bile which leads to accumulation of toxic bile acids and increased infections." },
    { pmid := 31745411, year := 2019, kind := .review, polarity := .supports, note := "Homozygous CFTR gene mutation results in viscous and acidic bile secretions secondary to deficient surface fluid and bicarbonate efflux. Viscous, inspissated bile causes ductular obstruction and hepatotoxicity from retained bile components, leading to fibrosis and ultimately cirrhosis, known as CF liver disease (CFLD)." },
    { pmid := 35024343, year := 2022, kind := .review, polarity := .supports, note := "Classically, absent cystic fibrosis transmembrane conductance regulator (CFTR) in the bile duct epithelium was felt to cause biliary stasis and patchy periportal inflammation and fibrosis, which in some cases progresses to cirrhosis." }
  ]

def st_cftrDysfunction_sinonasalDisease : Statement where
  id := "st_cftrDysfunction_sinonasalDisease"
  text := "cftr dysfunction raises sinonasal disease"
  claim := .effect s_cftrDysfunction .pos (.phenotype s_sinonasalDisease)
  evidence := [
    { pmid := 35300931, year := 2022, kind := .observational, polarity := .supports, note := "The pathogenesis of CF-CRS is caused by defects in the cystic fibrosis transmembrane conductance regulator protein (CFTR), leading to abnormal epithelial ion transport and a dehydrated mucus layer." }
  ]

-- st_cftrDysfunction_reducedFemaleFertility: no sound quote, no statement.

def st_enacHyperactivityAndSodiumHyperabsorption_airwaySurfaceLiquidDepletion : Statement where
  id := "st_enacHyperactivityAndSodiumHyperabsorption_airwaySurfaceLiquidDepletion"
  text := "enac hyperactivity and sodium hyperabsorption raises airway surface liquid depletion"
  claim := .effect s_enacHyperactivityAndSodiumHyperabsorption .pos (.phenotype s_airwaySurfaceLiquidDepletion)
  evidence := [
    { pmid := 22111616, year := 2010, kind := .review, polarity := .supports, note := "In CF, defective CFTR-mediated Cl(-) secretion and an accompanying upregulation in ENaC-mediated Na absorption results in a reduction in airway surface liquid volume, leading to poorly hydrated mucus and impaired mucociliary clearance." },
    { pmid := 22937152, year := 2012, kind := .mechanistic, polarity := .supports, note := "In βENaC-overexpressing (βENaC-Tg) mice, an imbalance between Na+ absorption and Cl− secretion results in volume depletion (dehydration) of airway surfaces causing a spontaneous lung disease that shares key features with COPD in humans including impaired mucus clearance, airway mucus obstruction, goblet cell metaplasia, chronic neutrophilic inflammation with increased levels of the IL-8 homologue KC, reduced clearance of bacterial pathogens and emphysema [4], [7], [8]." },
    { pmid := 23377346, year := 2013, kind := .mechanistic, polarity := .supports, note := "In contrast, overexpression of the epithelial Na(+) channel β subunit in transgenic mice (βENaC-Tg) produces unregulated Na(+) hyperabsorption and results in CF-like airway surface dehydration, mucus obstruction, inflammation, and increased neonatal mortality." },
    { pmid := 27098663, year := 2016, kind := .review, polarity := .supports, note := "The lack of functional CFTR and subsequent epithelial sodium channel (ENaC) hyperactivation result in Cl− hyposecretion and Na+ hyperabsorption, respectively, that combine to dehydrate airway surfaces [3, 12]." },
    { pmid := 28539224, year := 2017, kind := .mechanistic, polarity := .supports, note := "Epithelial sodium channel (ENaC, Scnn1) hyperactivity in the lung leads to airway surface dehydration and mucus accumulation in cystic fibrosis (CF) patients and in mice with CF-like lung disease." },
    { pmid := 30340955, year := 2018, kind := .review, polarity := .supports, note := "ASL depletion is caused by the absence of CFTR mediated chloride secretion along with continued activity of the epithelial sodium channel (ENaC) activity, which can also be affected by CFTR mediated anion conductance." },
    { pmid := 31715083, year := 2019, kind := .review, polarity := .supports, note := "By this mechanism, SPLUNC1 reduces active sodium absorption via ENaC and, in turn, prevents ASL dehydration." },
    { pmid := 32732328, year := 2020, kind := .review, polarity := .supports, note := "Hyperactivated ENaC in the airways of cystic fibrosis patients results in markedly increased Na+ absorption [20, 30, 31], leading to increased paracellular Cl− and water absorption from the airway lumen, ASL volume depletion, hyperconcentration of mucus, reduced height of the PCL with compressed cilia, reduced MCC, mucus accumulation, airway plugging, bacterial colonisation, inflammation, progressive tissue damage and decline in lung function [25, 32]." },
    { pmid := 34831067, year := 2021, kind := .review, polarity := .supports, note := "Osmotic agents, such as inhaled hypertonic saline (HS) or mannitol, allow water to be drawn into the airway surface and reverse dehydration by Na+ hyperabsorption via the ENaC channel." },
    { pmid := 37895029, year := 2023, kind := .inVitro, polarity := .supports, note := "Our data indicate that the ASL dehydration seen after exposure to vapers’ and smokers’ BALF was due to increased ENaC-led Na+ absorption rather than to reduced CFTR-mediated Cl− secretion." }
  ]

def st_airwaySurfaceLiquidDepletion_impairedMucociliaryClearance : Statement where
  id := "st_airwaySurfaceLiquidDepletion_impairedMucociliaryClearance"
  text := "airway surface liquid depletion lowers mucociliary clearance"
  claim := .effect s_airwaySurfaceLiquidDepletion .neg (.process s_impairedMucociliaryClearance)
  evidence := [
    { pmid := 22923574, year := 2012, kind := .inVitro, polarity := .supports, note := "If the airway surface is sufficiently dehydrated that the partial osmotic modulus of the mucus layer exceeds K0, mucus layer compresses the PCL brush and cilia, slowing down and eventually stopping mucus clearance observed in disease, e.g., CF (7)." },
    { pmid := 23878362, year := 2013, kind := .review, polarity := .supports, note := "This balance maintains sufficient airway surface liquid hydration to permit efficient mucus clearance, which is needed to maintain sterility of the lung." },
    { pmid := 26265620, year := 2015, kind := .review, polarity := .supports, note := "ASL depletion is believed to cause ciliary collapse and loss of MCC." },
    { pmid := 30340955, year := 2018, kind := .review, polarity := .supports, note := "CFTR dysfunction is characterized by abnormal mucociliary transport due to a dehydrated airway surface liquid (ASL) and hyperviscous mucus, among other pathologies of host defense." },
    { pmid := 32849500, year := 2020, kind := .review, polarity := .supports, note := "ASL dehydration worsens the mucociliary clearance by reducing mucus fluidity in both ASL and in the submucosal glands of the airway mucosa." },
    { pmid := 32982730, year := 2020, kind := .review, polarity := .supports, note := "The ion transport abnormalities related to CFTR mutation generate a dehydrated airway surface liquid (ASL) layer, which is responsible for an altered mucociliary clearance, favors infections and persistent inflammation that lead to progressive lung destruction and respiratory failure." },
    { pmid := 34831067, year := 2021, kind := .review, polarity := .refutes, note := "However, studies carried out in piglets [45,46] show that the impaired MCC in CF is not linked to the reduced depth of the PCL caused by ASL dehydration [47,48]." },
    { pmid := 38573173, year := 2024, kind := .inVitro, polarity := .supports, note := "In CF, abnormal ionocyte and club cell function results in acidic and dehydrated ASL, causing reduced antimicrobial properties and mucociliary clearance." }
  ]

-- st_airwaySurfaceLiquidAcidification_chronicBacterialInfection: no sound quote, no statement.

def st_impairedMucociliaryClearance_mucusPlugging : Statement where
  id := "st_impairedMucociliaryClearance_mucusPlugging"
  text := "mucociliary clearance lowers mucus plugging"
  claim := .effect s_impairedMucociliaryClearance .neg (.phenotype s_mucusPlugging)
  evidence := [
    { pmid := 38485545, year := 2024, kind := .review, polarity := .supports, note := "In airway diseases, excessive mucus production or impaired mucus clearance leads to mucus plugging, with secondary airway occlusion that contribute to airflow obstruction, asthma severity and poor control." }
  ]

-- st_impairedMucociliaryClearance_chronicProductiveCough: no sound quote, no statement.

def st_mucusPlugging_smallAirwayObstruction : Statement where
  id := "st_mucusPlugging_smallAirwayObstruction"
  text := "mucus plugging raises small-airway obstruction"
  claim := .effect s_mucusPlugging .pos (.phenotype s_smallAirwayObstruction)
  evidence := [
    { pmid := 33526571, year := 2021, kind := .review, polarity := .supports, note := "In the lungs, mucous plugging from dehydrated thick secretions results in inflammation, chronic infection, progressive small airways obstruction and the development of bronchiectasis, which is an abnormal, permanent enlargement of the bronchi (Figure 2)." },
    { pmid := 37954759, year := 2023, kind := .review, polarity := .supports, note := "But mucus accumulated in the small airways cannot be removed, resulting in airway obstruction and making it vulnerable to infection and inflammation [5]." },
    { pmid := 40174553, year := 2025, kind := .observational, polarity := .supports, note := "They characterised small airway disease by pathological obstructions, such as mucus plugging, which leads to partial or total occlusion of the airway lumen, as well as narrowing and obliteration of the small airways." },
    { pmid := 41297961, year := 2025, kind := .review, polarity := .supports, note := "This review synthesises emerging clinical, histological and experimental data suggesting that small airway obstruction from hyperconcentrated mucus leads to localised hypoxia." },
    { pmid := 43030499, year := 2026, kind := .observational, polarity := .supports, note := "Air trapping reflects small-airway obstruction caused by mucus plugging, inflammation, and airway wall remodeling." }
  ]

def st_mucusPlugging_chronicBacterialInfection : Statement where
  id := "st_mucusPlugging_chronicBacterialInfection"
  text := "mucus plugging raises chronic bacterial infection"
  claim := .effect s_mucusPlugging .pos (.phenotype s_chronicBacterialInfection)
  evidence := [
    { pmid := 34831067, year := 2021, kind := .review, polarity := .supports, note := "Mucus plugging predisposes the lungs to cycles of chronic infection and inflammation leading to lung function decline [29]." }
  ]

def st_mucusPlugging_allergicBronchopulmonaryAspergillosis : Statement where
  id := "st_mucusPlugging_allergicBronchopulmonaryAspergillosis"
  text := "mucus plugging raises allergic bronchopulmonary aspergillosis"
  claim := .effect s_mucusPlugging .pos (.phenotype p_allergicBronchopulmonaryAspergillosis)
  evidence := [
    { pmid := 41522133, year := 2025, kind := .review, polarity := .supports, note := "Among these, ABPA is a complex and underrecognized entity caused by an exaggerated immune response to colonization with Aspergillus species, most frequently A. fumigatus. Traditionally, ABPA was thought to occur primarily in individuals with asthma or cystic fibrosis (CF); however, this paradigm is evolving (1)." },
    { pmid := 42845221, year := 2026, kind := .review, polarity := .supports, note := "Allergic bronchopulmonary aspergillosis/mycosis (ABPA/ABPM) is an immunologically mediated pulmonary disorder triggered by the colonization of filamentous fungi in the airways of patients with asthma or cystic fibrosis, leading to type I and III hypersensitivity responses, eosinophilic mucus plug formation, and central bronchiectasis." },
    { pmid := 43022731, year := 2026, kind := .review, polarity := .supports, note := "Allergic Bronchopulmonary Aspergillosis (ABPA) develops when Aspergillus fumigatus persists within airway mucus in a genetically and immunologically susceptible host." },
    { pmid := 43122026, year := 2026, kind := .review, polarity := .supports, note := "Allergic bronchopulmonary aspergillosis (ABPA) is a heterogeneous immune-mediated airway disease caused by hypersensitivity to persistent airway colonization by Aspergillus fumigatus ." },
    { pmid := 43155593, year := 2026, kind := .observational, polarity := .supports, note := "Allergic bronchopulmonary aspergillosis (ABPA) is an allergic airway disease triggered by a hypersensitivity response to Aspergillus fumigatus colonizing the airways, mostly in patients with asthma or cystic fibrosis." },
    { pmid := 43188756, year := 2026, kind := .observational, polarity := .supports, note := "It is possible that persistent fungal presence in a mucus‐rich airway would lead to a higher chance of host‐antigen exposure and the systemic allergic response seen in ABPA." }
  ]

-- st_smallAirwayObstruction_bronchiectasis: no sound quote, no statement.

def st_chronicBacterialInfection_neutrophilicAirwayInflammation : Statement where
  id := "st_chronicBacterialInfection_neutrophilicAirwayInflammation"
  text := "chronic bacterial infection raises neutrophilic airway inflammation"
  claim := .effect s_chronicBacterialInfection .pos (.phenotype s_neutrophilicAirwayInflammation)
  evidence := [
    { pmid := 40769150, year := 2025, kind := .observational, polarity := .supports, note := "Furthermore, neutrophilic inflammation completely resolves where Pa clears but remains elevated where Pa persists. These data indicate that post-modulator infections are not limited to severely diseased segments and that Pa infections drive persistent lung inflammation after modulators." }
  ]

def st_chronicBacterialInfection_bronchiectasis : Statement where
  id := "st_chronicBacterialInfection_bronchiectasis"
  text := "chronic bacterial infection raises bronchiectasis"
  claim := .effect s_chronicBacterialInfection .pos (.phenotype s_bronchiectasis)
  evidence := [
    { pmid := 30986316, year := 2019, kind := .review, polarity := .supports, note := "Cystic fibrosis (CF) is an autosomal recessive disease characterized by pancreatic insufficiency and chronic endobronchial airway infection. This latter feature results in progressive bronchiectasis and ultimately respiratory failure, which is the leading cause of death in patients with CF." }
  ]

def st_chronicBacterialInfection_recurrentRespiratoryInfections : Statement where
  id := "st_chronicBacterialInfection_recurrentRespiratoryInfections"
  text := "chronic bacterial infection raises recurrent respiratory infections"
  claim := .effect s_chronicBacterialInfection .pos (.phenotype p_recurrentRespiratoryInfections)
  evidence := [
    { pmid := 43022214, year := 2026, kind := .review, polarity := .supports, note := "Furthermore, underlying chronic bacterial pulmonary infection can exacerbate pathological inflammation, accelerate the decline of lung function, and undermine host immunity against bacteria, thereby rendering patients more vulnerable to subsequent viral infections and giving rise to new peaks of infectious episodes (138)." }
  ]

def st_macrophageCFTRDysfunction_chronicBacterialInfection : Statement where
  id := "st_macrophageCFTRDysfunction_chronicBacterialInfection"
  text := "phagocytosis lowers chronic bacterial infection"
  claim := .effect s_macrophageCFTRDysfunction .neg (.phenotype s_chronicBacterialInfection)
  evidence := [
    { pmid := 36265882, year := 2023, kind := .observational, polarity := .supports, note := "Background Abnormal macrophage function caused by dysfunctional cystic fibrosis transmembrane conductance regulator (CFTR) is a critical contributor to chronic airway infections and inflammation in people with cystic fibrosis (PWCF)." }
  ]

def st_neutrophilicAirwayInflammation_neutrophilElastaseMediatedTissueInjury : Statement where
  id := "st_neutrophilicAirwayInflammation_neutrophilElastaseMediatedTissueInjury"
  text := "neutrophilic airway inflammation raises neutrophil elastase-mediated tissue injury"
  claim := .effect s_neutrophilicAirwayInflammation .pos (.phenotype s_neutrophilElastaseMediatedTissueInjury)
  evidence := [
    { pmid := 37198686, year := 2023, kind := .observational, polarity := .supports, note := "Neutrophils accumulate in the airways resulting in excess neutrophil serine protease (NSP) activity that can lead to destruction of lung tissue [2–4]. The three main NSPs include neutrophil elastase (NE), proteinase 3 (PR3), and cathepsin G (CatG)." },
    { pmid := 39293854, year := 2024, kind := .review, polarity := .supports, note := "NE, CatG and PR3 are contained within the primary (azurophilic) granules of neutrophils and are released in high concentrations during chronic inflammation [9, 37]. Increased NSP activity further impairs MCC, drives mucus hypersecretion, causes structural lung damage and weakens host defences [38–40] (figure 1)." }
  ]

def st_neutrophilElastaseMediatedTissueInjury_airwayRemodeling : Statement where
  id := "st_neutrophilElastaseMediatedTissueInjury_airwayRemodeling"
  text := "neutrophil elastase-mediated tissue injury raises airway remodeling"
  claim := .effect s_neutrophilElastaseMediatedTissueInjury .pos (.phenotype s_airwayRemodeling)
  evidence := [
    { pmid := 31756380, year := 2020, kind := .other, polarity := .supports, note := "In cystic fibrosis (CF), increased neutrophil infiltration to the lungs along with dysfunction in protease-regulatory mechanisms can lead to high local elastase concentration [22], which in turn can result in degradation of extracellular matrix and airway remodelling." },
    { pmid := 42397467, year := 2026, kind := .review, polarity := .supports, note := "When the massive release of proteases (NE, MMPs) from inflammatory cells such as neutrophils overwhelms the inhibitory capacity of antiproteases (TIMPs), it leads to direct destruction of lung tissue, resulting in declining lung function and airway remodeling, and ultimately, irreversible airflow limitation [29]." }
  ]

def st_airwayRemodeling_bronchiectasis : Statement where
  id := "st_airwayRemodeling_bronchiectasis"
  text := "airway remodeling raises bronchiectasis"
  claim := .effect s_airwayRemodeling .pos (.phenotype s_bronchiectasis)
  evidence := [
    { pmid := 12456379, year := 2003, kind := .review, polarity := .supports, note := "Furthermore, Th2-type cytokines e.g. IL-4 and IL-13 and proteases from inflammatory cells and mast cells, will also promote the release of growth factors from airway epithelial cells driving a strong and irreversible remodeling reactions in airways of patient with ABPA, resulting in bronchiectatic lesions and fibrosis." }
  ]

def st_bronchiectasis_respiratoryFailure : Statement where
  id := "st_bronchiectasis_respiratoryFailure"
  text := "bronchiectasis raises respiratory failure"
  claim := .effect s_bronchiectasis .pos (.phenotype s_respiratoryFailure)
  evidence := [
    { pmid := 14723094, year := 2003, kind := .review, polarity := .supports, note := "Bronchiectasis may be limited to one area (localised) or be more widespread (generalised). It can reduce lung function and quality of life, and may lead to respiratory failure and premature death." },
    { pmid := 39322262, year := 2024, kind := .review, polarity := .supports, note := "The main clinical features are exocrine pancreatic insufficiency and diffuse bronchiectasis with chronic airway infection leading to respiratory failure and premature death [5]." }
  ]

def st_bronchiectasis_hemoptysis : Statement where
  id := "st_bronchiectasis_hemoptysis"
  text := "bronchiectasis raises hemoptysis"
  claim := .effect s_bronchiectasis .pos (.phenotype p_hemoptysis)
  evidence := [
    { pmid := 9266882, year := 1997, kind := .observational, polarity := .supports, note := "Bronchiectasis and bleeding diathesis were major causes of moderate to severe hemoptysis while bronchitis and lung cancer were commonly associated with milder degrees of bleeding." },
    { pmid := 42044879, year := 2026, kind := .observational, polarity := .supports, note := "Furthermore, repeated inflammation can lead to bronchial artery hypertrophy, distortion, aneurysm formation, and systemic circulation–pulmonary vascular anastomosis or arterial fistula formation. These vessels are usually fragile and prone to rupture into the airways, resulting in hemoptysis." },
    { pmid := 42377159, year := 2026, kind := .review, polarity := .supports, note := "About 90% of clinically significant haemoptysis arises from rupture of the bronchial arteries, which supply the airways under systemic arterial pressure, making them inherently more fragile during chronic pulmonary inflammation, infection, or neoplastic growth.[10] Chronic diseases—including tuberculosis and bronchiectasis—cause persistent injury and irritation of airway and lung tissue, triggering local angiogenic mediators that promote hypertrophy, neovascularization, and dilatation of bronchial arteries." },
    { pmid := 42729290, year := 2026, kind := .observational, polarity := .supports, note := "Hemoptysis is among the most clinically significant complications of bronchiectasis. Chronic airway inflammation promotes hypertrophy and tortuosity of the bronchial arteries, which arise from the high-pressure systemic circulation; rupture of these remodeled, fragile vessels is the predominant source of bleeding (6). Bronchiectasis is a common cause of hemoptysis and an important contributor to moderate-to-severe hemoptysis in particular (7)." }
  ]

-- st_bronchiectasis_pneumothorax: no sound quote, no statement.

-- st_respiratoryFailure_digitalClubbing: no sound quote, no statement.

def st_impairedPancreaticOrganogenesis_cfRelatedDiabetes : Statement where
  id := "st_impairedPancreaticOrganogenesis_cfRelatedDiabetes"
  text := "pancreas development lowers cf-related diabetes"
  claim := .effect s_impairedPancreaticOrganogenesis .neg (.phenotype s_cfRelatedDiabetes)
  evidence := [
    { pmid := 42262528, year := 2026, kind := .review, polarity := .supports, note := "This therefore suggests that the CF transmembrane conductance regulator (CFTR) gene mutations that cause CF may impair pancreatic organogenesis, thus leading to CFRD." }
  ]

def st_pancreaticDuctObstruction_exocrinePancreaticTissueDestruction : Statement where
  id := "st_pancreaticDuctObstruction_exocrinePancreaticTissueDestruction"
  text := "bicarbonate transport lowers exocrine pancreatic tissue destruction"
  claim := .effect s_pancreaticDuctObstruction .neg (.phenotype s_exocrinePancreaticTissueDestruction)
  evidence := [
    { pmid := 39112965, year := 2024, kind := .mechanistic, polarity := .supports, note := "Pancreatic duct obstruction appears to be the main cause of acinar loss, as enzymes released from zymogen granules cannot reach the duodenum and instead cause cell necrosis." }
  ]

def st_pancreaticDuctObstruction_exocrinePancreaticInsufficiency : Statement where
  id := "st_pancreaticDuctObstruction_exocrinePancreaticInsufficiency"
  text := "bicarbonate transport lowers exocrine pancreatic insufficiency"
  claim := .effect s_pancreaticDuctObstruction .neg (.phenotype s_exocrinePancreaticInsufficiency)
  evidence := [
    { pmid := 8835977, year := 1996, kind := .review, polarity := .supports, note := "Obstruction of ducts and ductules produces exocrine pancreatic insufficiency, pancreatitis, cholestasis, cholelithiasis, and cirrhosis with portal hypertension." },
    { pmid := 9287984, year := 1997, kind := .observational, polarity := .supports, note := "Pancreatic insufficiency is a feature of about 85% of patients with cystic fibrosis and is believed to be caused by pancreatic autolysis after pancreatic duct obstruction." },
    { pmid := 28727474, year := 2017, kind := .review, polarity := .supports, note := "Physical and biochemical causes of EPI include decreased production and secretion of lipase, increased lipase destruction, pancreatic duct obstruction, decreased lipase stimulation and degradation, as well as gastrointestinal motility disorders." },
    { pmid := 28985688, year := 2018, kind := .review, polarity := .supports, note := "PEI can arise from a variety of medical conditions that reduce enzyme synthesis within the pancreatic parenchyma or from secondary factors that may occur despite optimal parenchymal function, such as pancreatic duct obstruction or impaired or poorly synchronized enzyme release." }
  ]

def st_exocrinePancreaticTissueDestruction_exocrinePancreaticInsufficiency : Statement where
  id := "st_exocrinePancreaticTissueDestruction_exocrinePancreaticInsufficiency"
  text := "exocrine pancreatic tissue destruction raises exocrine pancreatic insufficiency"
  claim := .effect s_exocrinePancreaticTissueDestruction .pos (.phenotype s_exocrinePancreaticInsufficiency)
  evidence := [
    { pmid := 35011616, year := 2021, kind := .review, polarity := .supports, note := "In approximately 85% of CF patients, fibrosis of the pancreas starts in utero, progressing to a complete loss of exocrine pancreas function soon after birth, i.e., exocrine pancreatic insufficiency [4]." }
  ]

def st_exocrinePancreaticTissueDestruction_cfRelatedDiabetes : Statement where
  id := "st_exocrinePancreaticTissueDestruction_cfRelatedDiabetes"
  text := "exocrine pancreatic tissue destruction raises cf-related diabetes"
  claim := .effect s_exocrinePancreaticTissueDestruction .pos (.phenotype s_cfRelatedDiabetes)
  evidence := [
    { pmid := 29366680, year := 2018, kind := .mechanistic, polarity := .supports, note := "In cystic fibrosis (CF), there is early destruction of the exocrine pancreas, and this results in a unique form of diabetes that affects approximately half of adult CF individuals." },
    { pmid := 31191067, year := 2019, kind := .review, polarity := .supports, note := "The bystander hypothesis suggests that pancreatic islets are lost as a secondary consequence of pancreatic fibrosis and is a credible explanation of how diabetes might occur in older CF patients with long-standing established pancreatic disease." },
    { pmid := 34345195, year := 2021, kind := .review, polarity := .supports, note := "The etiology of CFRD could thus both be due to damages on the exocrine pancreas with an indirect effect on pancreatic islets; and/or by an intrinsic islet defect through the presence of CFTR in the islet cells." },
    { pmid := 34345195, year := 2021, kind := .review, polarity := .refutes, note := "However, this view has been challenged as it was shown that exocrine insufficiency and pancreatic damage due to progressive CF did not necessarily correlate with CFRD diagnosis.8,9" }
  ]

def st_exocrinePancreaticInsufficiency_fatMalabsorption : Statement where
  id := "st_exocrinePancreaticInsufficiency_fatMalabsorption"
  text := "exocrine pancreatic insufficiency lowers lipid digestion"
  claim := .effect s_exocrinePancreaticInsufficiency .neg (.process s_fatMalabsorption)
  evidence := [
    { pmid := 21904592, year := 2010, kind := .review, polarity := .supports, note := "Exocrine pancreatic insufficiency can cause meteorism, diarrhea, steatorrhea, and weight loss." },
    { pmid := 25689042, year := 2015, kind := .observational, polarity := .supports, note := "Pancreatic Insufficiency (PI) is seen in the majority of patients with cystic fibrosis (CF) resulting in maldigestion and malabsorption of fat, carbohydrate and protein1." },
    { pmid := 28183317, year := 2017, kind := .review, polarity := .supports, note := "Exocrine pancreatic insufficiency (EPI) is defined by a deficiency of exocrine pancreatic enzymes resulting in an inability to maintain normal digestion. This inadequate digestion with nutrient and, especially, fat malabsorption occurs when intraduodenal levels of lipase fall below 5–10% of normal enzyme output [1], leading to pancreatic steatorrhea, weight loss, and a potential decrease in quality of life [2–5]." },
    { pmid := 31473521, year := 2019, kind := .observational, polarity := .supports, note := "In addition to the lung pathology, a main pathophysiologic concern is the viscous mucus blocking pancreatic ducts, leading to reduced production of pancreatic enzymes. Therefore, maldigestion and consequently malabsorption (particularly fat and fat-soluble vitamins) occur, resulting in steatorrhea, vitamin deficiencies, and subsequently manifest malnutrition." },
    { pmid := 37737818, year := 2023, kind := .review, polarity := .supports, note := "If EPI is left untreated, it will result in complications related to fat malabsorption and malnutrition, having a negative impact on quality of life." }
  ]

def st_exocrinePancreaticInsufficiency_fatSolubleVitaminDeficiency : Statement where
  id := "st_exocrinePancreaticInsufficiency_fatSolubleVitaminDeficiency"
  text := "exocrine pancreatic insufficiency raises fat-soluble vitamin deficiency"
  claim := .effect s_exocrinePancreaticInsufficiency .pos (.phenotype s_fatSolubleVitaminDeficiency)
  evidence := [
    { pmid := 37737818, year := 2023, kind := .review, polarity := .supports, note := "Clinical features of EPI include steatorrhea with or without diarrhea, weight loss, bloating, excessive flatulence, fat-soluble vitamin deficiencies, and protein-calorie malnutrition." },
    { pmid := 38429963, year := 2024, kind := .review, polarity := .supports, note := "Fat malabsorption can result from various underlying conditions, such as exocrine pancreatic insufficiency, bile acid disorders, or intestinal diseases. The clinical manifestations of fat malabsorption include steatorrhea, malnutrition, and deficiencies of fat-soluble vitamins." }
  ]

-- st_exocrinePancreaticInsufficiency_proteinCalorieMalnutrition: no sound quote, no statement.

def st_fatMalabsorption_fatSolubleVitaminDeficiency : Statement where
  id := "st_fatMalabsorption_fatSolubleVitaminDeficiency"
  text := "lipid digestion lowers fat-soluble vitamin deficiency"
  claim := .effect s_fatMalabsorption .neg (.phenotype s_fatSolubleVitaminDeficiency)
  evidence := [
    { pmid := 28829533, year := 2017, kind := .review, polarity := .supports, note := "Malabsorption of fat and fat-soluble vitamins (A, D, E, K) may occur and can cause subclinical deficiencies of some of these vitamins." },
    { pmid := 30110122, year := 2018, kind := .review, polarity := .supports, note := "CF patients are exposed to fat-soluble vitamins deficiency, including vitamin D. It is due to the fat malabsorption (caused by exacerbation exocrine pancreatic insufficiency), decreased sun exposure (caused by receiving antibiotics photophobia), reduction of adipose tissue and insufficient supply with food." },
    { pmid := 38429963, year := 2024, kind := .review, polarity := .supports, note := "The clinical manifestations of fat malabsorption include steatorrhea, malnutrition, and deficiencies of fat-soluble vitamins." }
  ]

def st_fatMalabsorption_proteinCalorieMalnutrition : Statement where
  id := "st_fatMalabsorption_proteinCalorieMalnutrition"
  text := "lipid digestion lowers protein-calorie malnutrition"
  claim := .effect s_fatMalabsorption .neg (.phenotype s_proteinCalorieMalnutrition)
  evidence := [
    { pmid := 31473521, year := 2019, kind := .observational, polarity := .supports, note := "Therefore, maldigestion and consequently malabsorption (particularly fat and fat-soluble vitamins) occur, resulting in steatorrhea, vitamin deficiencies, and subsequently manifest malnutrition." },
    { pmid := 33526571, year := 2021, kind := .review, polarity := .supports, note := "Pancreatic involvement includes both pancreatic exocrine insufficiency, which results in fat, protein and carbohydrate malabsorption and subsequent malnutrition, as well as insulin insufficiency and the development of CFRD." }
  ]

def st_fatMalabsorption_steatorrhea : Statement where
  id := "st_fatMalabsorption_steatorrhea"
  text := "lipid digestion lowers steatorrhea"
  claim := .effect s_fatMalabsorption .neg (.phenotype p_steatorrhea)
  evidence := [
    { pmid := 42084532, year := 2026, kind := .review, polarity := .supports, note := "In people with cystic fibrosis (pwCF), identification of exocrine pancreatic insufficiency (EPI) is essential to prevent steatorrhea and, if not managed actively, can lead to catastrophic consequences." },
    { pmid := 42110147, year := 2026, kind := .observational, polarity := .supports, note := "EPI symptoms typically result from fat malabsorption and include steatorrhea, poor growth, and fat‐soluble vitamin deficiencies. Genetic EPI is most commonly observed in children as part of cystic fibrosis (CF) or Shwachman–Diamond syndrome, often associated with other systemic manifestations, such as respiratory or hematological abnormalities." }
  ]

def st_fatSolubleVitaminDeficiency_cfBoneDisease : Statement where
  id := "st_fatSolubleVitaminDeficiency_cfBoneDisease"
  text := "fat-soluble vitamin deficiency raises cf bone disease"
  claim := .effect s_fatSolubleVitaminDeficiency .pos (.phenotype s_cfBoneDisease)
  evidence := [
    { pmid := 33053816, year := 2020, kind := .observational, polarity := .supports, note := "Clinical or subclinical deficiencies in fat-soluble vitamins may cause long-term health disorders, including neurological manifestations, osteoporosis and osteopenia, and result in higher morbidity and disease severity [5,25,29,30,31,32]." },
    { pmid := 36678791, year := 2023, kind := .review, polarity := .supports, note := "Other complications of CF are represented by a CF-related diabetes, that could determine and worsen malnutrition and CF-related liver disease which associates specific nutritional deficiencies (fat-soluble vitamins, essential fatty acid, calcium), that can lead to osteopenia and osteoporosis [34,35,36,37]." }
  ]

def st_proteinCalorieMalnutrition_cfBoneDisease : Statement where
  id := "st_proteinCalorieMalnutrition_cfBoneDisease"
  text := "protein-calorie malnutrition raises cf bone disease"
  claim := .effect s_proteinCalorieMalnutrition .pos (.phenotype s_cfBoneDisease)
  evidence := [
    { pmid := 17272788, year := 2007, kind := .observational, polarity := .refutes, note := "These data suggest that the origin of CF bone disease in early childhood may be independent of nutritional status or disease severity." },
    { pmid := 21233000, year := 2011, kind := .review, polarity := .supports, note := "The numerous pathophysiological mechanisms that contribute to diminish bone strength in CF patients include exocrine pancreatic failure with malabsorption, protein-calorie malnutrition, inflammation related to recurrent infection, and deficiencies in vitamins D and K." },
    { pmid := 25105995, year := 2014, kind := .review, polarity := .supports, note := "Major contributing factors for CF-related bone disease include vitamin D and vitamin K malabsorption, poor nutritional status, physical inactivity, chronic inflammation, glucocorticoid therapy, delayed puberty and early hypogonadism [44, 45]." },
    { pmid := 33143143, year := 2020, kind := .observational, polarity := .supports, note := "Among the main risk factors for bone loss in CF are poor nutritional status, vitamin D and K deficiencies, calcium, hypogonadism, glucocorticoid use, physical inactivity, CFTR dysfunction, and exacerbations of lung infections. To a lesser extent, deficiencies of copper, phosphorus, magnesium, zinc, essential fatty acids and proteins, and an excess of vitamin A may have etiological roles [59]." },
    { pmid := 36607849, year := 2023, kind := .observational, polarity := .supports, note := "CF related bone disease (CFBD) defined as low bone mineral density (BMD) is frequently encountered in adult patients (13%–34%). Many factors including CFTR dysfunction, calcium deficiency, malnutrition and CF related diabetes contribute to its development and severity." }
  ]

def st_proteinCalorieMalnutrition_rectalProlapse : Statement where
  id := "st_proteinCalorieMalnutrition_rectalProlapse"
  text := "protein-calorie malnutrition raises rectal prolapse"
  claim := .effect s_proteinCalorieMalnutrition .pos (.phenotype p_rectalProlapse)
  evidence := [
    { pmid := 39091664, year := 2024, kind := .review, polarity := .supports, note := "CF, with intractable cough and increased intra-abdominal pressure, copious diarrheal stools, and malnutrition was felt to contribute to rectal prolapse." },
    { pmid := 39867030, year := 2024, kind := .observational, polarity := .supports, note := "Malnutrition is another predisposing condition to rectal prolapse because it causes hypoproteinemia, leading to mucosal edema, and also reduces the ischiorectal fat pad. Reducing the ischiorectal fat pad decreases perirectal support [3,7]." }
  ]

-- st_proteinCalorieMalnutrition_gastroesophagealReflux: no sound quote, no statement.

def st_proteinCalorieMalnutrition_delayedPuberty : Statement where
  id := "st_proteinCalorieMalnutrition_delayedPuberty"
  text := "protein-calorie malnutrition raises delayed puberty"
  claim := .effect s_proteinCalorieMalnutrition .pos (.phenotype p_delayedPuberty)
  evidence := [
    { pmid := 41932618, year := 2026, kind := .review, polarity := .supports, note := "Mechanisms for delayed growth and puberty in chronic disease include malnutrition, inflammation, alterations of the growth hormone axis, chronic corticosteroid use, and changes to gonadotropin signaling or release." },
    { pmid := 42266541, year := 2026, kind := .observational, polarity := .supports, note := "Undernutrition is a well-recognized cause of impaired linear growth and delayed pubertal progression, but in this patient it was more likely secondary than primary." },
    { pmid := 42884749, year := 2026, kind := .review, polarity := .supports, note := "Children with Crohn’s disease often experience weight loss or FW due to reduced dietary intake (from pain, nausea, or anorexia), loss of proteins because of intestinal mucosal inflammation, and/or malabsorption [50,51]. This can lead to micronutrient deficiencies and delayed puberty or stunting if not addressed [50]." },
    { pmid := 43047471, year := 2026, kind := .observational, polarity := .supports, note := "Her delayed puberty is most likely functional, reflecting suppression of hypothalamic gonadotropin-releasing hormone secretion by hypothyroidism, undernutrition, and inflammation." }
  ]

def st_proteinCalorieMalnutrition_failureToThrive : Statement where
  id := "st_proteinCalorieMalnutrition_failureToThrive"
  text := "protein-calorie malnutrition raises failure to thrive"
  claim := .effect s_proteinCalorieMalnutrition .pos (.phenotype p_failureToThrive)
  evidence := [
    { pmid := 41658648, year := 2026, kind := .observational, polarity := .supports, note := "EPI can lead to clinical manifestations such as steatorrhea, failure to thrive, and malnutrition in affected neonates [1,2]. In neonates, EPI may be due to congenital disorders such as cystic fibrosis (CF), Shwachman-Diamond syndrome, Johanson-Blizzard syndrome, pancreatic agenesis, or pancreatic hypoplasia [3]." },
    { pmid := 42084532, year := 2026, kind := .review, polarity := .supports, note := "Common symptoms of EPI include steatorrhea and weight loss/poor weight gain despite increased appetite, but these symptoms are neither sensitive in early stages nor specific for EPI [35]." },
    { pmid := 43170069, year := 2026, kind := .observational, polarity := .supports, note := "Children with cystic fibrosis (CF) typically suffer from gastrointestinal (GI) issues, including gut inflammation, poor digestion, and poor nutrient absorption. These symptoms can affect the gut microbiome, contributing to malnourishment and poor growth in children with CF." }
  ]

def st_proteinCalorieMalnutrition_shortStature : Statement where
  id := "st_proteinCalorieMalnutrition_shortStature"
  text := "protein-calorie malnutrition raises short stature"
  claim := .effect s_proteinCalorieMalnutrition .pos (.phenotype p_shortStature)
  evidence := [
    { pmid := 23947590, year := 2013, kind := .review, polarity := .supports, note := "It is also important to rule out malnutrition as a cause of poor growth [9,119]." },
    { pmid := 41711426, year := 2026, kind := .observational, polarity := .supports, note := "Glucose metabolism and nutritional status should be monitored closely in pwCF, as these factors may contribute to impaired linear growth." },
    { pmid := 42884749, year := 2026, kind := .review, polarity := .supports, note := "If untreated, prolonged malnutrition in FW can lead to short stature, developmental delays and other long-term cognitive and/or health consequences [18]." }
  ]

def st_intestinalObstruction_meconiumIleus : Statement where
  id := "st_intestinalObstruction_meconiumIleus"
  text := "intestinal obstruction raises meconium ileus"
  claim := .effect s_intestinalObstruction .pos (.phenotype p_meconiumIleus)
  evidence := [
    { pmid := 40959767, year := 2025, kind := .observational, polarity := .supports, note := "One of the earliest manifestations of CF is meconium ileus (MI), which is defined as an obstruction at the level of the terminal ileum that occurs during the perinatal period and is caused by the impaction of abnormally thick meconium.2" },
    { pmid := 41938414, year := 2026, kind := .observational, polarity := .supports, note := "Meconium ileus (MI) happens when a newborn’s intestines get blocked by thick, sticky meconium in the terminal ileum. Studies show that the pathophysiology is related to dehydration of the luminal content due to impaired chloride secretion via the CFTR channel, resulting in highly viscous, inspissated meconium[1]." },
    { pmid := 42588086, year := 2026, kind := .observational, polarity := .supports, note := "Simple MI is defined as an obstruction with thick, inspissated meconium in the small intestine." },
    { pmid := 43176001, year := 2026, kind := .observational, polarity := .supports, note := "Simple meconium ileus is characterized by failure to pass meconium within the first 24–48 h of life due to obstruction of the terminal ileum by abnormally thick and inspissated meconium, resulting in progressive bowel distension [6]." }
  ]

def st_intestinalObstruction_distalIntestinalObstructionSyndrome : Statement where
  id := "st_intestinalObstruction_distalIntestinalObstructionSyndrome"
  text := "intestinal obstruction raises intestinal obstruction"
  claim := .effect s_intestinalObstruction .pos (.phenotype p_distalIntestinalObstructionSyndrome)
  evidence := [
    { pmid := 21384135, year := 2011, kind := .review, polarity := .supports, note := "Meconium ileus (MI) at birth, distal intestinal obstruction syndrome (DIOS, formerly designated “meconium ileus equivalent”), and constipation are all consequences of the increased viscosity of intestinal mucus and the prolonged intestinal transit time in CF [2–5]." },
    { pmid := 21658638, year := 2011, kind := .review, polarity := .supports, note := "Complete or incomplete intestinal obstruction by viscid faecal material in the terminal ileum and proximal colon - distal intestinal obstruction syndrome (DIOS) - is a common complication in cystic fibrosis." },
    { pmid := 34936085, year := 2021, kind := .review, polarity := .supports, note := "Constipation occurs when there is gradual faecal impaction of the colon, but DIOS occurs when there is an accumulation of faeces and sticky mucus, forming a mass in the distal part of the small intestine. The mass may partially block the intestine (incomplete DIOS) or completely block the intestine (complete DIOS)." },
    { pmid := 34936086, year := 2021, kind := .review, polarity := .supports, note := "Distal intestinal obstruction syndrome (DIOS) is an important morbidity in cystic fibrosis. It is the result of the accumulation of viscid faecal material within the bowel which combines with thick, sticky mucus produced in the intestines of people with cystic fibrosis." },
    { pmid := 37601469, year := 2023, kind := .observational, polarity := .supports, note := "Distal intestinal obstruction syndrome (DIOS) is one of the most important gastrointestinal complications of CF. It is caused by inspissated mucofeculant intestinal contents that completely or partially block the small bowel lumen." },
    { pmid := 40720490, year := 2025, kind := .observational, polarity := .supports, note := "While DIOS and chronic constipation may present with abdominal pain and bloating, mechanistically, DIOS refers incomplete or complete obstruction within the distal small intestine due to mucus and fecal matter, whereas constipation results from accumulation of stool within the colon [6]." },
    { pmid := 41976926, year := 2026, kind := .review, polarity := .supports, note := "In fact, recurrent intestinal obstruction due to inspissated fecal material, known as distal intestinal obstruction syndrome (DIOS), occurs more frequently in patients with a history of neonatal MI, with a risk of approximately 50% compared with about 15% in the overall pwCF [3]." }
  ]

def st_hepatobiliaryObstruction_focalBiliaryCirrhosis : Statement where
  id := "st_hepatobiliaryObstruction_focalBiliaryCirrhosis"
  text := "hepatobiliary obstruction raises biliary cirrhosis"
  claim := .effect s_hepatobiliaryObstruction .pos (.phenotype p_focalBiliaryCirrhosis)
  evidence := [
    { pmid := 17901760, year := 2007, kind := .review, polarity := .supports, note := "Focal biliary cirrhosis, resulting from biliary obstruction and progressive periportal fibrosis, is the most clinically relevant problem, because extension of the initially focal fibrogenic process may lead to multilobular biliary cirrhosis, portal hypertension and eventually liver failure." },
    { pmid := 30947876, year := 2019, kind := .review, polarity := .supports, note := "As such, liver biopsies early in pediatric patients have demonstrated mucus-plugging in cholangiocytes.16 These changes can lead to periductal inflammation, damage to cholangiocytes, bile duct proliferation, and periportal fibrosis (Figure 2a).14 For this reason, CFLD typically presents as a cholestatic liver disease with the typical, well described hepatic lesion of focal biliary cirrhosis, particularly in the pediatric population and in patients with more severe mutations (Figure 2b).2, 17" }
  ]

def st_hepatobiliaryObstruction_portalHypertension : Statement where
  id := "st_hepatobiliaryObstruction_portalHypertension"
  text := "hepatobiliary obstruction raises portal hypertension"
  claim := .effect s_hepatobiliaryObstruction .pos (.phenotype p_portalHypertension)
  evidence := [
    { pmid := 8771510, year := 1996, kind := .observational, polarity := .supports, note := "Liver transplantation was necessary in the three patients with cystic fibrosis because of portal hypertension secondary to either hepatic fibrosis or established cirrhosis in addition to their advanced lung disease." },
    { pmid := 17901760, year := 2007, kind := .review, polarity := .supports, note := "Focal biliary cirrhosis, resulting from biliary obstruction and progressive periportal fibrosis, is the most clinically relevant problem, because extension of the initially focal fibrogenic process may lead to multilobular biliary cirrhosis, portal hypertension and eventually liver failure." },
    { pmid := 30404037, year := 2019, kind := .observational, polarity := .supports, note := "Cystic fibrosis liver disease (CFLD) has long been postulated to be secondary to dysfunctional cystic fibrosis transmembrane conductance regulator in the apical biliary epithelium, leading to bile stasis and eventually cirrhosis with portal hypertension." },
    { pmid := 31745411, year := 2019, kind := .review, polarity := .supports, note := "However, multilobular cirrhosis develops in a small subset of patients leading to the development of portal hypertension, splenomegaly, and hypersplenism." },
    { pmid := 36114932, year := 2023, kind := .observational, polarity := .refutes, note := "This study demonstrates that non-cirrhotic portal hypertension or obliterative portal venopathy is the predominant hepatic pathophysiology in adult CF patients requiring liver transplantation." },
    { pmid := 41070102, year := 2025, kind := .observational, polarity := .supports, note := "CFTR is expressed in the biliary epithelium, where dysfunction alters bile secretion and flow, contributing to cholangiopathy and eventually portal hypertension." }
  ]

def st_sweatGlandDysfunction_hyponatremicDehydration : Statement where
  id := "st_sweatGlandDysfunction_hyponatremicDehydration"
  text := "chloride transport lowers hyponatremic dehydration"
  claim := .effect s_sweatGlandDysfunction .neg (.phenotype s_hyponatremicDehydration)
  evidence := [
    { pmid := 21184099, year := 2011, kind := .observational, polarity := .supports, note := "We identified a novel autosomal recessive form of isolated salt wasting in sweat, which leads to severe infantile hyponatremic dehydration." }
  ]

def st_hyponatremicDehydration_failureToThrive : Statement where
  id := "st_hyponatremicDehydration_failureToThrive"
  text := "hyponatremic dehydration raises failure to thrive"
  claim := .effect s_hyponatremicDehydration .pos (.phenotype p_failureToThrive)
  evidence := [
    { pmid := 36771186, year := 2023, kind := .review, polarity := .supports, note := "CF pediatric patients may be at an increased risk of sodium depletion, which may lead to impaired growth and can trigger electrolyte disturbances, especially when it occurs in infants, because of their low sodium containing diet (breastmilk < 7 mmol/L and infant formula < 15 mmol/L), the larger relative body surface area, and immature homeostatic mechanism [10,127,128,129,130]." },
    { pmid := 38893705, year := 2024, kind := .review, polarity := .supports, note := "An overall body sodium deficit may arise from excessive intestinal sodium losses when an ileostomy is present, contributing to metabolic acidosis and poor weight gain [2]." },
    { pmid := 41251793, year := 2026, kind := .review, polarity := .supports, note := "Sodium depletion may contribute to growth failure and hypotension." },
    { pmid := 42797017, year := 2026, kind := .observational, polarity := .supports, note := "Sodium deficiency can lead to impaired growth in infants [36]." }
  ]

def st_vasDeferensAgenesis_maleInfertility : Statement where
  id := "st_vasDeferensAgenesis_maleInfertility"
  text := "vas deferens agenesis raises male infertility"
  claim := .effect s_vasDeferensAgenesis .pos (.phenotype p_maleInfertility)
  evidence := [
    { pmid := 9851748, year := 1998, kind := .review, polarity := .supports, note := "Screening for cystic fibrosis gene mutations should also be performed in azoospermia caused by congenital absence of the vas deferens and seminal vesicles." },
    { pmid := 26813518, year := 2014, kind := .review, polarity := .supports, note := "OA caused by CUAVD/CBAVD requires cystic fibrosis mutation testing (including less common variants identified specifically in CBAVD population) of the patient (who otherwise demonstrates normal volume testes and normal FSH) and his partner." },
    { pmid := 28376421, year := 2017, kind := .observational, polarity := .supports, note := "CAVD is responsible of 1–2% of male infertility [4], generally caused by CBAVD and a small number caused by CUAVD due to obstruction in the contralateral vas deferens." },
    { pmid := 29484681, year := 2018, kind := .observational, polarity := .supports, note := "Congenital absence of the vas deferens (CAVD) is a relatively rare anomaly that may contribute to male infertility." },
    { pmid := 32722328, year := 2020, kind := .review, polarity := .supports, note := "Moreover, Xu et al. (2014) [25] consider CBAVD as an abnormality in the male reproductive system, directly connected with the obstruction of sperm outflow into the urethra. On the basis of data review, the authors concluded that this impairment is responsible for 2% of cases of male infertility." },
    { pmid := 35222530, year := 2022, kind := .review, polarity := .supports, note := "Its main manifestation is the absence of the bilateral vas deferens, wherein the sperm produced by the testes fail to be exported after passing through the epididymis, resulting in male infertility (Bieth et al., 2021)." },
    { pmid := 36604502, year := 2023, kind := .observational, polarity := .supports, note := "Congenital bilateral absence of the vas deferens (CBAVD) accounts for about 2–6% of male infertility and 25% of obstructive azoospermia (OA), which is a significantly contributing factor to male infertility1." },
    { pmid := 41009940, year := 2025, kind := .review, polarity := .supports, note := "Up to 97–98% of men with CF are infertile due to obstructive azoospermia from congenital bilateral absence of the vas deferens (CBAVD) [6]." }
  ]

-- st_sinonasalDisease_nasalPolyposis: no sound quote, no statement.

def st_sinonasalDisease_chronicSinusitis : Statement where
  id := "st_sinonasalDisease_chronicSinusitis"
  text := "sinonasal disease raises chronic sinusitis"
  claim := .effect s_sinonasalDisease .pos (.phenotype p_chronicSinusitis)
  evidence := [
    { pmid := 28989817, year := 2017, kind := .review, polarity := .supports, note := "Although pulmonary demise is the most common cause of death, the majority of patients with CF invariably develop chronic rhinosinusitis (CRS) due to infected, mucous-filled sinuses and marked swelling of sinonasal mucosa." },
    { pmid := 32168995, year := 2020, kind := .review, polarity := .supports, note := "CRS is nearly universal in patients with CF and contributes to the morbidity of the disease. As in the lower airways, the CFTR protein is critical in the sinonasal mucosa for normal mucociliary clearance. Decreased mucociliary clearance in the sinonasal tract results in chronic sinus infections, hypoplastic sinuses, and potential for bacterial seeding of the lungs." },
    { pmid := 38063253, year := 2023, kind := .review, polarity := .supports, note := "Cystic fibrosis (CF) is a life-shortening, autosomal recessive disease that leads to abnormal electrolyte concentration in exocrine secretions. Secretion stasis in paranasal sinuses determines chronic rhinosinusitis (CRS) and nasal polyposis." }
  ]

def st_cfBoneDisease_osteoporosis : Statement where
  id := "st_cfBoneDisease_osteoporosis"
  text := "cf bone disease raises osteoporosis"
  claim := .effect s_cfBoneDisease .pos (.phenotype p_osteoporosis)
  evidence := [
    { pmid := 11259244, year := 2001, kind := .observational, polarity := .refutes, note := "Osteopenia and osteoporosis in CF may be caused more by malnutrition and chronic use of intravenous or oral corticosteroids than by a CF related inherent defect in BMD." }
  ]

def st_bronchiectasis_recurrentRespiratoryInfections : Statement where
  id := "st_bronchiectasis_recurrentRespiratoryInfections"
  text := "bronchiectasis raises recurrent respiratory infections"
  claim := .effect s_bronchiectasis .pos (.phenotype p_recurrentRespiratoryInfections)
  evidence := [
    { pmid := 39160616, year := 2024, kind := .observational, polarity := .supports, note := "Bronchiectasis is a permanent dilation of the bronchi that causes symptoms, such as cough producing a large amount of sputum, recurrent respiratory infections, and breathlessness." },
    { pmid := 40901375, year := 2025, kind := .review, polarity := .supports, note := "Bronchiectasis is a chronic respiratory condition characterised by irreversible dilation of the bronchi, leading to recurrent respiratory infections and chronic inflammation." },
    { pmid := 41878279, year := 2026, kind := .observational, polarity := .supports, note := "Bronchiectasis is a chronic pulmonary disorder characterised by irreversible dilatation of the bronchi, leading to chronic cough, sputum production and recurrent respiratory infections [1]." },
    { pmid := 42256969, year := 2026, kind := .observational, polarity := .supports, note := "Among these, bronchiectasis is one of the most common and clinically significant sequelae, predisposing patients to recurrent infections and progressive lung damage [2]." },
    { pmid := 42506029, year := 2026, kind := .review, polarity := .supports, note := "Bronchiectasis is a chronic respiratory disorder marked by the abnormal and irreversible widening of the bronchial airways, resulting in persistent productive cough, recurrent respiratory infections, and significant symptom burden [1]." }
  ]

end BioLean.Diseases.CysticFibrosis
