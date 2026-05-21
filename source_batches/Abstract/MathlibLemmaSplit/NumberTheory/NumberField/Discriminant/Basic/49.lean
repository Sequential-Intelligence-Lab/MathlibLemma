import Mathlib

/-- For any number field, the discriminant is bounded below by a (complicated) expression
involving factorials and transcendental functions. -/
lemma abs_discr_ge_factorial_bound
    (K : Type*) [Field K] [NumberField K] :
    (FiniteDimensional.finrank ℚ K : ℝ) ^
        (2 * FiniteDimensional.finrank ℚ K)
      / ((4 / Real.pi) ^ (2 * NumberField.nrComplexPlaces K)
        * (Nat.factorial (FiniteDimensional.finrank ℚ K) : ℝ) ^ 2)
      ≤ |NumberField.discr K| := by
  sorry
