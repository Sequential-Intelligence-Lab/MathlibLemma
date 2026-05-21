import Mathlib

/-- If `K` is totally complex, then `nrRealPlaces K = 0`. -/
lemma nrRealPlaces_eq_zero_of_isTotallyComplex
    (K : Type*) [Field K] [NumberField K] [NumberField.IsTotallyComplex K] :
    NumberField.nrRealPlaces K = 0 := by
  sorry
