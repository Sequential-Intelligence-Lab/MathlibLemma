import Mathlib

lemma eLpNormEssSup_le_ae_sup {α E} [MeasurableSpace α] [ENorm E]
    {μ : Measure α} {f : α → E} {C : ℝ≥0∞}
    (hC : ∀ᵐ x ∂μ, ‖f x‖ₑ ≤ C) :
    eLpNormEssSup f μ ≤ C := by
  sorry
