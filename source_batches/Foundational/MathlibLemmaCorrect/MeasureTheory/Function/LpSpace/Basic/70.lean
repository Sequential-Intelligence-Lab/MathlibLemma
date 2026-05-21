import Mathlib

lemma Lp.memLp_iff_norm {α E : Type*} {m : MeasurableSpace α}
    {p : ℝ≥0∞} {μ : Measure α}
    [NormedAddCommGroup E] {f : α → E} :
    MeasureTheory.MemLp f p μ ↔
      MeasureTheory.eLpNorm f p μ < ∞ := by
  sorry
