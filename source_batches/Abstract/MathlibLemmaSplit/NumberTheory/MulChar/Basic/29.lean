import Mathlib


/-
Brainstormed lemmas related to multiplicative characters, their interaction with units,
ring homs, quadratic characters, sums, orders, etc. All are intentionally left as `sorry`.
-/

variable {R S R' R'' M α β γ ι : Type*}

open scoped BigOperators
/-- A quadratic character squared is trivial on all of `R`, not only on units. -/
lemma MulChar.IsQuadratic.sq_eq_one_on_all
    {R : Type*} [CommMonoidWithZero R]
    {R' : Type*} [CommRing R']
    (χ : MulChar R R') (hχ : χ.IsQuadratic) :
    ∀ a : R, (χ a)^2 = 1 ∨ χ a = 0 := by
  sorry
