import Mathlib


/-
Brainstormed lemmas related to multiplicative characters, their interaction with units,
ring homs, quadratic characters, sums, orders, etc. All are intentionally left as `sorry`.
-/

variable {R S R' R'' M α β γ ι : Type*}

open scoped BigOperators
/-- A `MulChar` of a product is trivial iff both components are trivial. -/
lemma MulChar.trivial_of_prod_trivial
    {R S : Type*} [CommMonoid R] [CommMonoid S]
    {R' : Type*} [CommMonoidWithZero R']
    (χ : MulChar (R × S) R') :
    χ = 1 ↔
      (MulChar.prod_equiv (R := R) (S := S) (R' := R') χ).1 = 1 ∧
      (MulChar.prod_equiv (R := R) (S := S) (R' := R') χ).2 = 1 := by
  sorry
