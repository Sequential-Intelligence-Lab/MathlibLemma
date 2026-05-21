import Mathlib

lemma intervalIntegrable_log_abs_one_add {μ : Measure ℝ} [IsLocallyFiniteMeasure μ]
    {a b : ℝ} (h : (-1 : ℝ) ∉ [[a, b]]) :
    IntervalIntegrable (fun x => Real.log |1 + x|) μ a b := by
  sorry
