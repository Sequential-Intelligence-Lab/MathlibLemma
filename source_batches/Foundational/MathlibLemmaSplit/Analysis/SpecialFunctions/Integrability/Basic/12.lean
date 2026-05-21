import Mathlib

lemma intervalIntegrable_const_mul_rpow {μ : Measure ℝ} [IsLocallyFiniteMeasure μ]
    {a b r c : ℝ} (h : 0 ≤ r ∨ (0 : ℝ) ∉ [[a, b]]) :
    IntervalIntegrable (fun x => c * x ^ r) μ a b := by
  sorry
