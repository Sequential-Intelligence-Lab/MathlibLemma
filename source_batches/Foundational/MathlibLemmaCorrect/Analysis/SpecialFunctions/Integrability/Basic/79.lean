import Mathlib

lemma intervalIntegrable_cpow_abs {μ : Measure ℝ} [IsLocallyFiniteMeasure μ]
    {a b : ℝ} {r : ℂ}
    (h : 0 ≤ r.re ∨ (0 : ℝ) ∉ [[a, b]]) :
    IntervalIntegrable (fun x : ℝ => Complex.abs ((x : ℂ) ^ r)) μ a b := by
  sorry
