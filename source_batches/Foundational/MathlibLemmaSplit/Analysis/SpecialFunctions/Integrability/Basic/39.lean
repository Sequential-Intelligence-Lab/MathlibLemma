import Mathlib

lemma intervalIntegrable_inv_sq {μ : Measure ℝ} [IsLocallyFiniteMeasure μ]
    {a b : ℝ} (h0 : (0 : ℝ) ∉ [[a, b]]) :
    IntervalIntegrable (fun x => (x^2)⁻¹) μ a b := by
  sorry
