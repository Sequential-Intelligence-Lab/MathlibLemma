import Mathlib

lemma Lp.eLpNorm_le_of_ae_le {α E : Type*} {m : MeasurableSpace α}
    {p : ℝ≥0∞} {μ : Measure α} [NormedAddCommGroup E]
    {f g : MeasureTheory.Lp E p μ}
    (h : ∀ᵐ x ∂μ, ‖f x‖ₑ ≤ ‖g x‖ₑ) :
    MeasureTheory.eLpNorm f p μ ≤ MeasureTheory.eLpNorm g p μ := by
  sorry
