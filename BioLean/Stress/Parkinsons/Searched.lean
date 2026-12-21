import BioLean
import BioLean.Stress.Parkinsons.Entities

/-! Rendered by `scripts/evidence/link_evidence.py` from `data/evidence/parkinsons/search/marks.tsv`. Do not edit by hand.
Only quotes the checker marked sound are used; each note is the quote, found word for word in
the cited paper. No person has checked these marks. -/

namespace BioLean.Stress.Parkinsons.Searched

-- stress_mitochondria: no sound quote, no statement.

-- mitochondria_vesicles: no sound quote, no statement.

-- trafficking_autophagy: no sound quote, no statement.

def autophagy_aggregation : Statement where
  id := "autophagy_aggregation"
  text := "autophagy lowers alpha-synuclein aggregation"
  claim := .effect autophagy .neg (.process inclusionAssembly)
  evidence := [
    { pmid := 19651612, year := 2009, kind := .inVitro, polarity := .supports, note := "Failure of the protein quality control systems, especially lysosomes, promoted the accumulation of transmitted alpha-synuclein and inclusion formation." },
    { pmid := 42646623, year := 2026, kind := .review, polarity := .supports, note := "When GCase function is reduced, glucosylceramide and related lipids accumulate, lysosomal handling becomes less efficient, and alpha-synuclein aggregation is favoured." }
  ]

def circuit_bradykinesia : Statement where
  id := "circuit_bradykinesia"
  text := "basal ganglia circuit dysfunction raises bradykinesia"
  claim := .effect circuitDysfunction .pos (.phenotype bradykinesia)
  evidence := [
    { pmid := 42422531, year := 2026, kind := .observational, polarity := .supports, note := "In Parkinson’s disease, exaggerated beta synchronization and impaired beta suppression may reflect pathological hyperactivity of the indirect pathway and reduced activity of the direct pathway.36,37 While recent evidence challenges the strict segregation of these pathways, suggesting a more complex interplay of co-activated populations,38,39 impaired beta desynchronization functionally represents excessive net inhibitory output from the basal ganglia to cortical motor areas. This excessive inhibition could manifest clinically as akinesia, bradykinesia and rigidity.14,17" }
  ]

-- circuit_rigidity: no sound quote, no statement.

-- circuit_tremor: no sound quote, no statement.

-- circuit_instability: no sound quote, no statement.

-- aggregation_inflammation: no sound quote, no statement.

-- inflammation_neuronLoss: no sound quote, no statement.

-- neuronLoss_dopamine: no sound quote, no statement.

-- dopamine_circuit: no sound quote, no statement.

end BioLean.Stress.Parkinsons.Searched
