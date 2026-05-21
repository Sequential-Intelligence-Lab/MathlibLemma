import Mathlib


/-
Brainstormed lemmas related to multiplicative characters, their interaction with units,
ring homs, quadratic characters, sums, orders, etc. All are intentionally left as `sorry`.
-/

variable {R S R' R'' M α β γ ι : Type*}

open scoped BigOperators
/-- If two characters coincide on a generating set, they are equal. -/
lemma MulChar.eq_of_eq_on_generatingSet
    {R : Type*} [CommMonoid R]
    {R' : Type*} [CommMonoidWithZero R']
    (χ ψ : MulChar R R')
    (S : Set R) (hS : Subsemiring.closure S = ⊤)
    (h : ∀ s ∈ S, χ s = ψ s) :
    χ = ψ := by
  sorry
