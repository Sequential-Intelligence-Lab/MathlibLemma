import Mathlib


/-
Brainstormed lemmas related to multiplicative characters, their interaction with units,
ring homs, quadratic characters, sums, orders, etc. All are intentionally left as `sorry`.
-/

variable {R S R' R'' M α β γ ι : Type*}

open scoped BigOperators
/-- If a `MulChar` is trivial on the powers of a unit which generates `Rˣ`, it is trivial. -/
lemma MulChar.eq_one_of_eq_one_on_powers_generator
    {R : Type*} [CommGroup R] [IsCyclic R]
    {R' : Type*} [CommMonoidWithZero R']
    (χ : MulChar R R')
    (x : R) (hx : IsCyclic.generator R = x)
    (hpow : ∀ n : ℕ, χ (x ^ n) = 1) :
    χ = 1 := by
  sorry
