import Mathlib


/-
Brainstormed lemmas related to multiplicative characters, their interaction with units,
ring homs, quadratic characters, sums, orders, etc. All are intentionally left as `sorry`.
-/

variable {R S R' R'' M α β γ ι : Type*}

open scoped BigOperators
/-- A convenience lemma: a `MulChar` is determined by its values on units and zero
    when the domain is a `CommMonoidWithZero`. -/
lemma MulChar.ext_units_zero {R : Type*} [CommMonoidWithZero R]
    {R' : Type*} [CommMonoidWithZero R'] {χ χ' : MulChar R R'}
    (h0 : χ 0 = χ' 0)
    (hU : ∀ u : Rˣ, χ u = χ' u) :
    χ = χ' := by
  sorry
