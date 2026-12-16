import BioLean
import BioLean.Lib.Diseases.HemophiliaA.JoinEntities

/-! Rendered by `scripts/evidence/link_evidence.py` from `data/evidence/hemophilia_a/joins/marks.tsv`. Do not edit by hand.
Only quotes the checker marked sound are used; each note is the quote, found word for word in
the cited paper. No person has checked these marks. -/

namespace BioLean.Diseases.HemophiliaA

def gene_F8 : Statement where
  id := "gene_F8"
  text := "F8 lowers factor viii deficiency"
  claim := .effect g_f8 .neg (.phenotype s_factorVIIIDeficiency)
  evidence := [
    { pmid := 42932266, year := 2026, kind := .mechanistic, polarity := .supports, note := "The inversion disrupts the F8 gene. Although the inverted 5’ part (exons 1–22) of F8 can still be expressed, the inversion results in a shortening of the FVIII C1 and A2 domains due to the absence of the coding regions of exons 23–26, leading to loss of function of the blood coagulation factor." },
    { pmid := 43028173, year := 2026, kind := .review, polarity := .supports, note := "Up to half of severe HA cases are attributed to inversions of introns 1 and 22 of the F8 gene, which prevent the expression of the protein even in a dysfunctional form; therefore, HA treatment requires medications that restore FVIII function [1]." }
  ]

def drug_antihemophilicFactorPegylated : Statement where
  id := "drug_antihemophilicFactorPegylated"
  text := "antihemophilic factor, pegylated lowers factor viii deficiency"
  claim := .effect antihemophilicFactorPegylated .neg (.phenotype s_factorVIIIDeficiency)
  evidence := [
    { pmid := 26157075, year := 2015, kind := .observational, polarity := .supports, note := "BAX 855, Baxalta's pegylated full-length recombinant FVIII (rFVIII), was designed to increase half-life and, thus, reduce the frequency of prophylactic infusions while maintaining hemostatic efficacy." }
  ]

def drug_damoctocogAlfaPegol : Statement where
  id := "drug_damoctocogAlfaPegol"
  text := "damoctocog alfa pegol lowers factor viii deficiency"
  claim := .effect damoctocogAlfaPegol .neg (.phenotype s_factorVIIIDeficiency)
  evidence := [
    { pmid := 24843882, year := 2014, kind := .observational, polarity := .supports, note := "Background BAY 94-9027 is a B-domain-deleted recombinant factor VIII (rFVIII) with site-specific attachment of poly(ethylene glycol) that has shown an extended half-life in animal models of hemophilia." },
    { pmid := 38229269, year := 2024, kind := .observational, polarity := .supports, note := "Introduction Damoctocog alfa pegol (BAY 94-9027, Jivi ® ) is an approved extended half-life factor VIII (FVIII) for treatment of previously treated patients with haemophilia A aged ≥12 years." },
    { pmid := 38379181, year := 2024, kind := .observational, polarity := .supports, note := "Introduction Damoctocog alfa pegol (BAY 94-9027, Jivi®) is an extended half-life recombinant factor (F)VIII replacement, indicated for the treatment of haemophilia A in patients aged ≥12 years." },
    { pmid := 39162954, year := 2024, kind := .review, polarity := .supports, note := "Damoctocog alfa pegol (BAY 94-9027, Jivi ® ), is a site-specifically PEGylated, extended half-life recombinant factor VIII (FVIII) that is approved in several European and non-European countries for on-demand treatment and prophylaxis of bleeding in previously treated patients aged ≥﻿ 12 years with hemophilia A." },
    { pmid := 38599195, year := 2025, kind := .observational, polarity := .supports, note := "Introduction The phase 2/3 PROTECT VIII study demonstrated long-term efficacy and safety of damoctocog alfa pegol (BAY 94-9027; Jivi®), a B-domain-deleted recombinant factor VIII (FVIII), site-specifically PEGylated to improve its pharmacokinetic profile." },
    { pmid := 42496038, year := 2026, kind := .observational, polarity := .supports, note := "Three EHL-FVIII products with direct attachment modifications (damoctocog alfa pegol, efraloctocog alfa, and rurioctocog alfa pegol) and two standard FVIII (turoctocog alfa and rurioctocog alfa) were added to FVIII-deficient whole blood and plasma at various concentrations for functional comparison." }
  ]

def drug_efanesoctocogAlfa : Statement where
  id := "drug_efanesoctocogAlfa"
  text := "efanesoctocog alfa lowers factor viii deficiency"
  claim := .effect efanesoctocogAlfa .neg (.phenotype s_factorVIIIDeficiency)
  evidence := [
    { pmid := 32078672, year := 2020, kind := .mechanistic, polarity := .supports, note := "We have developed a new class of FVIII replacement, rFVIIIFc-VWF-XTEN (BIVV001), that is physically decoupled from endogenous VWF and has enhanced pharmacokinetic properties compared with all previous FVIII products." },
    { pmid := 32905674, year := 2020, kind := .observational, polarity := .supports, note := "In a small, early-phase study involving men with severe hemophilia A, a single intravenous injection of BIVV001 resulted in high sustained factor VIII activity levels, with a half-life that was up to four times the half-life associated with recombinant factor VIII, an increase that could signal a new class of factor VIII replacement therapy with a weekly treatment interval." },
    { pmid := 34794179, year := 2022, kind := .observational, polarity := .supports, note := "Efanesoctocog alfa (rFVIIIFc-VWF-XTEN; BIVV001) is a new class of factor VIII (FVIII) replacement that breaks the von Willebrand factor-imposed FVIII half-life ceiling." },
    { pmid := 36720133, year := 2023, kind := .observational, polarity := .supports, note := "Efanesoctocog alfa provides high sustained factor VIII activity by overcoming the von Willebrand factor-imposed half-life ceiling." },
    { pmid := 40685140, year := 2026, kind := .observational, polarity := .supports, note := "Efanesoctocog alfa is a high-sustained factor (F)VIII replacement therapy for hemophilia A." },
    { pmid := 42315164, year := 2026, kind := .observational, polarity := .supports, note := "Extended half-life recombinant factor VIII products (EHL), such as efanesoctocog alfa, provide sustained FVIII activity." },
    { pmid := 42786406, year := 2026, kind := .observational, polarity := .supports, note := "Efanesoctocog alfa is a once-weekly FVIII replacement therapy that has demonstrated highly effective bleed prevention in patients aged < 12 years with haemophilia A during the 52-week phase III XTEND-Kids trial (ClinicalTrials.gov identifier: NCT04759131)." },
    { pmid := 42953672, year := 2026, kind := .observational, polarity := .supports, note := "Efanesoctocog alfa, a first-in-class FVIII replacement therapy with a high sustained activity (HSA), has been studied almost exclusively in severe HA." },
    { pmid := 43088925, year := 2026, kind := .observational, polarity := .supports, note := "Efanesoctocog alfa (EFA) is an extended half-life factor VIII (FVIII) concentrate." },
    { pmid := 43158803, year := 2026, kind := .observational, polarity := .supports, note := "Introduction Efanesoctocog alfa is a first-in-class high-sustained factor VIII (FVIII) replacement therapy, also known as ultra-long half-life FVIII, designed to overcome the half-life limitations caused by FVIII binding to endogenous von Willebrand factor." },
    { pmid := 43169486, year := 2026, kind := .observational, polarity := .supports, note := "Efanesoctocog alfa (efa) is a first-in-class, highly sustained factor VIII (FVIII) replacement therapy that demonstrated efficacy and safety in participants with severe hemophilia A in the XTEND-1 study (NCT04161495)." }
  ]

def drug_efmoroctocogAlfa : Statement where
  id := "drug_efmoroctocogAlfa"
  text := "efmoroctocog alfa lowers factor viii deficiency"
  claim := .effect efmoroctocogAlfa .neg (.phenotype s_factorVIIIDeficiency)
  evidence := [
    { pmid := 40616274, year := 2025, kind := .observational, polarity := .supports, note := "Despite recent advances, factor replacement therapy remains a cornerstone in hemophilia A treatment. Efmoroctocog alfa, a recombinant FVIII Fc fusion protein (rFVIIIFc), has an extended half-life allowing higher FVIII levels and less frequent dosing than standard half-life (SHL) products, without increasing factor consumption." },
    { pmid := 40982238, year := 2025, kind := .observational, polarity := .supports, note := "Efmoroctocog alfa seems to be effective in EHL FVIII replacement therapy and surgical management of hemophilia A." },
    { pmid := 41850309, year := 2026, kind := .review, polarity := .supports, note := "Efmoroctocog alfa (ELOCTATE) and rurioctocog alfa pegol (ADYNOVATE) are extended half-life (EHL) recombinant human coagulation factor VIII (rFVIII) products indicated for the prophylaxis of bleeding and in the perioperative setting in patients with hemophilia A." },
    { pmid := 42924794, year := 2026, kind := .observational, polarity := .supports, note := "Both received an extended-half-life recombinant factor VIII (efmoroctocog alfa; 33,000 and 35,000 IU in total) tapered until postoperative days 13-14, and intraoperative hemostasis was guided by conventional coagulation tests and thromboelastography." }
  ]

def drug_humanCoagulationFactorVIII : Statement where
  id := "drug_humanCoagulationFactorVIII"
  text := "human coagulation factor VIII lowers factor viii deficiency"
  claim := .effect humanCoagulationFactorVIII .neg (.phenotype s_factorVIIIDeficiency)
  evidence := [
    { pmid := 42924794, year := 2026, kind := .observational, polarity := .supports, note := "Two men with severe hemophilia A (baseline factor VIII activity < 1%) and hepatitis C-related cirrhosis underwent deceased-donor orthotopic liver transplantation. Both received an extended-half-life recombinant factor VIII (efmoroctocog alfa; 33,000 and 35,000 IU in total) tapered until postoperative days 13-14, and intraoperative hemostasis was guided by conventional coagulation tests and thromboelastography." },
    { pmid := 43158803, year := 2026, kind := .observational, polarity := .supports, note := "Efanesoctocog alfa is a first-in-class high-sustained factor VIII (FVIII) replacement therapy, also known as ultra-long half-life FVIII, designed to overcome the half-life limitations caused by FVIII binding to endogenous von Willebrand factor." }
  ]

def drug_lonoctocogAlfa : Statement where
  id := "drug_lonoctocogAlfa"
  text := "lonoctocog alfa lowers factor viii deficiency"
  claim := .effect lonoctocogAlfa .neg (.phenotype s_factorVIIIDeficiency)
  evidence := [
    { pmid := 27330001, year := 2016, kind := .observational, polarity := .supports, note := "Recombinant VIII (rVIII)-SingleChain is a novel B-domain-truncated recombinant factor VIII (rFVIII), comprised of covalently bonded factor VIII (FVIII) heavy and light chains." },
    { pmid := 36758611, year := 2023, kind := .observational, polarity := .supports, note := "rVIII-SingleChain is a recombinant factor VIII (FVIII) with increased binding affinity to von Willebrand factor compared with other FVIII products. rVIII-SingleChain is indicated for the treatment and prevention of bleeding episodes in patients with hemophilia A." }
  ]

def drug_moroctocogAlfa : Statement where
  id := "drug_moroctocogAlfa"
  text := "moroctocog alfa lowers factor viii deficiency"
  claim := .effect moroctocogAlfa .neg (.phenotype s_factorVIIIDeficiency)
  evidence := [
    { pmid := 15357770, year := 2004, kind := .observational, polarity := .supports, note := "This retrospective, open-label, non-comparative study evaluated continuous infusion of recombinant factor VIII (ReFacto), B-domain deleted recombinant FVIII (BDDrFVIII), in patients with haemophilia A undergoing surgery and requiring >5 consecutive days of treatment." }
  ]

-- drug_octocogAlfa: no sound quote, no statement.

def drug_simoctocogAlfa : Statement where
  id := "drug_simoctocogAlfa"
  text := "simoctocog alfa lowers factor viii deficiency"
  claim := .effect simoctocogAlfa .neg (.phenotype s_factorVIIIDeficiency)
  evidence := [
    { pmid := 38737006, year := 2024, kind := .review, polarity := .supports, note := "Simoctocog alfa (Nuwiq ® ) is a human cell line-derived recombinant FVIII (rFVIII) whose immunogenicity, efficacy, and safety have been studied in 167 children with severe hemophilia A across two prospective clinical trials and their long-term extensions." },
    { pmid := 39624518, year := 2024, kind := .review, polarity := .supports, note := "The NuDIMENSION study is a phase IV, prospective, open-label, single-arm study that will evaluate the perioperative efficacy and safety of simoctocog alfa (Nuwiq ® ), a recombinant factor VIII (FVIII), in women/girls with hemophilia A undergoing major surgery." },
    { pmid := 41151952, year := 2025, kind := .review, polarity := .supports, note := "Simoctocog alfa (Nuwiq) is a B-domain deleted recombinant FVIII produced in a human cell line without chemical modification or protein fusion with proven efficacy as surgical prophylaxis in adult and paediatric patients." }
  ]

def drug_susoctocogAlfa : Statement where
  id := "drug_susoctocogAlfa"
  text := "susoctocog alfa lowers factor viii deficiency"
  claim := .effect susoctocogAlfa .neg (.phenotype s_factorVIIIDeficiency)
  evidence := [
    { pmid := 27511890, year := 2017, kind := .observational, polarity := .supports, note := "rpFVIII loading doses of 100 (n = 6) or 200 U kg -1 (n = 1) increased FVIII activity from <1 to 9% at baseline to 109-650% within 0.25-7 h in six of seven cases." },
    { pmid := 36648881, year := 2023, kind := .observational, polarity := .supports, note := "We report a clinical case of acquired hemophilia A successfully treated with recombinant porcine factor VIII (Susoctocog alfa) as the first-line treatment." },
    { pmid := 41148947, year := 2025, kind := .observational, polarity := .supports, note := "The patient was started on immunosuppression with prednisone, cyclophosphamide, and intravenous immunoglobulin, alongside recombinant porcine FVIII replacement, susoctocog alfa." },
    { pmid := 41436689, year := 2025, kind := .observational, polarity := .supports, note := "Recombinant activated factor VII (rFVIIa, eptacog alfa) failed to control the bleeding; however, recombinant porcine sequence factor VIII (rpFVIII, susoctocog alfa) proved effective, enabling the safe placement of a long-term indwelling catheter for hemodialysis." },
    { pmid := 42657325, year := 2026, kind := .review, polarity := .supports, note := "First, hemostatic therapy combines preventive measures with treatment of acute bleeding episodes, using bypassing agents (recombinant activated FVIII or activated prothrombin complex concentrate) or recombinant porcine factor VIII as first-line options." }
  ]

def drug_turoctocogAlfa : Statement where
  id := "drug_turoctocogAlfa"
  text := "turoctocog alfa lowers factor viii deficiency"
  claim := .effect turoctocogAlfa .neg (.phenotype s_factorVIIIDeficiency)
  evidence := [
    { pmid := 42496038, year := 2026, kind := .observational, polarity := .supports, note := "Three EHL-FVIII products with direct attachment modifications (damoctocog alfa pegol, efraloctocog alfa, and rurioctocog alfa pegol) and two standard FVIII (turoctocog alfa and rurioctocog alfa) were added to FVIII-deficient whole blood and plasma at various concentrations for functional comparison." }
  ]

def drug_turoctocogAlfaPegol : Statement where
  id := "drug_turoctocogAlfaPegol"
  text := "turoctocog alfa pegol lowers factor viii deficiency"
  claim := .effect turoctocogAlfaPegol .neg (.phenotype s_factorVIIIDeficiency)
  evidence := [
    { pmid := 23398640, year := 2013, kind := .observational, polarity := .supports, note := "Background N8-GP is a recombinant factor VIII (FVIII) with a site-directed glycoPEGylation for the purpose of half-life prolongation." },
    { pmid := 37597724, year := 2023, kind := .observational, polarity := .supports, note := "The pathfinder6 (NCT02137850) international phase 3 trial examined immunogenicity, safety, and efficacy of the extended half-life factor VIII (FVIII) replacement product N8-GP (turoctocog alfa pegol; Esperoct) in previously untreated patients (PUPs) with hemophilia A." },
    { pmid := 40802289, year := 2025, kind := .observational, polarity := .supports, note := "N8-GP (turoctocog alfa pegol) is a recombinant, glycoPEGylated, extended half-life FVIII replacement product approved for treatment of haemophilia A (HA)." }
  ]

def drug_valoctocogeneRoxaparvovec : Statement where
  id := "drug_valoctocogeneRoxaparvovec"
  text := "valoctocogene roxaparvovec lowers factor viii deficiency"
  claim := .effect valoctocogeneRoxaparvovec .neg (.phenotype s_factorVIIIDeficiency)
  evidence := [
    { pmid := 35294811, year := 2022, kind := .observational, polarity := .supports, note := "In patients with severe hemophilia A, valoctocogene roxaparvovec treatment provided endogenous factor VIII production and significantly reduced bleeding and factor VIII concentrate use relative to factor VIII prophylaxis." },
    { pmid := 36812433, year := 2023, kind := .observational, polarity := .supports, note := "Valoctocogene roxaparvovec delivers a B-domain-deleted factor VIII coding sequence with an adeno-associated virus vector to prevent bleeding in persons with severe hemophilia A." },
    { pmid := 41818413, year := 2026, kind := .observational, polarity := .supports, note := "Valoctocogene roxaparvovec, an adeno-associated virus (AAV)-based gene therapy, enables endogenous factor VIII (FVIII) expression in patients with severe hemophilia A without the need for regular FVIII infusions." }
  ]

def drug_vonWillebrandFactorHuman : Statement where
  id := "drug_vonWillebrandFactorHuman"
  text := "von Willebrand factor (human) lowers factor viii deficiency"
  claim := .effect vonWillebrandFactorHuman .neg (.phenotype s_factorVIIIDeficiency)
  evidence := [
    { pmid := 43061140, year := 2026, kind := .observational, polarity := .supports, note := "VWF binding doubled FVIII half-life (4.6 vs 2 hours)." }
  ]

def drug_emicizumab : Statement where
  id := "drug_emicizumab"
  text := "emicizumab lowers intrinsic tenase dysfunction"
  claim := .effect emicizumab .neg (.phenotype s_intrinsicTenaseDysfunction)
  evidence := [
    { pmid := 26626991, year := 2016, kind := .observational, polarity := .supports, note := "ACE910 is a recombinant humanized bispecific antibody that binds to activated factor IX and factor X and mimics the cofactor function of factor VIII (FVIII)." },
    { pmid := 28691557, year := 2017, kind := .observational, polarity := .supports, note := "Emicizumab (ACE910) bridges activated factor IX and factor X to restore the function of activated factor VIII, which is deficient in persons with hemophilia A." },
    { pmid := 31064025, year := 2019, kind := .review, polarity := .supports, note := "Emicizumab bridges activated factor IX (FIX) and FX to restore the tenase function mediated by activated FVIII (FVIIIa), which is deficient in people with haemophilia A (PwHA)." },
    { pmid := 31816964, year := 2019, kind := .review, polarity := .supports, note := "Thus, emicizumab was made to bind simultaneously the enzyme and substrate to mimic the partial function of factor VIII and restore some anticoagulant activity [472,473]." },
    { pmid := 34077951, year := 2021, kind := .review, polarity := .supports, note := "Emicizumab mimics the effect of FVIIIa by binding to activated factor IX (FIXa) and factor X (FX),4 and it has exhibited good efficacy for prophylactic treatment of HA patients with or without inhibitors.5,6" },
    { pmid := 41269788, year := 2026, kind := .review, polarity := .supports, note := "Emicizumab is a humanized bispecific monoclonal antibody that mimics the cofactor function of activated FVIII (FVIIIa) by bridging FIXa and FX to restore intrinsic tenase activity, thereby boosting downstream thrombin generation (TG) to achieve effective hemostasis.4,5" },
    { pmid := 42568692, year := 2026, kind := .review, polarity := .supports, note := "Although all tested FVIIIa mimetic antibodies increase the FX activation rate of FIXa, data presented here indicate that emicizumab-SIA and zemocimig-SIA may exert their activity primarily through efficient assembly of the FIXa–FVIIIa mimetic–FX complex." },
    { pmid := 42928872, year := 2026, kind := .review, polarity := .supports, note := "By bringing these two coagulation factors into spatial proximity on an activated platelet surface, emicizumab reconstitutes the essential catalytic function that activated factor VIII (FVIIIa) ordinarily provides as a cofactor within the intrinsic tenase complex, thereby restoring thrombin generation sufficient to support hemostasis (Figure 1)." },
    { pmid := 43087690, year := 2026, kind := .review, polarity := .supports, note := "Hemlibra® (Roche Austria GmbH, Vienna, Austria) contains emicizumab, see Table 2, a humanized bispecific monoclonal antibody that functionally replaces the cofactor activity of FVIIIa in the intrinsic pathway. Emicizumab binds FIXa to FX, thereby promoting the formation of FXa, which is necessary for the subsequent generation of thrombin and fibrin formation." },
    { pmid := 43105402, year := 2026, kind := .review, polarity := .supports, note := "The first-generation activated factor VIII (FVIIIa) mimetic emicizumab addressed many of the challenges of HA therapies available at the time. Next-generation FVIIIa mimetics have been developed to build upon emicizumab's attributes, with the aim of targeting some of the remaining limitations associated with HA therapy and further decreasing the disease and treatment burden. All FVIIIa mimetic bispecific antibodies mimic the cofactor function of FVIIIa by bridging activated factor IX (FIXa) and factor X to restore activated factor X generation; however, they diverge from native FVIII in regulatory control, target engagement, and pharmacokinetics." }
  ]

def drug_eptacogAlfaActivated : Statement where
  id := "drug_eptacogAlfaActivated"
  text := "eptacog alfa (activated) raises thrombin generation"
  claim := .effect eptacogAlfaActivated .pos (.process s_impairedThrombinGeneration)
  evidence := [
    { pmid := 42169751, year := 2026, kind := .observational, polarity := .supports, note := "TG capacity improved significantly with increasing concentrations of rFVIIa ( p < 0.0001), aPCC, rFIX, and pdFIX ( p < 0.005)." }
  ]

-- drug_eptacogBetaActivated: no sound quote, no statement.

def drug_marstacimab : Statement where
  id := "drug_marstacimab"
  text := "marstacimab raises thrombin generation"
  claim := .effect marstacimab .pos (.process s_impairedThrombinGeneration)
  evidence := [
    { pmid := 42505587, year := 2026, kind := .review, polarity := .supports, note := "Marstacimab targets TFPI, thereby reducing inhibition of activated FX and the tissue factor–FVII complex, which enhances thrombin generation and clot formation independently of FVIII and IX [16]." },
    { pmid := 42524429, year := 2026, kind := .review, polarity := .supports, note := "Marstacimab, another anti-TFPI monoclonal antibody, has shown potent procoagulant effects in ex vivo and in vivo studies, with improvements in thrombin generation and viscoelastic parameters comparable to moderate levels of factor replacement [115]." },
    { pmid := 42786360, year := 2026, kind := .review, polarity := .supports, note := "Similarly, monoclonal antibodies targeting TFPI, such as concizumab and marstacimab, have both demonstrated efficacy in phase 3 trials, with significant reductions in bleeding frequency in both inhibitor and noninhibitor populations [19, 22]. These agents act by enhancing the early initiation and propagation phases of coagulation, thereby increasing thrombin generation via a physiologically distinct mechanism." },
    { pmid := 43169098, year := 2026, kind := .review, polarity := .supports, note := "Concizumab and marstacimab are anti-TFPI antibodies that neutralize TFPI through distinct molecular designs but share the common therapeutic goal of enhancing thrombin generation by relieving TFPI-mediated inhibition of tissue factor–initiated coagulation [3], [4]." }
  ]

def drug_tranexamicAcid : Statement where
  id := "drug_tranexamicAcid"
  text := "tranexamic acid lowers defective tafi activation and premature fibrinolysis"
  claim := .effect tranexamicAcid .neg (.phenotype s_defectiveTAFIActivationAndPrematureFibrinolysis)
  evidence := [
    { pmid := 10400410, year := 1999, kind := .review, polarity := .supports, note := "Tranexamic acid is a synthetic derivative of the amino acid lysine that exerts its antifibrinolytic effect through the reversible blockade of lysine binding sites on plasminogen molecules." }
  ]

end BioLean.Diseases.HemophiliaA
