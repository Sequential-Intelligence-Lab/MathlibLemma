import Mathlib

/-- An upper bound on `nrComplexPlaces K` in terms of `finrank` and the discriminant strictly
greater than `2`. -/
lemma nrComplexPlaces_le_finrank_of_abs_discr_gt_two
    (K : Type*) [Field K] [NumberField K]
    (h : 2 < |NumberField.discr K|) :
    NumberField.nrComplexPlaces K ≤ FiniteDimensional.finrank ℚ K := by
  sorry
