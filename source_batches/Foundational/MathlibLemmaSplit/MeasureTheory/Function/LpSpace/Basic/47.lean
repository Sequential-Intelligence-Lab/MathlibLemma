import Mathlib

lemma Lp.negPart_le_abs {α : Type*} {m : MeasurableSpace α}
    {p : ℝ≥0∞} {μ : Measure α} (f : MeasureTheory.Lp ℝ p μ) :
    ∀ᵐ x ∂μ, MeasureTheory.Lp.negPart f x ≤ |f x| := by
  sorry
