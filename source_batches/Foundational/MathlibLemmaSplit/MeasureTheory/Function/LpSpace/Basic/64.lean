import Mathlib

lemma Lp.posPart_sub_negPart {α : Type*} {m : MeasurableSpace α}
    {p : ℝ≥0∞} [Fact (1 ≤ p)] {μ : Measure α}
    (f : MeasureTheory.Lp ℝ p μ) :
    MeasureTheory.Lp.posPart f - MeasureTheory.Lp.negPart f = f := by
  sorry
