import Mathlib

/-- A lemma linking `convexBodyLT'Factor` with the degree of the field. -/
lemma convexBodyLT'Factor_le_pow_two (K : Type*) [Field K] [NumberField K] :
    (NumberField.convexBodyLT'Factor K : ℝ≥0) ≤ 2 ^ (FiniteDimensional.finrank ℚ K) := by
  sorry
