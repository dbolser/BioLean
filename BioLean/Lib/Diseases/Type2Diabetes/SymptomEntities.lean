import BioLean
import BioLean.Lib.Diseases.Type2Diabetes

/-!
# Entities for joining type 2 diabetes's checklist symptoms to its model (task G3.8i)

The checklist (`data/diseases/checklists/type_2_diabetes/symptoms.tsv`) has 3 symptoms: insulin resistance
(`p_insulinResistance`, in the DisMech skeleton), type II diabetes mellitus (HPO's term for the disease, added here)
and increased waist to hip ratio (no link: central obesity is a cause of type 2 diabetes, not a consequence). The
links are in `data/evidence/type_2_diabetes_symptom_links.json`. The coverage script finds a symptom by its HPO id.
-/

namespace BioLean.Diseases.Type2Diabetes

def p_type2DiabetesMellitus : Entity .phenotype := ⟨"HP:0005978", "Type II diabetes mellitus"⟩

end BioLean.Diseases.Type2Diabetes
