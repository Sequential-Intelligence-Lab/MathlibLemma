import Mathlib

lemma eLpNormEssSup_ae_eq_of_le {α E} [MeasurableSpace α] [ENorm E]
    {μ : Measure α} {f g : α → E}
    (hfg : ∀ᵐ x ∂μ, ‖f x‖ₑ ≤ ‖g x‖ₑ)
    (hgf : ∀ᵐ x ∂μ, ‖g x‖ₑ ≤ ‖f x‖ₑ) :
    eLpNormEssSup f μ = eLpNormEssSup g μ := by
  sorry
