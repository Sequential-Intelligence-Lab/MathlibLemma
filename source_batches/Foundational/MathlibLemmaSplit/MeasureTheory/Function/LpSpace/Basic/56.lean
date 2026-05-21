import Mathlib

lemma Lp.negPart_eq_posPart_neg {α : Type*} {m : MeasurableSpace α}
    {p : ℝ≥0∞} {μ : Measure α} (f : MeasureTheory.Lp ℝ p μ) :
    MeasureTheory.Lp.negPart f = MeasureTheory.Lp.posPart (-f) := by
  sorry
