import Mathlib

/-- A lemma relating `abs_discr_ge_of_isTotallyComplex` and `abs_discr_ge'`. -/
lemma abs_discr_ge'_iff_totallyComplex
    (K : Type*) [Field K] [NumberField K] :
    (NumberField.IsTotallyComplex K →
      (FiniteDimensional.finrank ℚ K : ℝ) ^ (2 * FiniteDimensional.finrank ℚ K)
      / ((4 / Real.pi) ^ (FiniteDimensional.finrank ℚ K)
        * (Nat.factorial (FiniteDimensional.finrank ℚ K) : ℝ) ^ 2)
        ≤ |NumberField.discr K|) ↔
    (FiniteDimensional.finrank ℚ K : ℝ) ^ (2 * FiniteDimensional.finrank ℚ K)
      / ((4 / Real.pi) ^ (2 * NumberField.nrComplexPlaces K)
        * (Nat.factorial (FiniteDimensional.finrank ℚ K) : ℝ) ^ 2)
        ≤ |NumberField.discr K| := by
  sorry
