import Mathlib

/-- `nrComplexPlaces K` is bounded above by `finrank ℚ K / 2`. -/
lemma nrComplexPlaces_le_half_finrank
    (K : Type*) [Field K] [NumberField K] :
    NumberField.nrComplexPlaces K
      ≤ FiniteDimensional.finrank ℚ K / 2 := by
  sorry
