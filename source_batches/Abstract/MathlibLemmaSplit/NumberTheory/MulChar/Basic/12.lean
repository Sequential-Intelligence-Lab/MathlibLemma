import Mathlib


/-
Brainstormed lemmas related to multiplicative characters, their interaction with units,
ring homs, quadratic characters, sums, orders, etc. All are intentionally left as `sorry`.
-/

variable {R S R' R'' M α β γ ι : Type*}

open scoped BigOperators
/-- A nontrivial multiplicative character takes infinitely many distinct values on a domain with
    infinitely many units and field codomain. -/
lemma MulChar.infinite_range_of_infinite_units
    {R : Type*} [CommMonoidWithZero R] [Infinite Rˣ]
    {K : Type*} [Field K]
    (χ : MulChar R K) (hχ : χ ≠ 1) :
    (Set.infinite (Set.range χ)) := by
  sorry
