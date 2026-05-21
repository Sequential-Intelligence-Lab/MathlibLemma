import Mathlib

theorem Real.integral_mul_exp (a b c : ℝ) :
    ∫ x in a..b, Real.exp (c * x) =
      (Real.exp (c * b) - Real.exp (c * a)) / c := by
  sorry
