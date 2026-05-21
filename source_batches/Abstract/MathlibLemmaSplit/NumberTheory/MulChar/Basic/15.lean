import Mathlib


/-
Brainstormed lemmas related to multiplicative characters, their interaction with units,
ring homs, quadratic characters, sums, orders, etc. All are intentionally left as `sorry`.
-/

variable {R S R' R'' M α β γ ι : Type*}

open scoped BigOperators
/-- Equality of `MulChar`s is equivalent to equality of their associated unit homs. -/
lemma MulChar.eq_iff_toUnitHom_eq
    {R : Type*} [CommMonoid R]
    {R' : Type*} [CommMonoidWithZero R']
    {χ ψ : MulChar R R'} :
    χ = ψ ↔ χ.toUnitHom = ψ.toUnitHom := by
  sorry
