import Mathlib

lemma intervalIntegrable_log_abs_sq {μ : Measure ℝ} [IsLocallyFiniteMeasure μ]
    {a b : ℝ} (h : (0 : ℝ) ∉ [[a, b]]) :
    IntervalIntegrable (fun x => (Real.log |x|)^2) μ a b := by
  sorry
