import Mathlib

lemma intervalIntegrable_rpow_inv {μ : Measure ℝ} [IsLocallyFiniteMeasure μ]
    {a b r : ℝ} (hr : r ≠ 0) (h0 : (0 : ℝ) ∉ [[a, b]]) :
    IntervalIntegrable (fun x => (x ^ r)⁻¹) μ a b := by
  sorry
