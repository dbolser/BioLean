import BioLean.Claim

/-!
# Tests: `Claim.equation` and `Formula` (tasks G1.9i, G1.9i-a)

The two equations of AQA 3.5.3 (NPP = GPP - R and N = I - (F + R)), the signs each term enters by,
and the signed effects an equation implies. The effects listed here are the ones the A-level
library also states one by one (`aqa-3.5.3-5.f`, `.g`, `aqa-3.5.3-7.e` to `.g`). G1.9i-a adds
products, quotients and numbers: the ratio of surface area to volume and a cube's 6 / L (AQA 3.3.1).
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

-- G1.9i-a: products, quotients and numbers.
def sa  : Entity .phenotype := ⟨"PATO:0001323", "SA"⟩
def vol : Entity .phenotype := ⟨"PATO:0000918", "V"⟩
def sav : Entity .phenotype := ⟨"BLN:sa_v_ratio", "SA:V"⟩
def l   : Entity .phenotype := ⟨"BLN:cube_side_length", "L"⟩

def ratioF : Formula := .div (.of sa) (.of vol)
def cubeF : Formula := .div (.num 6) (.of l)

-- A divisor enters by `-`; a number gives no term.
example : ratioF.terms = [(.pos, sa), (.neg, vol)] := by decide
example : cubeF.terms = [(.neg, l)] := by decide
example : (Formula.mul (.of sa) (.of vol)).terms = [(.pos, sa), (.pos, vol)] := by decide
-- A / (B / C): C enters by +.
example : (Formula.div (.of sa) (.div (.of vol) (.of l))).terms =
    [(.pos, sa), (.neg, vol), (.pos, l)] := by decide

#guard toString cubeF == "6 / L [BLN:cube_side_length]"
#guard toString (Formula.mul (.num 6) (.mul (.of l) (.of l))) ==
  "6 × L [BLN:cube_side_length] × L [BLN:cube_side_length]"
#guard toString (Formula.div (.of sa) (.mul (.of vol) (.of l))) ==
  "SA [PATO:0001323] / (V [PATO:0000918] × L [BLN:cube_side_length])"
#guard toString (Formula.mul (.add (.of sa) (.of vol)) (.of l)) ==
  "(SA [PATO:0001323] + V [PATO:0000918]) × L [BLN:cube_side_length]"
#guard toString (Formula.div (.num 6) (.num (1/2))) == "6 / (1/2)"
#guard toString (Formula.add (.of sa) (.mul (.of vol) (.of l))) ==
  "SA [PATO:0001323] + V [PATO:0000918] × L [BLN:cube_side_length]"

-- The ratio rises with surface area and falls with volume (`aqa-3.3.1-1.a`, `.b`).
#guard (Claim.equationEffects sav ratioF).map toString ==
  [Claim.effect sa .pos (.phenotype sav), .effect vol .neg (.phenotype sav)].map toString
#guard (Claim.equationEffects sav cubeF).map toString == [toString (Claim.effect l .neg (.phenotype sav))]
-- A sign through a product or quotient needs positive factors: (SA - V) / L and -2 × SA give none.
#guard (Claim.equationEffects sav (.div (.sub (.of sa) (.of vol)) (.of l))).isEmpty
#guard (Claim.equationEffects sav (.mul (.num (-2)) (.of sa))).isEmpty
-- A difference of quotients is fine: each quotient's factors are positive.
#guard (Claim.equationEffects sav (.sub (.div (.of sa) (.of vol)) (.of l))).length == 3

end BioLean.Tests.Equation
