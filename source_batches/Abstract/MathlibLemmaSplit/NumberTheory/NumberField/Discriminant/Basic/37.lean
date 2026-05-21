import Mathlib

/-- A lemma stating that `abs_discr_ge` is strict for degree at least `2`. -/
lemma abs_discr_strict_ge_of_rank_ge_two
    (K : Type*) [Field K] [NumberField K]
    (h : 2 ≤ FiniteDimensional.finrank ℚ K) :
    (4 / 9 : ℝ) * (3 * Real.pi / 4) ^ FiniteDimensional.finrank ℚ K < |NumberField.discr K| := by
  sorry
