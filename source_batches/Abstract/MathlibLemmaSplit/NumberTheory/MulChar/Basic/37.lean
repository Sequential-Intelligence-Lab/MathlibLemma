import Mathlib


/-
Brainstormed lemmas related to multiplicative characters, their interaction with units,
ring homs, quadratic characters, sums, orders, etc. All are intentionally left as `sorry`.
-/

variable {R S R' R'' M α β γ ι : Type*}

open scoped BigOperators
/-- A nontrivial multiplicative character to a field has image contained in the
    multiplicative roots of unity. -/
lemma MulChar.image_subset_rootsOfUnity
    {R : Type*} [CommMonoidWithZero R]
    {K : Type*} [Field K]
    (χ : MulChar R K) (hχ : χ ≠ 1) :
    ∃ n : ℕ, 0 < n ∧
      (χ.range ⊆ {x : K | x = 0 ∨ x ∈ (rootsOfUnity n K).map (Units.map _)}) := by
  sorry
