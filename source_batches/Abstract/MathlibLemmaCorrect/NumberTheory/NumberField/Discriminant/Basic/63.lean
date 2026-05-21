import Mathlib

/-- A lemma linking `convexBodyLTFactor` with the degree of the field. -/
lemma convexBodyLTFactor_le_pow_two (K : Type*) [Field K] [NumberField K] :
    (NumberField.convexBodyLTFactor K : ℝ≥0) ≤ 2 ^ (FiniteDimensional.finrank ℚ K) := by
  sorry
