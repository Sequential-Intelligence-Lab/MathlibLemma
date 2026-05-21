import Mathlib

/-- If `μ` is a probability measure, the normalization of its associated finite measure is `μ`
itself. -/
lemma ProbabilityMeasure.toFiniteMeasure_normalize_eq
    {Ω : Type*} [MeasurableSpace Ω] [Ne : Nonempty Ω]
    (μ : MeasureTheory.ProbabilityMeasure Ω) :
    μ.toFiniteMeasure.normalize = μ := by
  -- Two probability measures are equal if they agree on all measurable sets.
  ext s hs
  -- On measurable sets, normalization leaves a probability measure unchanged
  -- since the total mass is already 1.
  simp [MeasureTheory.FiniteMeasure.normalize, hs]
