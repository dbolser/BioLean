import BioLean
import BioLean.Lib.Diseases.SickleCellDisease.JoinEntities

/-! Rendered by `scripts/evidence/link_evidence.py` from `data/evidence/sickle_cell_disease/joins/marks.tsv`. Do not edit by hand.
Only quotes the checker marked sound are used; each note is the quote, found word for word in
the cited paper. No person has checked these marks. -/

namespace BioLean.Diseases.SickleCellDisease

def gene_HBB_hemoglobinPolymerization : Statement where
  id := "gene_HBB_hemoglobinPolymerization"
  text := "HBB raises hemoglobin polymerization"
  claim := .effect g_hbb .pos (.phenotype s_hemoglobinPolymerization)
  evidence := [
    { pmid := 19610078, year := 2009, kind := .review, polarity := .supports, note := "Sickle cell disease has been very well characterized as a single amino acid molecular disorder of hemoglobin leading to its pathological polymerization, with resulting red cell rigidity that causes poor microvascular blood flow, with consequent tissue ischemia and infarction." },
    { pmid := 28385699, year := 2017, kind := .review, polarity := .supports, note := "Although the root cause of sickle cell disease is the polymerization of hemoglobin S (HbS) to form fibers that make red cells less flexible, most drugs currently being assessed in clinical trials are targeting the downstream sequelae of this primary event." },
    { pmid := 40124403, year := 2025, kind := .review, polarity := .supports, note := "The self-assembly of deoxygenated sickle hemoglobin molecules into ordered fiber structures has consequences extending to the cellular and rheological levels, stiffening red blood cells and inducing pathological flow behavior." },
    { pmid := 40573180, year := 2025, kind := .inVitro, polarity := .supports, note := "Sickle cell disease (SCD) is caused by a β-globin gene mutation (βGlu6Val) that produces sickle hemoglobin (HbS). When deoxygenated, HbS polymerizes, leading to red blood cell (RBC) sickling; therefore, hemoglobin is a central therapeutic target for SCD." },
    { pmid := 41220897, year := 2025, kind := .review, polarity := .supports, note := "This mutation produces abnormal sickle haemoglobin (HbS), which polymerises under hypoxic conditions, causing red blood cells (RBCs) to assume a rigid, sickle shape." },
    { pmid := 41557517, year := 2026, kind := .mechanistic, polarity := .supports, note := "The disease is caused by inheritance of sickle hemoglobin (HbS) that polymerizes when deoxygenated, to form fibers that stiffen and deforms (sickles) RBCs." },
    { pmid := 42247988, year := 2026, kind := .review, polarity := .supports, note := "Sickle cell anemia is caused by a single missense mutation in the human beta globin gene (HBB) that replaced glutamic acid with valine at position 7(p.Glu7Val), producing sickle hemoglobin (HbS) and promoting polymer formation under deoxygenated conditions." },
    { pmid := 42602612, year := 2026, kind := .observational, polarity := .supports, note := "Hb S (c.20A>T; Glu6Val substitution) causes erythrocyte sickling under hypoxic conditions due to polymerization of deoxygenated HbS tetramers, underpinning the vaso-occlusive and hemolytic pathophysiology of sickle cell disease (Tesio & Bauer, 2023; Jaing et al., 2021)." },
    { pmid := 42652065, year := 2026, kind := .review, polarity := .supports, note := "The molecular etiology of SCD resides in a single nucleotide substitution in the HBB gene (c.20A>T; p.Glu6Val), which replaces a negatively charged glutamic acid residue with a hydrophobic valine at the sixth position of the β-globin chain. The resulting hemoglobin S (HbS) molecule is functionally competent in the oxygenated (R-state) conformation but undergoes concentration-dependent, oxygen-sensitive polymerization in the deoxygenated (T-state), forming the rigid, insoluble fibers that distort erythrocytes into the characteristic sickle morphology and initiate the pathophysiological cascade of SCD [3,4]." },
    { pmid := 43087923, year := 2026, kind := .review, polarity := .supports, note := "HbS results from a missense variant in the hemoglobin subunit beta (HBB) gene that replaces glutamic acid with valine at the sixth position of the β-globin chain [2]. Under deoxygenated conditions, HbS polymerizes into rigid intracellular fibers that distort red blood cell (RBC) morphology, increase cellular rigidity, and reduce deformability [3]." }
  ]

def drug_voxelotor_hemoglobinPolymerization : Statement where
  id := "drug_voxelotor_hemoglobinPolymerization"
  text := "voxelotor lowers hemoglobin polymerization"
  claim := .effect voxelotor .neg (.phenotype s_hemoglobinPolymerization)
  evidence := [
    { pmid := 32401469, year := 2006, kind := .review, polarity := .supports, note := "Voxelotor is an orally administered drug that binds to hemoglobin S, inhibiting polymerization." },
    { pmid := 41111336, year := 2025, kind := .inVitro, polarity := .supports, note := "GBT440, a HbS polymerization inhibitor, initially showed clinical benefit by allosterically increasing hemoglobin oxygen (Hb-O2) affinity, thereby inhibiting polymer formation." },
    { pmid := 43087923, year := 2026, kind := .review, polarity := .supports, note := "Voxelotor (Oxbryta) preferentially bound and stabilized the nonpolymerizing, high oxygen-affinity R conformation of hemoglobin, thereby reducing the amount of deoxygenated HbS available for polymerization [31,75]." }
  ]

def drug_hydroxyurea_hemoglobinPolymerization : Statement where
  id := "drug_hydroxyurea_hemoglobinPolymerization"
  text := "hydroxyurea lowers hemoglobin polymerization"
  claim := .effect hydroxyurea .neg (.phenotype s_hemoglobinPolymerization)
  evidence := [
    { pmid := 42334731, year := 2026, kind := .observational, polarity := .supports, note := "The drug conventionally standardized by the United States Food and Drug Administration (US FDA) for the treatment of the disease is hydroxyurea (HU), which aims to increase fetal hemoglobin (HbF), thereby reducing HbS polymerization and erythrocyte density and inhibiting the sickling of red blood cells [4]." },
    { pmid := 42364035, year := 2026, kind := .observational, polarity := .supports, note := "These findings support the biological plausibility of the improvements observed in this cohort, as hydroxyurea increases fetal hemoglobin production, thereby reducing hemoglobin S polymerization, red cell sickling, and vascular obstruction." },
    { pmid := 43087923, year := 2026, kind := .review, polarity := .supports, note := "The therapeutic benefits of hydroxyurea are primarily attributed to its ability to increase fetal hemoglobin (HbF) levels. HbF interferes with HbS polymer formation and reduces RBC sickling [40,41,42]." }
  ]

def drug_lovotibeglogene_hemoglobinPolymerization : Statement where
  id := "drug_lovotibeglogene_hemoglobinPolymerization"
  text := "lovotibeglogene autotemcel lowers hemoglobin polymerization"
  claim := .effect lovotibeglogeneAutotemcel .neg (.phenotype s_hemoglobinPolymerization)
  evidence := [
    { pmid := 34898139, year := 2022, kind := .observational, polarity := .supports, note := "Gene therapy with the use of LentiGlobin for sickle cell disease (bb1111; lovotibeglogene autotemcel) consists of autologous transplantation of hematopoietic stem and progenitor cells transduced with the BB305 lentiviral vector encoding a modified β-globin gene, which produces an antisickling hemoglobin, HbA T87Q ." },
    { pmid := 38327940, year := 2024, kind := .review, polarity := .supports, note := "BB305 is a lentiviral vector that encodes a modified globin gene that produces the antisickling hemoglobin, HbAT87Q, and is used in gene therapy for sickle cell disease (bb1111; lovotibeglogene autotemcel) [4]." },
    { pmid := 41281092, year := 2025, kind := .review, polarity := .supports, note := "Lovo-cel utilizes a lentiviral vector to introduce a modified β-globin gene (HbA^T87Q) into autologous hematopoietic stem cells, enabling production of antisickling hemoglobin." },
    { pmid := 41463103, year := 2025, kind := .review, polarity := .supports, note := "The HbAT87Q protein was specifically designed to sterically inhibit HbS polymerization, and preclinical studies have shown the capacity of Lovo-Cel-mediated endogenous expression of βT87Q to inhibit HbS polymerization [24,28]." },
    { pmid := 41773269, year := 2026, kind := .review, polarity := .supports, note := "Lovotibeglogene autotemcel utilizes a lentiviral viral vector to transduce patients’ HSCs with a genetically engineered variant of HbA, HbAT87Q. HbAT87Q features a point substitution of threonine to glutamine at position 87. This substitution sterically inhibits the sickling of HbS.76" },
    { pmid := 42193948, year := 2026, kind := .review, polarity := .supports, note := "This lentiviral-based approach introduces a modified β-globin gene encoding the anti-sickling hemoglobin HbAT87Q. This strategy leads to the production of a hemoglobin variant that reduces HbS polymerization." },
    { pmid := 42511925, year := 2026, kind := .review, polarity := .supports, note := "Lovo-cel is a one-time ex vivo lentiviral gene addition therapy that introduces a modified β-globin gene into autologous CD34+ cells, resulting in production of the anti-sickling haemoglobin HbA^T87Q [41,42,43]." },
    { pmid := 42652065, year := 2026, kind := .review, polarity := .supports, note := "Lovotibeglogene autotemcel (lovo-cel; Lyfgenia™, bluebird bio) deploys a lentiviral vector to introduce an anti-sickling β-globin transgene (βA-T87Q) into autologous HSPCs; in the HGB-206 Group C cohort, 28 of 35 patients achieved complete resolution of severe VOCs during follow-up [11]." },
    { pmid := 43087923, year := 2026, kind := .review, polarity := .supports, note := "Lovotibeglogene autotemcel (lovo-cel; LYFGENIA), developed by bluebird bio (now Genetix Biotherapeutics), uses a self-inactivating lentiviral vector to insert a modified β-globin gene into autologous hematopoietic stem cells. The introduced gene produces HbAT87Q, an anti-sickling hemoglobin that functions similarly to normal adult hemoglobin and reduces the relative intracellular concentration of HbS [12,60]." }
  ]

def drug_exagamglogene_hemoglobinPolymerization : Statement where
  id := "drug_exagamglogene_hemoglobinPolymerization"
  text := "exagamglogene autotemcel lowers hemoglobin polymerization"
  claim := .effect exagamglogeneAutotemcel .neg (.phenotype s_hemoglobinPolymerization)
  evidence := [
    { pmid := 43087923, year := 2026, kind := .review, polarity := .supports, note := "Exagamglogene autotemcel (exa-cel; CASGEVY), developed by Vertex Pharmaceuticals, uses CRISPR-Cas9 editing to disrupt the erythroid-specific enhancer of BCL11A, a transcriptional repressor of γ-globin expression. Reduced BCL11A activity reactivates fetal hemoglobin production in developing erythrocytes. HbF interferes with HbS polymerization, thereby reducing sickling without directly correcting the disease-causing HBB mutation [13,59]." }
  ]

def drug_crizanlizumab_endothelialActivationAndLeukocyteRecruitment : Statement where
  id := "drug_crizanlizumab_endothelialActivationAndLeukocyteRecruitment"
  text := "crizanlizumab lowers endothelial activation and leukocyte recruitment"
  claim := .effect crizanlizumab .neg (.phenotype s_endothelialActivationAndLeukocyteRecruitment)
  evidence := [
    { pmid := 39568425, year := 2025, kind := .mechanistic, polarity := .supports, note := "Crizanlizumab is a humanized monoclonal antibody that binds to P-selectin (CD62P) on the surface of activated endothelial cells and platelets and blocks its interaction with P-selectin glycoprotein ligand-1, predominantly on leukocytes,8 thereby attenuating cellular recruitment and heterocellular aggregate formation in the vasculature.9" },
    { pmid := 43087923, year := 2026, kind := .review, polarity := .supports, note := "Crizanlizumab (Adakveo) is a monoclonal antibody that binds P-selectin and blocks its interactions with P-selectin glycoprotein ligand 1, thereby disrupting adhesive interactions among sickle erythrocytes, leukocytes, platelets, and the vascular endothelium [71]." }
  ]

def drug_glutamine_chronicHemolysis : Statement where
  id := "drug_glutamine_chronicHemolysis"
  text := "L-glutamine lowers chronic hemolysis"
  claim := .effect lGlutamine .neg (.phenotype s_chronicHemolysis)
  evidence := [
    { pmid := 40560029, year := 2025, kind := .review, polarity := .supports, note := "Clinical and preclinical evidence indicates that L-glutamine increases NAD redox potential and NADH levels in sickle RBCs, potentially decreasing oxidative susceptibility and contributing to clinical improvements [13,14,15,16]." },
    { pmid := 41664386, year := 2026, kind := .observational, polarity := .supports, note := "The findings indicate an oxidative-stress mechanism: L-glutamine, as a nicotinamide adenine dinucleotide precursor, enhances redox defenses (e.g., glutathione), reduces hemolysis and endothelial adhesion, and may improve vascular function and nitric oxide bioavailability." },
    { pmid := 42957242, year := 2026, kind := .review, polarity := .supports, note := "L-Glutamine acts as an antioxidant by increasing NADH, ratio of NADH to NAD+, Glutathione and Arginine (which may further function as a vasodilator via generation of nitric oxide). All of these have a combinatorial effect of decreasing RBC sickling, hemolysis, and adhesion to endothelium." }
  ]

def drug_deferiprone_chronicOrganDamage : Statement where
  id := "drug_deferiprone_chronicOrganDamage"
  text := "deferiprone lowers chronic organ damage"
  claim := .effect deferiprone .neg (.phenotype s_chronicOrganDamage)
  evidence := [
    { pmid := 42883904, year := 2026, kind := .review, polarity := .supports, note := "Current clinical evidence robustly supports the established role of iron chelation therapy with deferoxamine, deferiprone, and deferasirox in reducing systemic iron burden and preventing iron-mediated organ injury in transfusion-dependent patients." }
  ]

end BioLean.Diseases.SickleCellDisease
