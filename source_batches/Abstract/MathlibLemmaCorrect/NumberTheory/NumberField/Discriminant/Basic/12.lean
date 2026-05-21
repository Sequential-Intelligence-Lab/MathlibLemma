import Mathlib

/-- A bound relating `nrRealPlaces` and `nrComplexPlaces` to the degree. -/
lemma nrRealPlaces_add_twice_nrComplexPlaces_eq_finrank
    (K : Type*) [Field K] [NumberField K] :
    NumberField.nrRealPlaces K + 2 * NumberField.nrComplexPlaces K
      = FiniteDimensional.finrank ℚ K := by
  sorry
