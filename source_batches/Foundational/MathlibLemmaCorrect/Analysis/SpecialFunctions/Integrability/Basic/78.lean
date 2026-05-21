import Mathlib

lemma intervalIntegrable_cpow_im {μ : Measure ℝ} [IsLocallyFiniteMeasure μ]
    {a b : ℝ} {r : ℂ}
    (h : 0 ≤ r.re ∨ (0 : ℝ) ∉ [[a, b]]) :
    IntervalIntegrable (fun x : ℝ => ((x : ℂ) ^ r).im) μ a b := by
  sorry
