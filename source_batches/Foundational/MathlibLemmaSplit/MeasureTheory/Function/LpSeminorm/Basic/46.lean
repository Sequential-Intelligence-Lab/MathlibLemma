import Mathlib

lemma eLpNorm_ae_eq_of_le {α E} [MeasurableSpace α] [ContinuousENorm E]
    {μ : Measure α} {p : ℝ≥0∞} {f g : α → E}
    (hfg : ∀ᵐ x ∂μ, ‖f x‖ₑ ≤ ‖g x‖ₑ)
    (hgf : ∀ᵐ x ∂μ, ‖g x‖ₑ ≤ ‖f x‖ₑ) :
    eLpNorm f p μ = eLpNorm g p μ := by
  sorry
