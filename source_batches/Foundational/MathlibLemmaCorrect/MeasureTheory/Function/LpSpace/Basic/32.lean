import Mathlib

lemma Lp.norm_indicator_le (α E : Type*) {m : MeasurableSpace α}
    {p : ℝ≥0∞} {μ : Measure α} [NormedAddCommGroup E]
    {s : Set α} (hs : MeasurableSet s) (f : MeasureTheory.Lp E p μ) :
    ‖(Lp.indicator (α := α) (E := E) (p := p) (μ := μ) hs f)‖ ≤ ‖f‖ := by
  sorry
