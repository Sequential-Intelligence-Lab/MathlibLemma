import Mathlib

lemma intervalIntegrable_inv_comp {μ : Measure ℝ} [IsLocallyFiniteMeasure μ]
    {a b : ℝ} {f : ℝ → ℝ}
    (hf : ContinuousOn f [[a, b]]) (h0 : ∀ x ∈ [[a, b]], f x ≠ 0) :
    IntervalIntegrable (fun x => (f x)⁻¹) μ a b := by
  sorry
