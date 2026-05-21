import Mathlib

lemma Lp.memLp_indicator (α E : Type*) {m : MeasurableSpace α} {p : ℝ≥0∞}
    {μ : Measure α} [NormedAddCommGroup E]
    {s : Set α} (hs : MeasurableSet s) (f : α → E)
    (hf : MeasureTheory.MemLp f p μ) :
    MeasureTheory.MemLp (s.indicator f) p μ := by
  sorry
