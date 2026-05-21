import Mathlib

lemma intervalIntegrable_rpow_neg {μ : Measure ℝ} [IsLocallyFiniteMeasure μ]
    {a b r : ℝ} (hr : r < 0) (h0 : (0 : ℝ) ∉ [[a, b]]) :
    IntervalIntegrable (fun x => x ^ r) μ a b := by
  sorry
