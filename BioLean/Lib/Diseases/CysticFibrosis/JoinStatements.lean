import BioLean
import BioLean.Lib.Diseases.CysticFibrosis.JoinEntities

/-! Rendered by `scripts/evidence/link_evidence.py` from `data/evidence/cystic_fibrosis/joins/marks.tsv`. Do not edit by hand.
Only quotes the checker marked sound are used; each note is the quote, found word for word in
the cited paper. No person has checked these marks. -/

namespace BioLean.Diseases.CysticFibrosis

def gene_CFTR_pancreaticDuctObstruction : Statement where
  id := "gene_CFTR_pancreaticDuctObstruction"
  text := "CFTR raises bicarbonate transport"
  claim := .effect g_cftr .pos (.process s_pancreaticDuctObstruction)
  evidence := [
    { pmid := 11875261, year := 2001, kind := .inVitro, polarity := .supports, note := "CFTR is also required for HCO(3)(-) transport in many tissues such as the lungs, gastro-intestinal tract, and pancreas, although the exact role CFTR plays is uncertain." },
    { pmid := 20224218, year := 2009, kind := .mechanistic, polarity := .supports, note := "Pancreatic duct epithelium secretes HCO(3)(-)-rich fluid, which is dependent on cystic fibrosis transmembrane conductance regulator (CFTR)." },
    { pmid := 22515107, year := 2012, kind := .review, polarity := .supports, note := "The CFTR protein functions as a cAMP-regulated anion channel in the apical membrane of epithelial cells,6) and HCO3– secretion by the pancreatic duct is totally dependent on CFTR activity.7)" },
    { pmid := 31715083, year := 2019, kind := .review, polarity := .supports, note := "CF is caused by mutations in the cystic fibrosis transmembrane conductance regulator (CFTR) gene and is characterized by the accumulation of thick, adherent mucus plaques in multiple organs, of which the lungs, gastrointestinal tract and pancreatic ducts are the most commonly affected. A similar pathogenesis cascade is observed in all of these organs: loss of CFTR function leads to altered ion transport, consisting of decreased chloride and bicarbonate secretion via the CFTR channel and increased sodium absorption via epithelial sodium channel upregulation." }
  ]

def drug_ivacaftor_cftrDysfunction : Statement where
  id := "drug_ivacaftor_cftrDysfunction"
  text := "ivacaftor lowers CFTR dysfunction (potentiates the CFTR channel)"
  claim := .effect ivacaftor .neg (.phenotype s_cftrDysfunction)
  evidence := [
    { pmid := 22047557, year := 2011, kind := .observational, polarity := .supports, note := "The change from baseline through week 48 in the concentration of sweat chloride, a measure of CFTR activity, with ivacaftor as compared with placebo was -48.1 mmol per liter (P<0.001)." },
    { pmid := 23891399, year := 2014, kind := .inVitro, polarity := .supports, note := "Ivacaftor (KALYDECO™, VX-770) is a CFTR potentiator that increased CFTR channel activity and improved lung function in patients age 6 years and older with CF who have the G551D-CFTR gating mutation." },
    { pmid := 29148763, year := 2018, kind := .review, polarity := .supports, note := "With the discovery of Ivacaftor and Orkambi, it has been shown that CFTR function can be partially restored by administering one or more small molecules." },
    { pmid := 31679946, year := 2019, kind := .observational, polarity := .supports, note := "IVA successfully potentiates this CFTR protein by increasing open probability, and led to unprecedented improvements in sweat chloride (an in vivo marker of CFTR function), lung function, respiratory-related quality of life, weight, and pulmonary exacerbations, sustained over the 48-week placebo-controlled trial." },
    { pmid := 34437784, year := 2021, kind := .observational, polarity := .supports, note := "Ivacaftor, a CFTR potentiator, augments gating of mutant CFTR proteins." },
    { pmid := 34784492, year := 2022, kind := .observational, polarity := .supports, note := "The biological and clinical effects of restoring CFTR function with ivacaftor have been substantial (4–9)." },
    { pmid := 36535667, year := 2023, kind := .review, polarity := .supports, note := "Ivacaftor (IVA), a CFTR potentiator with a large effect on epithelial ion transport, was the first modulator approved in pwCF carrying gating mutations." },
    { pmid := 36949202, year := 2023, kind := .inVitro, polarity := .supports, note := "The potentiators ivacaftor and GLPG1837 enhance channel activity by increasing pore opening while NBDs are dimerized." },
    { pmid := 36980112, year := 2023, kind := .review, polarity := .supports, note := "These drugs, named CFTR modulators, are split into two categories: correctors, which are small molecules improving the structure and trafficking of the defective CFTR protein, and potentiators, which prolong the period the CFTR protein channel remains open, and so increase chloride transport [5,6]. Ivacaftor (IVA), the first CFTR modulator approved by the FDA in 2012, is a potentiator used originally for the treatment of patients with CF and at least one G551D; since then, it has been approved for more mutations." }
  ]

def drug_lumacaftor_cftrDysfunction : Statement where
  id := "drug_lumacaftor_cftrDysfunction"
  text := "lumacaftor lowers CFTR dysfunction (corrects F508del-CFTR folding)"
  claim := .effect lumacaftor .neg (.phenotype s_cftrDysfunction)
  evidence := [
    { pmid := 27394157, year := 2016, kind := .review, polarity := .supports, note := "Lumacaftor improves the processing of F508del CFTR and its transport to the cell surface, while ivacaftor increases the channel's open probability and transport of chloride." },
    { pmid := 29032041, year := 2017, kind := .review, polarity := .supports, note := "Modest enhancement of F508del-CFTR function has been achieved by combining Ivacaftor with Lumacaftor, a compound that aids maturational processing of misfolded CFTR." },
    { pmid := 29232160, year := 2018, kind := .inVitro, polarity := .supports, note := "miR-145 antagonism blocks TGF-β suppression of CFTR and enhances lumacaftor correction of F508del CFTR." },
    { pmid := 30022950, year := 2018, kind := .review, polarity := .supports, note := "The two additional correctors lumacaftor (VX-809) and Tezacaftor (VX-661), also developed by Vertex Pharmaceuticals, promote protein stability and forward trafficking of F508del-CFTR to cell surface (Van Goor et al., 2009, 2011; Hanrahan et al., 2017)." },
    { pmid := 31966908, year := 2019, kind := .observational, polarity := .supports, note := "Lumacaftor and tezacaftor are correctors which redirect misfolded CFTR protein to the cell surface[29,30]." },
    { pmid := 32439937, year := 2020, kind := .inVitro, polarity := .supports, note := "This study shows that incubating in vitro cells permanently transfected with the mutated channel with the correctors VX809, VX661 and Corr4a, and the combination of VX809 and Corr4a, a recovery of anion transport activity is observed." }
  ]

def drug_tezacaftor_cftrDysfunction : Statement where
  id := "drug_tezacaftor_cftrDysfunction"
  text := "tezacaftor lowers CFTR dysfunction (corrects F508del-CFTR folding)"
  claim := .effect tezacaftor .neg (.phenotype s_cftrDysfunction)
  evidence := [
    { pmid := 31679946, year := 2019, kind := .observational, polarity := .supports, note := "Correctors such as lumacaftor and tezacaftor (TEZ) aid in processing and trafficking of the protein to the cell surface, and the potentiator ivacaftor addresses the gating defect." },
    { pmid := 34437784, year := 2021, kind := .observational, polarity := .supports, note := "Tezacaftor is a CFTR corrector that ameliorates the defects in CFTR protein processing and cell-surface trafficking intrinsic to Phe508del." }
  ]

def drug_dornaseAlfa_mucusPlugging : Statement where
  id := "drug_dornaseAlfa_mucusPlugging"
  text := "dornase alfa lowers mucus plugging (cleaves DNA in CF sputum)"
  claim := .effect dornaseAlfa .neg (.phenotype s_mucusPlugging)
  evidence := [
    { pmid := 7842816, year := 1995, kind := .review, polarity := .supports, note := "In in vitro studies, rhDNase has been shown to reduce the viscoelasticity, reduce the adhesiveness, and improve the mucociliary transportability of cystic fibrosis sputum." },
    { pmid := 9344829, year := 1997, kind := .observational, polarity := .supports, note := "Thus the interaction of inhaled rhDNase with the purulent mucus and the endobronchial inflammatory processes may induce changes that result in rheological properties favoring clearance of sputum by cough." },
    { pmid := 18031106, year := 1997, kind := .review, polarity := .supports, note := "Dornase alfa (recombinant human deoxyribonuclease) reduces the viscoelasticity of sputum from patients with cystic fibrosis by depolymerising extracellular DNA." },
    { pmid := 11340685, year := 2001, kind := .observational, polarity := .supports, note := "Purulent cystic fibrosis sputum has a very high DNA content, and DNA has been shown to become more pourable in vitro when treated with rhDNase." },
    { pmid := 32664541, year := 2020, kind := .review, polarity := .supports, note := "Recombinant human DNase reduces mucus viscosity in lungs and is used for the treatment of patients with cystic fibrosis." }
  ]

def drug_acetylcysteine_mucusPlugging : Statement where
  id := "drug_acetylcysteine_mucusPlugging"
  text := "acetylcysteine lowers mucus plugging (thins mucus by breaking mucin disulphide bonds)"
  claim := .effect acetylcysteine .neg (.phenotype s_mucusPlugging)
  evidence := [
    { pmid := 29461292, year := 2018, kind := .review, polarity := .supports, note := "With sloughed mucosa, mucus portions of casts are fragmented by n-acetylcysteine acting as a mucolytic agent and permitting expectoration." },
    { pmid := 30409442, year := 2019, kind := .review, polarity := .refutes, note := "Dornase alfa, hypertonic saline and NAC were ineffective for atelectasis/mucus plugging while intubated." },
    { pmid := 35272139, year := 2022, kind := .observational, polarity := .supports, note := "In this regard, we evaluated the use of BromAc®, a combination of Bromelain and Acetylcysteine (NAC). Both drugs present mucolytic effect and have been studied to treat COVID-19." }
  ]

def drug_mannitol_airwaySurfaceLiquidDepletion : Statement where
  id := "drug_mannitol_airwaySurfaceLiquidDepletion"
  text := "mannitol lowers airway surface liquid depletion (draws water onto the airway surface)"
  claim := .effect mannitol .neg (.phenotype s_airwaySurfaceLiquidDepletion)
  evidence := [
    { pmid := 25221855, year := 2014, kind := .review, polarity := .supports, note := "There are two main varieties of mucoactive therapy, namely mucolytic therapy, which reduces viscosity in order to improve clearance, and hyperosmolar therapy, which increases the airway surface liquid volume and increases mucociliary clearance. The development of mannitol as a hyperosmolar agent in dry powder form has heightened the debate regarding the optimal approach to sputum clearance." },
    { pmid := 26306102, year := 2015, kind := .review, polarity := .supports, note := "Inhalation of mannitol as a dry powder is thought to change the viscoelastic properties of airway secretions, increase the hydration of the airway surface liquid and contribute to increased mucociliary and cough clearance of retained secretions." }
  ]

def drug_tobramycin_chronicBacterialInfection : Statement where
  id := "drug_tobramycin_chronicBacterialInfection"
  text := "tobramycin lowers chronic bacterial airway infection"
  claim := .effect tobramycin .neg (.phenotype s_chronicBacterialInfection)
  evidence := [
    { pmid := 32691293, year := 2020, kind := .review, polarity := .supports, note := "Many studies have described the efficacy of inhaled tobramycin (TOB) in lowering P. aeruginosa pulmonary infection in CF patients and the CF guidelines recommend chronic use of inhaled TOB in patients 6 years of age and older with moderate to severe lung disease and chronic Pseudomonas colonization [24]." },
    { pmid := 37268599, year := 2023, kind := .review, polarity := .supports, note := "TNS may improve eradication; fewer participants were still positive for P aeruginosa at one month (odds ratio (OR) 0.06, 95% confidence interval (CI) 0.02 to 0.18; 3 trials, 89 participants; low-certainty evidence) and two months (OR 0.15, 95% CI 0.03 to 0.65; 2 trials, 38 participants)." }
  ]

def drug_aztreonam_chronicBacterialInfection : Statement where
  id := "drug_aztreonam_chronicBacterialInfection"
  text := "aztreonam lowers chronic bacterial airway infection"
  claim := .effect aztreonam .neg (.phenotype s_chronicBacterialInfection)
  evidence := [
    { pmid := 31019373, year := 2019, kind := .review, polarity := .supports, note := "Overall, studies demonstrated that inhaled aztreonam is a safe and effective antimicrobial treatment for the eradication of newly acquired P. aeruginosa and long-term suppressive therapy of chronic endobronchial infection among people with cystic fibrosis." }
  ]

def drug_colistimethate_chronicBacterialInfection : Statement where
  id := "drug_colistimethate_chronicBacterialInfection"
  text := "colistimethate lowers chronic bacterial airway infection"
  claim := .effect colistimethate .neg (.phenotype s_chronicBacterialInfection)
  evidence := [
    { pmid := 16023416, year := 2005, kind := .review, polarity := .supports, note := "This window of opportunity can be utilized to eradicate P. aeruginosa from the respiratory tract of CF patients by means of oral ciprofloxacin in combination with nebulized colistin for 3 weeks or, even better, for 3 months or by means of inhaled tobramycin as monotherapy for 4 weeks or longer." }
  ]

def drug_levofloxacin_chronicBacterialInfection : Statement where
  id := "drug_levofloxacin_chronicBacterialInfection"
  text := "levofloxacin lowers chronic bacterial airway infection"
  claim := .effect levofloxacin .neg (.phenotype s_chronicBacterialInfection)
  evidence := [
    { pmid := 21471106, year := 2011, kind := .observational, polarity := .supports, note := "All doses of MP-376 resulted in reduced sputum PA density at Day 28, with MP-376 240 mg twice a day showing a 0.96 log difference compared with placebo (P = 0.001)." },
    { pmid := 24707182, year := 2014, kind := .review, polarity := .supports, note := "All doses of MP-376 resulted in reduced density of P. aeruginosa in sputum at day 28, with MP-376 240 mg twice a day showing a 0.96 log difference compared with placebo (P=0.001)." },
    { pmid := 33810116, year := 2021, kind := .review, polarity := .supports, note := "In particular, the CF patients who received inhaled levofloxacin showed a decreased sputum density of P. aeruginosa, an improvement in lung function parameters, and a reduction in exacerbation and hospitalization rates [33,38,39]." }
  ]

def drug_azithromycin_chronicBacterialInfection : Statement where
  id := "drug_azithromycin_chronicBacterialInfection"
  text := "azithromycin lowers chronic bacterial airway infection"
  claim := .effect azithromycin .neg (.phenotype s_chronicBacterialInfection)
  evidence := [
    { pmid := 37268599, year := 2023, kind := .review, polarity := .refutes, note := "Adding azithromycin may make no difference to the number of participants eradicating P aeruginosa after a three-month treatment phase (risk ratio (RR) 1.01, 95% CI 0.75 to 1.35; 1 trial, 91 participants; low-certainty evidence); there was also no evidence of any difference in the time to recurrence." }
  ]

end BioLean.Diseases.CysticFibrosis
