import Mathlib

lemma intervalIntegrable_exp_neg_sq {μ : Measure ℝ} [IsLocallyFiniteMeasure μ]
    {a b : ℝ} :
    IntervalIntegrable (fun x : ℝ => Real.exp (-x^2)) μ a b := by
  sorry
