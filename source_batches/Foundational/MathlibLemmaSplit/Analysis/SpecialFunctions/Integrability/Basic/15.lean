import Mathlib

lemma intervalIntegrable_rpow_div {μ : Measure ℝ} [IsLocallyFiniteMeasure μ]
    {a b r s : ℝ} (hr : 0 ≤ r ∨ (0 : ℝ) ∉ [[a, b]])
    (hs : 0 ≤ s ∨ (0 : ℝ) ∉ [[a, b]]) :
    IntervalIntegrable (fun x => x ^ r / x ^ s) μ a b := by
  sorry
