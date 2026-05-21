import Mathlib


/-
Brainstormed lemmas related to multiplicative characters, their interaction with units,
ring homs, quadratic characters, sums, orders, etc. All are intentionally left as `sorry`.
-/

variable {R S R' R'' M α β γ ι : Type*}

open scoped BigOperators
/-- Characters separate units in a field: if characters agree on all characters,
    the units coincide. -/
lemma MulChar.separating_set_units
    {K : Type*} [Field K]
    {R' : Type*} [CommMonoidWithZero R']
    [Nontrivial (MulChar K R')]
    (x y : Kˣ)
    (h : ∀ χ : MulChar K R', χ x = χ y) :
    x = y := by
  sorry

/-- A multiplicative character that is equal to `1` on a subgroup of finite index factors
    through the quotient. -/
noncomputable
def MulChar.descend_quotient_subgroup
    {G : Type*} [CommGroup G]
    {R' : Type*} [CommMonoidWithZero R']
    (χ : MulChar G R') (H : Subgroup G)
    (hH : ∀ h : H, χ h = 1) :
    MulChar (G ⧸ H) R' := by
  classical
  refine
    { toFun := ?_
      map_nonunit' := ?_
      map_one' := ?_
      map_mul' := ?_ }
  · sorry
  · sorry
  · sorry
  · sorry

/-- Characters on a product split as a product of characters, given suitable conditions. -/
noncomputable
def MulChar.prod_equiv
    {R S : Type*} [CommMonoid R] [CommMonoid S]
    {R' : Type*} [CommMonoidWithZero R'] :
    MulChar (R × S) R' ≃ (MulChar R R' × MulChar S R') := by
  classical
  refine
    { toFun := ?_
      invFun := ?_
      left_inv := ?_
      right_inv := ?_ }
  · sorry
  · sorry
  · sorry
  · sorry
