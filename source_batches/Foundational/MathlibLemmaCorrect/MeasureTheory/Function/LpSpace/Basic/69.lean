import Mathlib

lemma Lp.norm_le_ae_norm {α E : Type*} {m : MeasurableSpace α}
    {p : ℝ≥0∞} [Fact (1 ≤ p)] {μ : Measure α}
    [NormedAddCommGroup E]
    (f : MeasureTheory.Lp E p μ) :
    ‖f‖ ≤ MeasureTheory.eLpNorm f p μ := by
  sorry
