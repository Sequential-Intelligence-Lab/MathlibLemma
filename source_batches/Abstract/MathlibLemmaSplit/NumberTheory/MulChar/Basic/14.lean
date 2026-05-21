import Mathlib


/-
Brainstormed lemmas related to multiplicative characters, their interaction with units,
ring homs, quadratic characters, sums, orders, etc. All are intentionally left as `sorry`.
-/

variable {R S R' R'' M α β γ ι : Type*}

open scoped BigOperators
/-- A multiplicative character with finite image has finite order. -/
lemma MulChar.isOfFinOrder_of_finite_range
    {R : Type*} [CommMonoid R]
    {R' : Type*} [CommMonoidWithZero R']
    (χ : MulChar R R')
    (hfin : (Set.finite (Set.range χ))) :
    IsOfFinOrder χ := by
  sorry
