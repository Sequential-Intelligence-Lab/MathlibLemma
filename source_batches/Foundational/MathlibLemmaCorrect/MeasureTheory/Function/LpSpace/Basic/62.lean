import Mathlib

lemma Lp.posPart_nonneg_ae {α : Type*} {m : MeasurableSpace α} {p : ℝ≥0∞}
    {μ : Measure α} (f : MeasureTheory.Lp ℝ p μ) :
    0 ≤ᵐ[μ] fun x => MeasureTheory.Lp.posPart f x := by
  sorry
