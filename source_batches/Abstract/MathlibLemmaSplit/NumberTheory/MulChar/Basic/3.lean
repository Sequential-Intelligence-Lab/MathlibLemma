import Mathlib


/-
Brainstormed lemmas related to multiplicative characters, their interaction with units,
ring homs, quadratic characters, sums, orders, etc. All are intentionally left as `sorry`.
-/

variable {R S R' R'' M α β γ ι : Type*}

open scoped BigOperators
/-- A `MulChar` into an integral domain takes nonzero values on units. -/
lemma MulChar.map_unit_ne_zero
    {R : Type*} [CommMonoidWithZero R]
    {R' : Type*} [IntegralDomain R']
    (χ : MulChar R R') (u : Rˣ) :
    χ u ≠ 0 := by
  sorry
