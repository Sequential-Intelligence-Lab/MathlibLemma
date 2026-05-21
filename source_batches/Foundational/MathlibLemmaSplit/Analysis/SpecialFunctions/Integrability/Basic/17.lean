import Mathlib

lemma intervalIntegrable_inv_mul_rpow {μ : Measure ℝ} [IsLocallyFiniteMeasure μ]
    {a b r : ℝ} (h0 : (0 : ℝ) ∉ [[a, b]]) :
    IntervalIntegrable (fun x => x⁻¹ * x ^ r) μ a b := by
  sorry
