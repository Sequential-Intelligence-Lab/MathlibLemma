import Mathlib

/-- A continuity in `b` of the integral of `x^q e^{-b x^p}`. -/
lemma Real.continuous_integral_rpow_exp_neg_mul_rpow_in_b
    {p q : ℝ} (hp : 0 < p) (hq : -1 < q) :
    Continuous (fun b : ℝ =>
      ∫ x in Set.Ioi (0 : ℝ), x ^ q * Real.exp (-b * x ^ p)) := by
  sorry
