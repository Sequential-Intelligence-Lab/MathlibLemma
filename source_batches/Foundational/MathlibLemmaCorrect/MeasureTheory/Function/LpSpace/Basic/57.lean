import Mathlib

lemma Lp.posPart_neg {α : Type*} {m : MeasurableSpace α} {p : ℝ≥0∞}
    {μ : Measure α} (f : MeasureTheory.Lp ℝ p μ) :
    MeasureTheory.Lp.posPart (-f) = MeasureTheory.Lp.negPart f := by
  sorry
