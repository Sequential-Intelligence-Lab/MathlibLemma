import Mathlib

lemma Lp.compMeasurePreserving_id {α E : Type*} {m : MeasurableSpace α}
    {p : ℝ≥0∞} {μ : Measure α} [NormedAddCommGroup E]
    (f : MeasureTheory.Lp E p μ) :
    MeasureTheory.Lp.compMeasurePreserving (E := E) (p := p) (μ := μ) (μb := μ)
      id (MeasurePreserving.id μ) f = f := by
  sorry
