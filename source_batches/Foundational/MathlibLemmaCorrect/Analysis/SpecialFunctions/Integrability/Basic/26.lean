import Mathlib

lemma intervalIntegrable_exp_neg_mul_sq {μ : Measure ℝ} [IsLocallyFiniteMeasure μ]
    {a b c : ℝ} (hc : 0 < c) :
    IntervalIntegrable (fun x : ℝ => Real.exp (-c * x^2)) μ a b := by
  sorry
