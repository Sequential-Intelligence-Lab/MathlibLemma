import Mathlib

/-- The `map` of a probability measure under a constant function is the Dirac measure. -/
lemma ProbabilityMeasure.map_const
    {Ω Ω' : Type*}
    [MeasurableSpace Ω] [MeasurableSpace Ω']
    (μ : MeasureTheory.ProbabilityMeasure Ω)
    (x : Ω') :
    μ.map (aemeasurable_const x) =
      ⟨Measure.dirac x, Measure.dirac.isProbabilityMeasure⟩ := by
  sorry
