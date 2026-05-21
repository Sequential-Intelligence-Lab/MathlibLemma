import Mathlib

/-- A probability measure composed with a measurable isomorphism yields another probability
measure given by the pullback. -/
noncomputable def ProbabilityMeasure.comp_measurableEquiv
    {Ω Ω' : Type*} [MeasurableSpace Ω] [MeasurableSpace Ω']
    (μ : MeasureTheory.ProbabilityMeasure Ω')
    (e : Ω ≃ᵐ Ω') :
    MeasureTheory.ProbabilityMeasure Ω :=
  by
      constructor
      case val =>
        exact  MeasureTheory.Measure.map e.symm μ.toMeasure
      case property =>
        constructor
        dsimp
        rw [MeasureTheory.Measure.map_apply e.symm.measurable MeasurableSet.univ]
        simp only [Set.preimage_univ]
        exact μ.prop.measure_univ
