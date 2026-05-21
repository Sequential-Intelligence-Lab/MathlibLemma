import Mathlib

lemma Lp.aestronglyMeasurable_coe {α E : Type*} {m : MeasurableSpace α} {p : ℝ≥0∞}
    {μ : Measure α} [NormedAddCommGroup E] (f : MeasureTheory.Lp E p μ) :
    AEStronglyMeasurable (f : α → E) μ := by
  sorry
