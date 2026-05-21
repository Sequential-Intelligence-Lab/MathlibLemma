import Mathlib

lemma intervalIntegrable_zpow_of_neg {μ : Measure ℝ} [IsLocallyFiniteMeasure μ]
    {a b : ℝ} {n : ℤ} (hneg : n < 0) (h0 : (0 : ℝ) ∉ [[a, b]]) :
    IntervalIntegrable (fun x => x ^ n) μ a b := by
  sorry
