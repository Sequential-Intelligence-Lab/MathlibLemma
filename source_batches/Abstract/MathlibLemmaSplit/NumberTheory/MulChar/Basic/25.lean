import Mathlib


/-
Brainstormed lemmas related to multiplicative characters, their interaction with units,
ring homs, quadratic characters, sums, orders, etc. All are intentionally left as `sorry`.
-/

variable {R S R' R'' M α β γ ι : Type*}

open scoped BigOperators
/-- A multiplicative character into a field is zero or injective on units. -/
lemma MulChar.zero_or_injective_on_units
    {R : Type*} [CommMonoidWithZero R]
    {K : Type*} [Field K]
    (χ : MulChar R K) :
    (∀ u : Rˣ, χ u = 0) ∨ Function.Injective (fun u : Rˣ => χ u) := by
  sorry
