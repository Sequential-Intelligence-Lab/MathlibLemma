import Mathlib

lemma aeStronglyMeasurable_sqrt {α} [MeasureTheory.MeasurableSpace α]
    {μ : MeasureTheory.Measure α} {f : α → ℝ}
    (hf : MeasureTheory.AEStronglyMeasurable f μ) :
    MeasureTheory.AEStronglyMeasurable (fun x => √(f x)) μ := by
  sorry
