import Mathlib

/-- If a finite measure is absolutely continuous with respect to a probability measure,
its normalization is also absolutely continuous. -/
lemma FiniteMeasure.absolutelyContinuous_normalize
    {Ω : Type*} [Nonempty Ω] [MeasurableSpace Ω]
    (μ : MeasureTheory.FiniteMeasure Ω)
    (ν : MeasureTheory.ProbabilityMeasure Ω)
    (h : (μ : Measure Ω) ≪ (ν : Measure Ω)) :
    (μ.normalize : Measure Ω) ≪ (ν : Measure Ω) := by
  sorry
