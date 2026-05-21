import Mathlib

lemma intervalIntegrable_exp_neg_abs {μ : Measure ℝ} [IsLocallyFiniteMeasure μ]
    {a b : ℝ} :
    IntervalIntegrable (fun x : ℝ => Real.exp (-|x|)) μ a b := by
  sorry
