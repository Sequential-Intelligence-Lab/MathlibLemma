import Mathlib

lemma intervalIntegrable_rpow_const_mul {μ : Measure ℝ} [IsLocallyFiniteMeasure μ]
    {a b r c : ℝ} (h : 0 ≤ r ∨ (0 : ℝ) ∉ [[a, b]]) :
    IntervalIntegrable (fun x => x ^ r * c) μ a b := by
  sorry
