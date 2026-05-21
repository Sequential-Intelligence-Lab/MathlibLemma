import Mathlib

lemma intervalIntegrable_exp_mul_const {μ : Measure ℝ} [IsLocallyFiniteMeasure μ]
    {a b c : ℝ} :
    IntervalIntegrable (fun x : ℝ => Real.exp (c * x)) μ a b := by
  sorry
