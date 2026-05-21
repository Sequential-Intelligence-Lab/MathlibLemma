import Mathlib

/-- Lower bound on `|discr K|` in terms of the Minkowski bound and the degree,
in a slightly different form. -/
lemma abs_discr_ge_minkowskiBound_sq
    (K : Type*) [Field K] [NumberField K] :
    (NumberField.minkowskiBound K (1 : (FractionalIdeal (𝓞 K)⁰ K)ˣ)) ^ 2
      ≤ (Real.sqrt (|NumberField.discr K|)) ^ (FiniteDimensional.finrank ℚ K) := by
  sorry
