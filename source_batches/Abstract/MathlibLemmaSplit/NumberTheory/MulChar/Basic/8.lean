import Mathlib


/-
Brainstormed lemmas related to multiplicative characters, their interaction with units,
ring homs, quadratic characters, sums, orders, etc. All are intentionally left as `sorry`.
-/

variable {R S R' R'' M α β γ ι : Type*}

open scoped BigOperators
/-- The character group `MulChar R R'` is torsion when `Rˣ` is finite. -/
lemma MulChar.commGroup_isTorsion
    {R : Type*} [CommMonoid R] [Fintype Rˣ]
    {R' : Type*} [CommMonoidWithZero R'] :
    ∀ χ : MulChar R R', IsOfFinOrder χ := by
  sorry
