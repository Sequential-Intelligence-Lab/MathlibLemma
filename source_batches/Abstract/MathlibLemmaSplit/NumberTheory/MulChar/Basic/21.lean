import Mathlib


/-
Brainstormed lemmas related to multiplicative characters, their interaction with units,
ring homs, quadratic characters, sums, orders, etc. All are intentionally left as `sorry`.
-/

variable {R S R' R'' M α β γ ι : Type*}

open scoped BigOperators
/-- The preimage of `{1}` under a character is multiplicatively closed. -/
lemma MulChar.preimage_one_isMulClosed
    {R : Type*} [CommMonoid R]
    {R' : Type*} [CommMonoidWithZero R'] (χ : MulChar R R') :
    IsClosed {a : R | χ a = 1} := by
  sorry
