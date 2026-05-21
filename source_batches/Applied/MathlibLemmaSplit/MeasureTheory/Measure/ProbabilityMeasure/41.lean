import Mathlib

/-- If `f` is almost everywhere equal to `g` under a probability measure, then their pushforward
measures coincide. -/
lemma ProbabilityMeasure.map_congr_ae
    {Ω Ω' : Type*}
    [MeasurableSpace Ω] [MeasurableSpace Ω']
    (μ : MeasureTheory.ProbabilityMeasure Ω)
    {f g : Ω → Ω'}
    (hf : AEMeasurable f μ)
    (hg : AEMeasurable g μ)
    (hfg : f =ᵐ[(μ : Measure Ω)] g) :
    μ.map hf = μ.map hg := by
  sorry
