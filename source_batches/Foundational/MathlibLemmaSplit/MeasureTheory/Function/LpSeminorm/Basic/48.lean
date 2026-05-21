import Mathlib

lemma eLpNorm_le_ae_sup {α E} [MeasurableSpace α] [ContinuousENorm E]
    {μ : Measure α} {p : ℝ≥0∞} {f : α → E} {C : ℝ≥0∞}
    (hC : ∀ᵐ x ∂μ, ‖f x‖ₑ ≤ C) :
    eLpNorm f p μ ≤ C * μ Set.univ ^ p.toReal⁻¹ := by
  sorry
