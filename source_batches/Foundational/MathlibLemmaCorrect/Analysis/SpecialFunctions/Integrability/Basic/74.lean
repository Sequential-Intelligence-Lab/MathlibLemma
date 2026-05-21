import Mathlib

lemma intervalIntegrable_log_abs_div_id {μ : Measure ℝ} [IsLocallyFiniteMeasure μ]
    {a b : ℝ} (h : (0 : ℝ) ∉ [[a, b]]) :
    IntervalIntegrable (fun x => Real.log |x| / x) μ a b := by
  sorry
