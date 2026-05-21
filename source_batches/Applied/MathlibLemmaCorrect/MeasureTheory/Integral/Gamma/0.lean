import Mathlib

/-- A version of the Gamma integral on `ℝ≥0` with a power and exponential kernel. -/
lemma Real.integral_rpow_mul_exp_neg_rpow_Ioi_nnreal
    {p q : ℝ} (hp : 0 < p) (hq : -1 < q) :
    ∫ x : ℝ≥0, (x : ℝ) ^ q * Real.exp (-(x : ℝ) ^ p) =
      (1 / p) * Real.Gamma ((q + 1) / p) := by
  sorry
