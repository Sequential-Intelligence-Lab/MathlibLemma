import Mathlib

lemma intervalIntegrable_rpow_sub {μ : Measure ℝ} [IsLocallyFiniteMeasure μ]
    {a b r s : ℝ} (h : 0 ≤ r - s ∨ (0 : ℝ) ∉ [[a, b]]) :
    IntervalIntegrable (fun x => x ^ (r - s)) μ a b := by
  sorry
