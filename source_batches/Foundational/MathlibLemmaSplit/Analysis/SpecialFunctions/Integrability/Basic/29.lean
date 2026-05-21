import Mathlib

lemma intervalIntegrable_exp_add_const {μ : Measure ℝ} [IsLocallyFiniteMeasure μ]
    {a b c : ℝ} :
    IntervalIntegrable (fun x : ℝ => Real.exp (x + c)) μ a b := by
  sorry
