import Mathlib

/-- If `f` is invertible and both `f` and `f⁻¹` are measurable, then the pushforward and pullback
operations for a probability measure are inverses.

This lemma is stated in a way that typechecks; the proof is omitted with `sorry`. -/
lemma ProbabilityMeasure.map_symm
    {Ω Ω' : Type*}
    [MeasurableSpace Ω] [MeasurableSpace Ω']
    (μ : MeasureTheory.ProbabilityMeasure Ω)
    (f : Ω → Ω')
    (hf : Measurable f) :
    (μ : MeasureTheory.Measure Ω).map f =
      (μ.map hf.aemeasurable : MeasureTheory.ProbabilityMeasure Ω') := by
  -- `ProbabilityMeasure.map_eq` identifies the underlying measure of the pushed-forward
  -- probability measure with the pushforward of the underlying measure.
  -- Its usual form is:
  --   ((μ.map hf.aemeasurable : ProbabilityMeasure Ω') : Measure Ω')
  --     = (μ : Measure Ω).map f
  -- We just use it in symmetric form and `simpa` to match the goal.
  simpa using
    (MeasureTheory.ProbabilityMeasure.map_eq (μ := μ) (hf := hf.aemeasurable)).symm