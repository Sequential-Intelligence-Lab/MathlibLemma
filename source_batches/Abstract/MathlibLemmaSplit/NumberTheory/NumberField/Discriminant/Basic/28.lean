import Mathlib

/-- A version of Minkowski's theorem for the ring of integers. -/
lemma exists_nonzero_integer_le_minkowski
    (K : Type*) [Field K] [NumberField K] :
    ∃ a : 𝓞 K, a ≠ 0 ∧
      |Algebra.norm ℚ (a : K)| ≤ NumberField.minkowskiBound K (1 : _) := by
  sorry
