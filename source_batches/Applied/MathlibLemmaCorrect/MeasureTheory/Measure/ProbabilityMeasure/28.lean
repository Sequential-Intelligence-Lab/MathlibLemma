import Mathlib

/-- The pushforward of a Dirac probability measure under a measurable function is again Dirac. -/
lemma ProbabilityMeasure.map_dirac
    {Ω Ω' : Type*} [MeasurableSpace Ω] [MeasurableSpace Ω']
    {f : Ω → Ω'} {x : Ω} (hf : AEMeasurable f (Measure.dirac x)) :
    (⟨Measure.dirac x, Measure.dirac.isProbabilityMeasure⟩
      : MeasureTheory.ProbabilityMeasure Ω).map hf
      = ⟨Measure.dirac (f x), Measure.dirac.isProbabilityMeasure⟩ := by
  sorry
