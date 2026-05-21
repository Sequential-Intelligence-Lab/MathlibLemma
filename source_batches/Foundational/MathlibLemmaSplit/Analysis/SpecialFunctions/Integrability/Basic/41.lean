import Mathlib

lemma intervalIntegrable_inv_add_sq {μ : Measure ℝ} [IsLocallyFiniteMeasure μ]
    {a b c : ℝ} :
    IntervalIntegrable (fun x => (c + x^2)⁻¹) μ a b := by
  sorry
