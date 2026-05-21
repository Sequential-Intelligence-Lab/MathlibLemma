import Mathlib

lemma Lp.negPart_nonneg {α : Type*} {m : MeasurableSpace α}
    {p : ℝ≥0∞} {μ : Measure α} (f : MeasureTheory.Lp ℝ p μ) :
    ∀ᵐ x ∂μ, 0 ≤ MeasureTheory.Lp.negPart f x := by
  sorry
