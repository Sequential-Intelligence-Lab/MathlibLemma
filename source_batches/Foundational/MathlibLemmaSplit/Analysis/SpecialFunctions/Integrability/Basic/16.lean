import Mathlib

lemma intervalIntegrable_rpow_neg_one {μ : Measure ℝ} [IsLocallyFiniteMeasure μ]
    {a b : ℝ} (h0 : (0 : ℝ) ∉ [[a, b]]) :
    IntervalIntegrable (fun x => x ^ (-1 : ℝ)) μ a b := by
  sorry
