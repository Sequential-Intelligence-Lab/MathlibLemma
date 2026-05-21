import Mathlib

lemma Lp.posPart_nonneg {α : Type*} {m : MeasurableSpace α}
    {p : ℝ≥0∞} {μ : Measure α} (f : MeasureTheory.Lp ℝ p μ) :
    ∀ᵐ x ∂μ, 0 ≤ MeasureTheory.Lp.posPart f x := by
  sorry
