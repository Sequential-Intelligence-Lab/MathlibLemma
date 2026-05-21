import Mathlib

lemma variance_equiv_of_support_eq
    {Ω : Type*} {mΩ : MeasurableSpace Ω} {μ ν : Measure Ω}
    (h : μ = ν) (X : Ω → ℝ) :
    ProbabilityTheory.variance X μ = ProbabilityTheory.variance X ν := by
  sorry
