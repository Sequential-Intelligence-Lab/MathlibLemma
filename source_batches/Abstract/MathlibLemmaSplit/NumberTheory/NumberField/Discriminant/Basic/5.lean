import Mathlib

/-- A variant of `abs_discr_ge` with a generic positive real constant instead of `4/9`. -/
lemma abs_discr_ge_const
    (K : Type*) [Field K] [NumberField K] {C : ℝ}
    (hC : (2 : ℝ) < C)
    (h : 1 < FiniteDimensional.finrank ℚ K) :
    C * ((3 * Real.pi / 4) ^ FiniteDimensional.finrank ℚ K) ≤ |NumberField.discr K| := by
  sorry
