import Mathlib

/-- The pushforward of a product probability measure is the product of pushforwards
under independent maps. -/
lemma ProbabilityMeasure.map_prod
    {Ω Ω' Θ Θ' : Type*}
    [MeasurableSpace Ω] [MeasurableSpace Ω']
    [MeasurableSpace Θ] [MeasurableSpace Θ']
    (μ : MeasureTheory.ProbabilityMeasure Ω)
    (ν : MeasureTheory.ProbabilityMeasure Θ)
    {f : Ω → Ω'} {g : Θ → Θ'}
    (hf : AEMeasurable f μ) (hg : AEMeasurable g ν) :
    ((μ.prod ν : MeasureTheory.ProbabilityMeasure (Ω × Θ)).map
      (hf.comp_measurable aemeasurable_fst)) =
    ((μ.map hf).prod (ν.map hg)) := by
  sorry
