import BioLean
import BioLean.Lib.Diseases.CoronaryArteryDisease
import BioLean.Lib.Diseases.CoronaryArteryDisease.JoinEntities

/-! Rendered by `scripts/evidence/link_evidence.py` from `data/evidence/coronary_artery_disease/links/marks.tsv`. Do not edit by hand.
Only quotes the checker marked sound are used; each note is the quote, found word for word in
the cited paper. No person has checked these marks. -/

namespace BioLean.Diseases.CoronaryArteryDisease

def st_endothelialDysfunction_coronaryEndothelialInjuryAndSubendothelialLDLRetention : Statement where
  id := "st_endothelialDysfunction_coronaryEndothelialInjuryAndSubendothelialLDLRetention"
  text := "nitric oxide biosynthetic process lowers coronary endothelial injury and subendothelial ldl retention"
  claim := .effect s_endothelialDysfunction .neg (.phenotype s_coronaryEndothelialInjuryAndSubendothelialLDLRetention)
  evidence := [
    { pmid := 29731617, year := 2018, kind := .review, polarity := .supports, note := "This unstable NOS will further augment superoxide production.46 NOS activity is also inhibited by NOS inhibitors, such as the asymmetric dimethyl-arginine (ADMA), which accumulates in CKD and contributes to hypertension through vasoconstriction.47 CKD patients also have high levels of homocysteine, which raises ROS production, and ADMA, reduces NO synthesis, and increases the risk of CV events.45 Endothelial dysfunction, induced by oxidative stress, changes vascular permeability and leads to the entry of LDL cholesterol into intimal layer and increased oxLDL levels, which are involved in the atherosclerosis process, as mentioned earlier.48 ADMA-induced endothelial dysfunction leads to proteinuria, a sign of glomerular damage associated, in turn, with proinflammatory cytokines secretion, which increases the production of ROS, worsening renal damage.45 Finally, in a state of oxidative stress, the oxidation of red blood cells lipid membranes decreases their elasticity shortening their lifespan and increasing the hemolysis probability." },
    { pmid := 30065258, year := 2018, kind := .review, polarity := .supports, note := "Excessive oxidative stress causes endothelial dysfunction that enables permeation, trapping, and physicochemical modification of circulating lipoprotein particles in the subendothelial space178." },
    { pmid := 31354915, year := 2019, kind := .review, polarity := .supports, note := "We can assume that the starting point of atherosclerosis is a change from the EC phenotype toward the atherogenic phenotype, which leads to EC activation, increasing the permeability to LDL and its later oxidation, attracting circulating monocytes, primarily the Ly6Chi subtype, that turn into proinflammatory macrophages, which produce ROS mainly via Nox." },
    { pmid := 36361701, year := 2022, kind := .review, polarity := .supports, note := "Inflammation-induced endothelial dysfunction results in an increased permeability to lipoproteins and their subendothelial accumulation, leukocyte recruitment, and platelets activation." },
    { pmid := 40552286, year := 2025, kind := .review, polarity := .supports, note := "Although these mechanisms occur without prior endothelial damage, permissive conditions like endothelial dysfunction, inflammation, and structural alterations, such as the absence of a confluent luminal elastin sheet, and exposure of arterial proteoglycans, not only increase ApoB-containing lipoproteins delivery in the intima but also accelerate the subendothelial deposition of lipids and contribute to the onset and progression of atherosclerosis (40, 45, 47, 48)." },
    { pmid := 42430855, year := 2026, kind := .review, polarity := .supports, note := "In atherosclerosis, vascular endothelial dysfunction facilitates lipoprotein retention, leukocyte recruitment, and plaque formation." }
  ]

def st_coronaryEndothelialInjuryAndSubendothelialLDLRetention_monocyteRecruitmentAndMacrophageFoamCellFormation : Statement where
  id := "st_coronaryEndothelialInjuryAndSubendothelialLDLRetention_monocyteRecruitmentAndMacrophageFoamCellFormation"
  text := "coronary endothelial injury and subendothelial ldl retention raises monocyte recruitment and macrophage foam cell formation"
  claim := .effect s_coronaryEndothelialInjuryAndSubendothelialLDLRetention .pos (.phenotype s_monocyteRecruitmentAndMacrophageFoamCellFormation)
  evidence := [
    { pmid := 26844337, year := 2000, kind := .review, polarity := .supports, note := "Arterial injury causes endothelial dysfunction promoting modification of apoB containing lipoproteins and infiltration of monocytes into the subendothelial space. Internalization of the apoB containing lipoproteins by macrophages promotes foam cell formation, which is the hallmark of the fatty streak phase of atherosclerosis." },
    { pmid := 32872570, year := 2020, kind := .review, polarity := .supports, note := "At early stages of atherosclerosis, circulating LDL binds to matrix proteoglycans where their oxidation is favored, giving rise to highly pro-inflammatory particles that stimulate the expression of several adhesion molecules by endothelial cells [242,248]. This promotes selective binding of leukocytes and their transmigration into the vascular wall along with recruitment and activation of circulating monocytes that differentiate into macrophages." },
    { pmid := 42801207, year := 2026, kind := .review, polarity := .supports, note := "Atheroprone hemodynamics promote endothelial activation and a permissive adhesion landscape, while retained lipoproteins and inflammatory mediators establish chemokine gradients that recruit circulating monocytes and other leukocytes." },
    { pmid := 42989985, year := 2026, kind := .review, polarity := .supports, note := "Lp(a) penetrates the endothelial barrier and undergoes oxidative modification, triggering endothelial dysfunction, which is characterized by inflammation, oxidative stress and impaired nitric oxide bioavailability. These disruptions promote monocyte recruitment, foam cell formation and atherosclerosis development." }
  ]

def st_monocyteRecruitmentAndMacrophageFoamCellFormation_atheroscleroticPlaqueFormation : Statement where
  id := "st_monocyteRecruitmentAndMacrophageFoamCellFormation_atheroscleroticPlaqueFormation"
  text := "monocyte recruitment and macrophage foam cell formation raises atherosclerotic plaque formation"
  claim := .effect s_monocyteRecruitmentAndMacrophageFoamCellFormation .pos (.phenotype s_atheroscleroticPlaqueFormation)
  evidence := [
    { pmid := 29158945, year := 2017, kind := .review, polarity := .supports, note := "It is generally thought that the disease initiation involves activation of endothelial cells to express chemotactic factors and cell adhesion molecules that mediate recruitment of blood monocytes into the arterial intima, where they differentiate into macrophages and, following uptake of LDL particles, eventually become lipid-laden foam cells involved in atherosclerotic plaque formation." },
    { pmid := 42835684, year := 2026, kind := .review, polarity := .supports, note := "Once infiltrated, these immune cells propagate local inflammation, release cytokines, and contribute to the formation of foam cells, thereby accelerating plaque development (55)." }
  ]

def st_atheroscleroticPlaqueFormation_advancedAtheromaWithNecroticCoreAndFibrousCap : Statement where
  id := "st_atheroscleroticPlaqueFormation_advancedAtheromaWithNecroticCoreAndFibrousCap"
  text := "atherosclerotic plaque formation raises advanced atheroma with necrotic core and fibrous cap"
  claim := .effect s_atheroscleroticPlaqueFormation .pos (.process s_advancedAtheromaWithNecroticCoreAndFibrousCap)
  evidence := [
    { pmid := 22423040, year := 2012, kind := .review, polarity := .supports, note := "The fatty streak progressively evolves to an advanced plaque with characteristic architecture and complex cellular composition. The plaque consists generally of a lipid-rich necrotic core bordered by a rim of lipid-laden macrophages, and covered by a fibrous cap composed of smooth muscle cells and collagen." },
    { pmid := 27500096, year := 2016, kind := .review, polarity := .supports, note := "The process of early atherosclerotic plaque progression is characterized by the development of pathologic intimal thickening (PIT) with lipid pool that may transform into the necrotic core to form fibroatheroma, where infiltration of foamy macrophages plays a crucial role." },
    { pmid := 29301844, year := 2018, kind := .review, polarity := .supports, note := "Those “fatty streak” lesions subsequently progress to larger plaques containing a necrotic core and a fibrous cap of varying stability." },
    { pmid := 32883417, year := 2020, kind := .review, polarity := .supports, note := "Atherosclerotic lesions can be divided into early non-atherosclerotic intimal lesions including intimal thickening and xanthoma, which further progress into increasingly vulnerable and rupture-prone lesions beginning with pathological intimal thickening and leading to fibroatheroma and thin-cap fibroatheroma (Figure 1) (4)." },
    { pmid := 32977446, year := 2020, kind := .review, polarity := .supports, note := "Notably, the structure of the atherosclerotic plaques is defective in the long term and continue to progress to mature atheromatous plaques containing a large necrotic core and a thin fibrous cap that over time becomes increasingly susceptible to rupture [10]." },
    { pmid := 35853997, year := 2023, kind := .review, polarity := .supports, note := "Atherosclerosis is an inflammatory disease initially characterized by development of a fatty streak in the lumen of arteries that progresses to the development of advanced plaques containing oxidized lipids, a necrotic core and neovessels.85,166 The severity of disease is determined by the size of the plaque and its composition, which determines stability.167 Unstable plaques with thin fibrous caps are prone to rupture and, in the face of altered haemodynamic forces, become dislodged and occlude capillaries resulting in clinical cardiovascular events, such as myocardial ischaemia and infarction, stroke and peripheral artery diseases.85,167 Endothelial cells have a critical role in the formation and progression of atherosclerotic plaque, and in plaque stability and rupture.85 A healthy endothelial monolayer forms tight junctions preventing blood-borne factors, such as LDL-cholesterol (LDL-C) and immune cells, from entering the subintimal space.166,167 Likewise, endothelial cells prevent immune cell adhesion and rolling as well as platelet aggregation via secretion of NO.167 However, in atheroprone areas of the arterial tree, endothelial dysfunction is the first detectable change that occurs in response to damaging stimuli.85 Endothelial dysfunction attenuates NO production and impairs barrier function, fostering LDL-C and immune cell infiltration.167 Moreover, activation of endothelial inflammatory signals and ROS promotes disease progression and contributes to plaque instability.167 Endothelial cells within atherosclerotic plaques form leaky blood vessels, known as vasa vasorum, facilitating nutrient delivery, immune cell infiltration and haemorrhage, which accentuate plaque growth and instability.167" },
    { pmid := 41553378, year := 2026, kind := .observational, polarity := .supports, note := "Notably, the spatial association of LUM+ cells with the necrotic core is consistent with our observation that the accumulation of these cells coincides with necrotic core formation, when PIT lesions, lacking a necrotic core, transform into fibroatheromas." }
  ]

def st_advancedAtheromaWithNecroticCoreAndFibrousCap_plaqueRuptureAndThrombosis : Statement where
  id := "st_advancedAtheromaWithNecroticCoreAndFibrousCap_plaqueRuptureAndThrombosis"
  text := "advanced atheroma with necrotic core and fibrous cap raises plaque rupture and thrombosis"
  claim := .effect s_advancedAtheromaWithNecroticCoreAndFibrousCap .pos (.process s_plaqueRuptureAndThrombosis)
  evidence := [
    { pmid := 24902970, year := 2014, kind := .review, polarity := .supports, note := "Most often, the culprit morphology is plaque rupture with exposure of highly thrombogenic, red cell-rich necrotic core material. The permissive structural requirement for this to occur is an extremely thin fibrous cap, and thus, ruptures occur mainly among lesions defined as thin-cap fibroatheromas." },
    { pmid := 24902971, year := 2014, kind := .review, polarity := .supports, note := "Necrotic cores likely contribute to plaque rupture and ACS as they possess inflammatory, proteolytic, and thrombogenic properties.27-29 Moreover, the material properties of the lipid-rich necrotic core places biomechanical stress on the overlying fibrous cap and thereby contributes to cap rupture.30" },
    { pmid := 26139463, year := 2015, kind := .inVitro, polarity := .supports, note := "Plaque stability is determined in part by the number of VSMCs and the structural matrix they synthesize.5 Myocardial infarction occurs when fibrous cap rupture exposes the underlying necrotic core and matrix, causing thrombosis and vessel occlusion." },
    { pmid := 27100066, year := 2016, kind := .mechanistic, polarity := .supports, note := "In advanced atherosclerosis, macrophage apoptosis coupled with defective efferocytosis leads to post-apoptotic macrophage necrosis, which contributes to plaque necrosis.4 Plaque necrosis destabilizes the plaque by amplifying lesional inflammation and by promoting fibrous cap thinning and rupture or erosion of the plaque, which then can trigger acute, occlusive lumenal thrombosis and tissue infarction.58 Therefore, therapeutic interventions that stabilize the plaque, thicken the cap, and reduce necrotic core size can be effective in the treatment of advanced atherosclerotic plaques.2 To test whether Col-IV IL-10 NPs (NP22) were protective against advanced atherosclerosis and could reduce plaque cap thinning, Ldlr−/− mice were fed a Western-type high-fat/high-cholesterol diet for 12 weeks, after which Col-IV IL-10 NP22, free IL-10, control empty Col-IV NPs, or vehicle (Veh) control (normal saline) were injected i.v. once per week over a 4-week period." },
    { pmid := 30846875, year := 2019, kind := .review, polarity := .supports, note := "The necrotic core is the primary feature of atherosclerotic plaque vulnerability, which renders lesions susceptible to rupture and lumenal thrombosis, the primary causes of clinical complications of atherosclerotic cardiovascular diseases." },
    { pmid := 33521070, year := 2020, kind := .review, polarity := .supports, note := "Macrophages loaded with lipids undergo apoptosis leading to formation of a necrotic core underneath the fibrous capsule, which renders it susceptible to rupture, thus leading to formation of fatal thrombosis (14)." },
    { pmid := 36361701, year := 2022, kind := .review, polarity := .supports, note := "These pathological changes, characterized by large lipid-rich necrotic core separated from the arterial lumen by a thin fibrous cap, make the plaque unstable and prone to rupture, leading to thrombosis [97,98]." },
    { pmid := 42396219, year := 2026, kind := .review, polarity := .supports, note := "Overlying the necrotic core, the fibrous cap acts as the primary mechanical barrier between thrombogenic plaque components and the circulating blood; when this cap becomes critically thin, typically <65 μm, it defines the thin-cap fibroatheroma, the archetypal rupture-prone lesion." },
    { pmid := 42694856, year := 2026, kind := .review, polarity := .supports, note := "The key imaging characteristics of TCFA include a fibrous cap thickness <65 μm, and a large lipid core relative to the total plaque volume [29]. Such plaques possess a fragile fibrous cap that is highly susceptible to rupture under hemodynamic stress or inflammatory stimulation, and their lipid-rich cores provide sufficient material for debris embolization." }
  ]

-- st_advancedAtheromaWithNecroticCoreAndFibrousCap_anginaPectoris: no sound quote, no statement.

-- st_advancedAtheromaWithNecroticCoreAndFibrousCap_dyspneaOnExertion: no sound quote, no statement.

def st_plaqueRuptureAndThrombosis_myocardialInfarction : Statement where
  id := "st_plaqueRuptureAndThrombosis_myocardialInfarction"
  text := "plaque rupture and thrombosis raises myocardial infarction"
  claim := .effect s_plaqueRuptureAndThrombosis .pos (.phenotype p_myocardialInfarction)
  evidence := [
    { pmid := 42934820, year := 2026, kind := .observational, polarity := .supports, note := "The underlying pathophysiology of STEMI involves the rupture of a vulnerable atherosclerotic plaque, typically resulting in thrombus formation and acute occlusion of a coronary artery, leading to myocardial ischemia and infarction." },
    { pmid := 43163701, year := 2026, kind := .observational, polarity := .supports, note := "Intracoronary thrombus forms within the coronary lumen, typically on a substrate of plaque erosion or rupture, and produces myocardial infarction." }
  ]

def st_hypercholesterolemia_coronaryEndothelialInjuryAndSubendothelialLDLRetention : Statement where
  id := "st_hypercholesterolemia_coronaryEndothelialInjuryAndSubendothelialLDLRetention"
  text := "hypercholesterolemia raises coronary endothelial injury and subendothelial ldl retention"
  claim := .effect p_hypercholesterolemia .pos (.phenotype s_coronaryEndothelialInjuryAndSubendothelialLDLRetention)
  evidence := [
    { pmid := 28345315, year := 2017, kind := .review, polarity := .supports, note := "Hypercholesterolemia induces the accumulation of apolipoprotein B (apoB)-rich lipoprotein, the main protein in atherogenic lipoprotein particles such as low density lipoprotein (LDL), very low density lipoprotein (VLDL), and lipoprotein(a), in the intima under the endothelial cell layer, leading to the recruitment of monocytes and initiation of the immune response." },
    { pmid := 29615924, year := 2018, kind := .mechanistic, polarity := .supports, note := "Hypercholesterolemia is the main risk factor for the development of atherosclerosis by enhancing low-density lipoprotein (LDL) retention within the vessel wall (Stapleton et al., 2010)." },
    { pmid := 35237673, year := 2022, kind := .review, polarity := .supports, note := "Accordingly, in hypercholesterolemia, the transendothelial entry of high levels of circulating proatherogenic cholesterol-laden LDL particles into the arterial wall will increase." },
    { pmid := 35795646, year := 2022, kind := .review, polarity := .supports, note := "According to the response-to- retention hypothesis of atherosclerosis proposed by Williams and Tabas, diffusion of circulating positively-charged apoB-containing lipoproteins into the intima, which is based on non LDL-receptor (LDLR)-dependent mechanisms (Jang et al., 2020), and occurs particularly in the presence of elevated circulating LDL cholesterol (LDL-C) such as in familial hypercholesterolemia, over a lifetime results in their infiltration into and retention in the subendothelial space (Williams and Tabas, 1995)." }
  ]

def st_hypertriglyceridemia_coronaryEndothelialInjuryAndSubendothelialLDLRetention : Statement where
  id := "st_hypertriglyceridemia_coronaryEndothelialInjuryAndSubendothelialLDLRetention"
  text := "hypertriglyceridemia raises coronary endothelial injury and subendothelial ldl retention"
  claim := .effect p_hypertriglyceridemia .pos (.phenotype s_coronaryEndothelialInjuryAndSubendothelialLDLRetention)
  evidence := [
    { pmid := 23881582, year := 2013, kind := .review, polarity := .supports, note := "When TG levels are high, the apoB particles are TG-enriched and hepatic lipase then hydrolyzes the TGs within the TG-rich LDL to release FFAs, a process which remodels the LDL particles into smaller and denser LDL particles which can enter the arterial intima more easily than larger LDL particles, thus making them more atherogenic (Fig. 1)." },
    { pmid := 29212549, year := 2017, kind := .review, polarity := .supports, note := "The accumulation of postprandial TRLs led to the retention of remnants particles in the arterial wall [17] and stimulated an inflammatory response and oxidative stress [17, 69]." }
  ]

def st_hypertension_endothelialDysfunction : Statement where
  id := "st_hypertension_endothelialDysfunction"
  text := "hypertension lowers nitric oxide biosynthetic process"
  claim := .effect p_hypertension .neg (.process s_endothelialDysfunction)
  evidence := [
    { pmid := 3087875, year := 1986, kind := .mechanistic, polarity := .supports, note := "Subsequent reversal of hypertension caused a return of endothelium-dependent relaxation." },
    { pmid := 11230330, year := 2001, kind := .mechanistic, polarity := .supports, note := "There is evidence in humans that hypertension and aging similarly impair endothelial function, although the mechanism remains unclear." },
    { pmid := 12697739, year := 2003, kind := .mechanistic, polarity := .supports, note := "Using mice deficient in the NADPH oxidase subunit p47(phox) and mice lacking either the endothelial or neuronal NO synthase, we obtained evidence that hypertension produces a cascade involving production of ROSs from the NADPH oxidase leading to oxidation of tetrahydrobiopterin and uncoupling of endothelial NO synthase (eNOS)." },
    { pmid := 21778438, year := 2011, kind := .review, polarity := .supports, note := "As examined in the next section, in Alzheimer disease and CAA, accumulation of Aβ in the media of cortical arterioles weakens the vessel wall and increases the chance of lobar hemorrhages.109 In animal models, the major risk factors for VCI and Alzheimer disease —hypertension, aging, and diabetes110—impair endothelium-dependent responses in the cerebral microcirculation and blunt functional hyper-emia.101,111,112 Aβ is a potent vasoconstrictor113,114 and suppresses endothelium-dependent responses, functional hyperemia, and cerebrovascular autoregulation.115–117 Cerebral smooth muscle cells of patients with Alzheimer disease have increased constrictor tone,118 which may contribute to the CBF reduction observed in this condition.100" },
    { pmid := 22539597, year := 2012, kind := .mechanistic, polarity := .supports, note := "Ang II–induced hypertension reduced EDR and eNOS phosphorylation and enhanced ER stress in aorta and MRA." },
    { pmid := 27977393, year := 2016, kind := .review, polarity := .supports, note := "Hypertension disrupts endothelial cell function, leading to a reduction of the ability of endothelial cells to regulate microvascular flow and to exert their antithrombotic and antiatherogenic effects." }
  ]

def st_glucoseIntolerance_endothelialDysfunction : Statement where
  id := "st_glucoseIntolerance_endothelialDysfunction"
  text := "glucose intolerance lowers nitric oxide biosynthetic process"
  claim := .effect p_glucoseIntolerance .neg (.process s_endothelialDysfunction)
  evidence := [
    { pmid := 10400004, year := 1999, kind := .observational, polarity := .supports, note := "Results Flow-mediated vasodilation decreased after glucose loading (NGT: 7.53+/-0.40, 4.24+/-0.28 and 6.35+/-0.40, in fasting, at 1- and 2-h, respectively, IGT: 6.50+/-0.48, 1.40+/-0.41** and 4.00+/-0.47*, respectively; DM: 4.77+/-0.37, 1.35+/-0.38** and 1.29+/-0.29%**, respectively; *p < 0.01 vs. fasting, **p < 0.005 vs. fasting)." },
    { pmid := 16606452, year := 2006, kind := .observational, polarity := .supports, note := "Our study provides evidence that this ED in subjects with IGT is caused by acute postchallenge hyperglycemia and can be prevented by reduction of hyperglycemia." },
    { pmid := 20200309, year := 2010, kind := .observational, polarity := .refutes, note := "The present data confirmed marked postprandial impairment of endothelial function in individuals with type 2 diabetes (2) and suggest that this susceptibility may develop early in the evolution of diabetes, since a postprandial decline in endothelial function was seen in patients with newly diagnosed diabetes and was absent in patients with IGT." },
    { pmid := 23819127, year := 2013, kind := .observational, polarity := .refutes, note := "In summary, at 6 years postpartum, women with previous glucose intolerance in pregnancy do not exhibit impairment of FMD as compared to their peers." },
    { pmid := 33143256, year := 2020, kind := .review, polarity := .supports, note := "Microvascular dysfunction worsens in hyperglycemic and glucose intolerance conditions because they predispose to microvascular inflammation and endothelial dysfunction [158]." }
  ]

def st_impairedGlucoseTolerance_endothelialDysfunction : Statement where
  id := "st_impairedGlucoseTolerance_endothelialDysfunction"
  text := "impaired glucose tolerance lowers nitric oxide biosynthetic process"
  claim := .effect p_impairedGlucoseTolerance .neg (.process s_endothelialDysfunction)
  evidence := [
    { pmid := 10400004, year := 1999, kind := .observational, polarity := .supports, note := "Flow-mediated vasodilation decreased after glucose loading (NGT: 7.53+/-0.40, 4.24+/-0.28 and 6.35+/-0.40, in fasting, at 1- and 2-h, respectively, IGT: 6.50+/-0.48, 1.40+/-0.41** and 4.00+/-0.47*, respectively; DM: 4.77+/-0.37, 1.35+/-0.38** and 1.29+/-0.29%**, respectively; *p < 0.01 vs. fasting, **p < 0.005 vs. fasting)." },
    { pmid := 16606452, year := 2006, kind := .observational, polarity := .supports, note := "Our study provides evidence that this ED in subjects with IGT is caused by acute postchallenge hyperglycemia and can be prevented by reduction of hyperglycemia." }
  ]

end BioLean.Diseases.CoronaryArteryDisease
