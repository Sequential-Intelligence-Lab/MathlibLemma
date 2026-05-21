import Mathlib

/-- If `K` is totally real, then `nrComplexPlaces K = 0`. -/
lemma nrComplexPlaces_eq_zero_of_isTotallyReal
    (K : Type*) [Field K] [NumberField K] [NumberField.IsTotallyReal K] :
    NumberField.nrComplexPlaces K = 0 := by
  sorry
