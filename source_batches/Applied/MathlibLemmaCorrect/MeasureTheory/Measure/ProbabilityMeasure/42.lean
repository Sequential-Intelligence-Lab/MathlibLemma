import Mathlib

/-- If `f` is invertible and both `f` and `f⁻¹` are measurable, then the pushforward and pullback
operations for a probability measure are inverses. -/
lemma ProbabilityMeasure.map_symm
    {Ω Ω' : Type*}
    [MeasurableSpace Ω] [MeasurableSpace Ω']
    (μ : MeasureTheory.ProbabilityMeasure Ω)
    (f : Ω ≃ Ω')
    (hf : Measurable f) (hf' : Measurable f.symm) :
    μ.map (hf.aemeasurable) =
      ⟨(μ : Measure Ω).map f, (μ : Measure Ω).isProbabilityMeasure_map hf.aemeasurable⟩ := by
  sorry
