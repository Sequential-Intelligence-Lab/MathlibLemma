import Mathlib

lemma Lp.posPart_sub_negPart_ae_eq {α : Type*} {m : MeasurableSpace α}
    {p : ℝ≥0∞} {μ : Measure α} (f : MeasureTheory.Lp ℝ p μ) :
    MeasureTheory.Lp.posPart f - MeasureTheory.Lp.negPart f =ᵐ[μ] f := by
  sorry
