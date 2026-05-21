import Mathlib

/-- `nrRealPlaces K` is bounded above by `finrank ℚ K`. -/
lemma nrRealPlaces_le_finrank
    (K : Type*) [Field K] [NumberField K] :
    NumberField.nrRealPlaces K
      ≤ FiniteDimensional.finrank ℚ K := by
  sorry
