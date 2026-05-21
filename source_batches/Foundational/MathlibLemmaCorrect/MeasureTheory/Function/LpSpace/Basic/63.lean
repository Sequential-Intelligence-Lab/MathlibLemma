import Mathlib

lemma Lp.negPart_nonneg_ae {α : Type*} {m : MeasurableSpace α} {p : ℝ≥0∞}
    {μ : Measure α} (f : MeasureTheory.Lp ℝ p μ) :
    0 ≤ᵐ[μ] fun x => MeasureTheory.Lp.negPart f x := by
  sorry
