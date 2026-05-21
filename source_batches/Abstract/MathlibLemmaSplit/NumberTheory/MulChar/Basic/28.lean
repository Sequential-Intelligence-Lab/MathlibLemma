import Mathlib


/-
Brainstormed lemmas related to multiplicative characters, their interaction with units,
ring homs, quadratic characters, sums, orders, etc. All are intentionally left as `sorry`.
-/

variable {R S R' R'' M α β γ ι : Type*}

open scoped BigOperators
/-- If two nontrivial characters differ by a quadratic character, they have the same kernel. -/
lemma MulChar.ker_eq_of_mul_quadratic
    {R : Type*} [CommMonoid R]
    {R' : Type*} [CommRing R'] [IsDomain R']
    (χ ψ : MulChar R R')
    (η : MulChar R R') (hη : η.IsQuadratic)
    (h : χ = ψ * η) :
    {a : R | χ a = 1} = {a : R | ψ a = 1} := by
  sorry
