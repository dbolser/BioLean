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
    { pmid := 26456916, year := 2016, kind := .review, polarity := .supports, note := "They further demonstrated that if the eye was pretreated with NAC to break up the mucins in the conjunctival sac/tear film, the amount of acyclovir in the aqueous humor after treatment with PLA-PEG NPs decreased to levels similar to that observed after treatment with PLA NPs." },
    { pmid := 34208683, year := 2021, kind := .review, polarity := .supports, note := "NAC is known as a mucolytic agent because it is able to reduce the disulfide bonds in crosslinked mucous proteins, interrupting their binding to the ligand and modifying their structures, thereby reducing the viscosity and elasticity of the mucus [34]." },
    { pmid := 42158130, year := 2026, kind := .review, polarity := .supports, note := "N-acetylcysteine (NAC) breaks disulfide bonds within mucin glycoproteins via its sulfhydryl (–SH) group. This reduces mucus viscosity and facilitates improved mucociliary clearance." },
    { pmid := 43186345, year := 2026, kind := .review, polarity := .supports, note := "N-acetylcysteine and erdosteine can disrupt mucin disulfide bonds, although direct mucolytic activity remains unproven following oral administration." }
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
    { pmid := 16023416, year := 2005, kind := .review, polarity := .supports, note := "This window of opportunity can be utilized to eradicate P. aeruginosa from the respiratory tract of CF patients by means of oral ciprofloxacin in combination with nebulized colistin for 3 weeks or, even better, for 3 months or by means of inhaled tobramycin as monotherapy for 4 weeks or longer." },
    { pmid := 42807670, year := 2026, kind := .review, polarity := .supports, note := "In cystic fibrosis, persistent PA colonization drives progressive structural damage, and randomized trials demonstrated that inhaled tobramycin and colistin reduce bacterial density, improve lung function, and prolong time to exacerbation [1, 2]." }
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

def drug_azithromycin_neutrophilicAirwayInflammation : Statement where
  id := "drug_azithromycin_neutrophilicAirwayInflammation"
  text := "azithromycin lowers neutrophilic airway inflammation"
  claim := .effect azithromycin .neg (.phenotype s_neutrophilicAirwayInflammation)
  evidence := [
    { pmid := 17064416, year := 2006, kind := .mechanistic, polarity := .supports, note := "In cystic fibrosis mice, azithromycin attenuated cellular infiltration in both baseline and induced inflammatory condition, and inhibited cytokine (tumor necrosis factor-alpha and macrophage inflammatory protein-2) release in lipopolysaccharide-induced inflammation." },
    { pmid := 17210769, year := 2007, kind := .inVitro, polarity := .supports, note := "In CF cells, AZM treatment causes a 30% reduction of TNF-alpha mRNA levels (P < 0.05) and a 45% decrease in TNF-alpha secretion (P < 0.05), reaching approximately the levels of the untreated isogenic non-CF cells." },
    { pmid := 19244203, year := 2009, kind := .inVitro, polarity := .supports, note := "Azithromycin, added to cell cultures at 1 mg/liter, significantly reduced proinflammatory cytokine expression (IL-1beta, CCL-2, TNF-alpha) in M1-induced CF and wild-type alveolar macrophages." },
    { pmid := 19271151, year := 2009, kind := .mechanistic, polarity := .supports, note := "In this study, using a novel mouse model of endobronchial PA infection [25], we show that low (sub-bactericidal) dose of AZM (20mg/kg) significantly reduces inflammation and augments bacterial clearance in CF mice. This effect was associated with significant reduction in the lung cytokines IL-1β, IL-6, IL-17, TNF-α, MCP-1 and KC, and an increase in IFN-γ." },
    { pmid := 19345617, year := 2009, kind := .inVitro, polarity := .refutes, note := "CF airway epithelial cells showed upregulation of MIP-2 and KC responses to LPS, and azithromycin failed to downregulate these responses. In contrast, in CF cells, azithromycin increased KC and TNF-alpha expression under non-stimulated and LPS-stimulated conditions, respectively." },
    { pmid := 22056837, year := 2012, kind := .inVitro, polarity := .refutes, note := "In all conditions tested, azithromycin did not have an anti-inflammatory effect on the cystic fibrosis human bronchial epithelial cells and on CFTR-inhibited primary human bronchial glandular cells. More, our data showed no effect of azithromycin on IL-1β- or TNF-α-induced IL-8 secretion and NF-κB pathway activation." },
    { pmid := 39687397, year := 2024, kind := .inVitro, polarity := .refutes, note := "Subsequent analysis by ELISA showed IL-8, IL-6, CXCL1 and granulocyte-macrophage colony-stimulating factor to be significantly reduced by treatment with ETI, but not by AZ." }
  ]

end BioLean.Diseases.CysticFibrosis
