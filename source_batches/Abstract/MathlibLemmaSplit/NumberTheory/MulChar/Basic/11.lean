import Mathlib


/-
Brainstormed lemmas related to multiplicative characters, their interaction with units,
ring homs, quadratic characters, sums, orders, etc. All are intentionally left as `sorry`.
-/

variable {R S R' R'' M α β γ ι : Type*}

open scoped BigOperators
/-- A multiplicative character into a field has image contained in roots of unity
    together with zero. -/
lemma MulChar.image_subset_zero_rootsOfUnity
    {R : Type*} [CommMonoidWithZero R]
    {K : Type*} [Field K]
    (χ : MulChar R K) :
    (Set.range χ) ⊆ ({0} ∪ ⋃ n : ℕ, (IsROrC.rootsOfUnity n K)) := by
  sorry
