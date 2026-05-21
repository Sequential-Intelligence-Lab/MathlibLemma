import Mathlib

lemma Lp.aestronglyMeasurable_sub {α E : Type*} {m : MeasurableSpace α}
    {p : ℝ≥0∞} {μ : Measure α}
    [NormedAddCommGroup E] (f g : MeasureTheory.Lp E p μ) :
    AEStronglyMeasurable (fun x => f x - g x) μ := by
  sorry
