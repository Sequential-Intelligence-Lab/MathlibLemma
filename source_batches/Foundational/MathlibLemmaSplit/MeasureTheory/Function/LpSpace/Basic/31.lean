import Mathlib

lemma Lp.indicator (α E : Type*) {m : MeasurableSpace α} {p : ℝ≥0∞}
    {μ : Measure α} [NormedAddCommGroup E]
    {s : Set α} (hs : MeasurableSet s) (f : MeasureTheory.Lp E p μ) :
    MeasureTheory.Lp E p μ :=
  by
  sorry
