import Mathlib


/-
Brainstormed lemmas related to multiplicative characters, their interaction with units,
ring homs, quadratic characters, sums, orders, etc. All are intentionally left as `sorry`.
-/

variable {R S R' R'' M α β γ ι : Type*}

open scoped BigOperators
/-- A quadratic `MulChar` into a field has image contained in `{0,1,-1}`. -/
lemma MulChar.IsQuadratic.image_subset {R : Type*} [CommMonoid R]
    {R' : Type*} [CommRing R']
    (χ : MulChar R R') (hχ : χ.IsQuadratic) :
    χ.range ⊆ ({0,1,-1} : Set R') := by
  sorry

/-- The kernel of a multiplicative character is a submonoid. -/
def MulChar.kerSubmonoid
    {R : Type*} [CommMonoid R]
    {R' : Type*} [CommMonoidWithZero R'] (χ : MulChar R R') :
    Submonoid R := by
  refine
    { carrier := {a : R | χ a = 1}
      one_mem' := ?_
      mul_mem' := ?_ }
  · sorry
  · sorry
