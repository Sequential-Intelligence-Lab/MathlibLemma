import Mathlib


/-
Brainstormed lemmas related to multiplicative characters, their interaction with units,
ring homs, quadratic characters, sums, orders, etc. All are intentionally left as `sorry`.
-/

variable {R S R' R'' M α β γ ι : Type*}

open scoped BigOperators
/-- A `MulChar` into an integral domain is `1` on units iff it is trivial. -/
lemma MulChar.eq_one_iff_forall_unit_eq_one
    {R : Type*} [CommMonoidWithZero R]
    {R' : Type*} [IntegralDomain R']
    (χ : MulChar R R') :
    χ = 1 ↔ ∀ u : Rˣ, χ u = 1 := by
  sorry
