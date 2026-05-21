import Mathlib

lemma intervalIntegrable_log_mul_id {μ : Measure ℝ} [IsLocallyFiniteMeasure μ]
    {a b : ℝ} (h : (0 : ℝ) ∉ [[a, b]]) :
    IntervalIntegrable (fun x => x * Real.log x) μ a b := by
  sorry
