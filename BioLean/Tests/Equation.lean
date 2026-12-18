import BioLean.Claim

/-!
# Tests: `Claim.equation` and `Formula` (task G1.9i)

The two equations of AQA 3.5.3 (NPP = GPP - R and N = I - (F + R)), the signs each term enters by,
and the signed effects an equation implies. The effects listed here are the ones the A-level
library also states one by one (`aqa-3.5.3-5.f`, `.g`, `aqa-3.5.3-7.e` to `.g`).
-/

namespace BioLean.Tests.Equation

def npp : Entity .phenotype := ⟨"BLN:npp", "NPP"⟩
def gpp : Entity .phenotype := ⟨"BLN:gpp", "GPP"⟩
def r   : Entity .phenotype := ⟨"BLN:plant_resp_loss", "R"⟩
def n   : Entity .phenotype := ⟨"BLN:consumer_net_production", "N"⟩
def i   : Entity .phenotype := ⟨"BLN:food_energy_intake", "I"⟩
def f   : Entity .phenotype := ⟨"BLN:faeces_urine_loss", "F"⟩
def rc  : Entity .phenotype := ⟨"BLN:consumer_resp_loss", "R"⟩

def nppF : Formula := .sub (.of gpp) (.of r)
def consumerF : Formula := .sub (.of i) (.add (.of f) (.of rc))

-- A term keeps its sign through a sum and flips it on the right of a difference.
example : nppF.terms = [(.pos, gpp), (.neg, r)] := by decide
example : consumerF.terms = [(.pos, i), (.neg, f), (.neg, rc)] := by decide
-- A difference of a difference: A - (B - C) = A - B + C.
example : (Formula.sub (.of i) (.sub (.of f) (.of rc))).terms = [(.pos, i), (.neg, f), (.pos, rc)] := by decide

#guard toString (Claim.equation npp nppF) == "NPP [BLN:npp] = GPP [BLN:gpp] − R [BLN:plant_resp_loss]"
#guard toString consumerF ==
  "I [BLN:food_energy_intake] − (F [BLN:faeces_urine_loss] + R [BLN:consumer_resp_loss])"
#guard (Claim.equation npp nppF).subjectCurie == "BLN:npp"

-- The effects an equation implies: one per term, with the term's sign, on the quantity defined.
#guard (Claim.equationEffects npp nppF).map toString ==
  [toString (Claim.effect gpp .pos (.phenotype npp)), toString (Claim.effect r .neg (.phenotype npp))]
#guard (Claim.equationEffects n consumerF).map toString ==
  [Claim.effect i .pos (.phenotype n), .effect f .neg (.phenotype n), .effect rc .neg (.phenotype n)].map toString
-- A quantity that enters twice has no settled sign (A - A), so no effect is read out.
#guard (Claim.equationEffects npp (.sub (.of gpp) (.of gpp))).isEmpty
-- `q = A - q` is `2q = A`: no negative self-effect.
#guard (Claim.equationEffects npp (.sub (.of gpp) (.of npp))).isEmpty

end BioLean.Tests.Equation
