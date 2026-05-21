import Mathlib

lemma intervalIntegrable_inv_abs {μ : Measure ℝ} [IsLocallyFiniteMeasure μ]
    {a b : ℝ} (h0 : (0 : ℝ) ∉ [[a, b]]) :
    IntervalIntegrable (fun x => (|x|)⁻¹) μ a b := by
  sorry
