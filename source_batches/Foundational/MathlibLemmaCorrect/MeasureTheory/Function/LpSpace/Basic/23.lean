import Mathlib

lemma Lp.eLpNorm_coeFn {α E : Type*} {m : MeasurableSpace α}
    {p : ℝ≥0∞} {μ : Measure α} [NormedAddCommGroup E]
    (f : MeasureTheory.Lp E p μ) :
    MeasureTheory.eLpNorm (f : α → E) p μ = MeasureTheory.eLpNorm f p μ := by
  sorry
