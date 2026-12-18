import BioLean
import BioLean.Lib.Diseases.Asthma

/-! Rendered by `scripts/evidence/link_evidence.py` from `data/evidence/asthma/hand-steps/marks.tsv`. Do not edit by hand.
Only quotes the checker marked sound are used; each note is the quote, found word for word in
the cited paper. No person has checked these marks. -/

namespace BioLean.Diseases.Asthma

def st_airwayRemodeling_bronchoconstriction : Statement where
  id := "st_airwayRemodeling_bronchoconstriction"
  text := "airway remodeling raises bronchoconstriction"
  claim := .effect s_airwayRemodeling .pos (.process s_bronchoconstriction)
  evidence := [
    { pmid := 1595987, year := 1992, kind := .review, polarity := .supports, note := "We conclude that airway wall thickening and a loss of lung recoil can partially explain the airway hyperresponsiveness observed in patients with chronic obstructive lung disease and asthma." },
    { pmid := 16617096, year := 2006, kind := .inVitro, polarity := .supports, note := "Chronic airways diseases, including asthma, are associated with an increased airway smooth muscle (ASM) mass, which may contribute to chronic airway hyperresponsiveness." },
    { pmid := 16950269, year := 2006, kind := .review, polarity := .supports, note := "The other component of AHR is more persistent and is relatively refractory to environmental control and inhaled corticosteroids. This is likely secondary to structural airway changes, which are collectively referred to as airway remodeling, and which are a result of the chronic (rather than the acute) effects of airway inflammation." },
    { pmid := 21636119, year := 2011, kind := .review, polarity := .supports, note := "Remodeling is assumed to result in persistent airflow limitation, a decrease in lung function, and airway hyperresponsiveness." },
    { pmid := 24032029, year := 2013, kind := .review, polarity := .supports, note := "The remodeling is predicted to have little effect on baseline respiratory mechanics, the physiological effects of extracellular matrix accumulation are predicted to result in an exaggerated degree of narrowing for a given amount of airway smooth muscle (ASM) contraction." },
    { pmid := 42549070, year := 2026, kind := .review, polarity := .supports, note := "Airway remodelling further worsens airway hyperresponsiveness (an irreversible airway narrowing) by altering airway wall mechanics, and creates airflow obstruction." }
  ]

def st_beta2AgonistOccupancyOfAirwaySmoothMuscleReceptors_bronchoconstriction : Statement where
  id := "st_beta2AgonistOccupancyOfAirwaySmoothMuscleReceptors_bronchoconstriction"
  text := "beta2 agonist occupancy of airway smooth muscle receptors lowers bronchoconstriction"
  claim := .effect s_beta2AgonistOccupancyOfAirwaySmoothMuscleReceptors .neg (.process s_bronchoconstriction)
  evidence := [
    { pmid := 7912202, year := 1994, kind := .review, polarity := .supports, note := "The extended duration of bronchodilation due to formoterol and salmeterol greatly exceeds that of short acting beta 2-adrenoceptor agonists, such as salbutamol or terbutaline." },
    { pmid := 9817738, year := 1998, kind := .review, polarity := .supports, note := "Intracellular signaling following beta2-adrenoceptor activation is largely affected through a trimeric Gs protein coupled to adenylate cyclase. Cyclic AMP (cAMP) induces airway relaxation through phosphorylation of muscle regulatory proteins and attenuation of cellular Ca2+ concentrations." },
    { pmid := 11253864, year := 2001, kind := .review, polarity := .supports, note := "Clinical studies comparing the effectiveness of (R)-albuterol (levalbuterol) with racemic albuterol established a strong rationale for using single-isomer beta-agonists in place of the racemic mixture: reduced dosages provide equivalent bronchodilatory effects with fewer beta-mediated side effects." },
    { pmid := 11534891, year := 2001, kind := .review, polarity := .supports, note := "Single doses of formoterol have also been shown to result in protection against exercise-induced bronchoconstriction for periods up to 12 h." },
    { pmid := 11802253, year := 2002, kind := .review, polarity := .supports, note := "R-albuterol has greater bronchodilatory effects than the racemate and may have anti-inflammatory properties." },
    { pmid := 24441871, year := 2014, kind := .mechanistic, polarity := .supports, note := "A long-acting β2-adrenergic receptor agonist, formoterol (10 nM), did not increase KCNQ current amplitude in ASMCs, but formoterol (1-1,000 nM) did induce a time- and concentration-dependent relaxation of rat airways, with a notable desensitization during a 30-min treatment or with repetitive treatments." },
    { pmid := 25799096, year := 2015, kind := .mechanistic, polarity := .supports, note := "β2-Adrenoreceptor agonists relax airway smooth muscle cells via cyclic adenosine monophosphate (cAMP) mediated pathways." },
    { pmid := 29987243, year := 2018, kind := .mechanistic, polarity := .supports, note := "Muscarinic receptor antagonists competitively suppressed, whereas, β₂-adrenergic receptor agonists noncompetitively suppressed muscarinic contraction." },
    { pmid := 33273813, year := 2020, kind := .review, polarity := .supports, note := "Formoterol is a highly selective and potent β2-agonist that relaxes airway smooth muscle to significantly improve lung function." },
    { pmid := 33364854, year := 2020, kind := .review, polarity := .supports, note := "Activation of the β2 receptor stimulates smooth muscle relaxation and bronchodilation via a cyclic adenosine monophosphate pathway." },
    { pmid := 37432742, year := 2023, kind := .review, polarity := .supports, note := "Inhaled β2-agonists are used in the prevention and reversal of airway narrowing by promoting airway smooth muscle relaxation and subsequent improvement of airflow (5)." },
    { pmid := 37490535, year := 2023, kind := .inVitro, polarity := .supports, note := "In the management of obstructive lung disease, β-agonists are effective in relaxing contracted airway smooth muscle (ASM) to increase airway patency and the ability to breathe (5)." },
    { pmid := 41340126, year := 2025, kind := .observational, polarity := .supports, note := "Furthermore, the umeclidinium-vilanterol combination showed little change in the ability to dilate pre-constricted hPCLS in the presence of albuterol-induced β2AR desensitization compared to relaxation to vilanterol alone, which was significantly attenuated by albuterol-induced desensitization." }
  ]

end BioLean.Diseases.Asthma
