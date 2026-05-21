import Mathlib

lemma intervalIntegrable_one_div_one_add_sq_shift {μ : Measure ℝ} [IsLocallyFiniteMeasure μ]
    {a b c : ℝ} :
    IntervalIntegrable (fun x : ℝ => 1 / (1 + (x - c)^2)) μ a b := by
  sorry
