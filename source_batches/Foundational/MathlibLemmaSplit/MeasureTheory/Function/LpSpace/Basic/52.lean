import Mathlib

lemma Lp.norm_negPart_le_norm {α : Type*} {m : MeasurableSpace α}
    {p : ℝ≥0∞} [Fact (1 ≤ p)] {μ : Measure α} (f : MeasureTheory.Lp ℝ p μ) :
    ‖MeasureTheory.Lp.negPart f‖ ≤ ‖f‖ := by
  sorry
