import Mathlib

/-- If a number field `K` has degree `1`, then its discriminant is `1`. -/
lemma discr_eq_one_of_finrank_eq_one (K : Type*) [Field K] [NumberField K]
    (h : FiniteDimensional.finrank ℚ K = 1) :
    (NumberField.discr K) = 1 := by
  sorry
