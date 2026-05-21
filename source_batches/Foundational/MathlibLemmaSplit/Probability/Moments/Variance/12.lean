import Mathlib

lemma variance_eq_integral_sq_sub_sq_mean [IsProbabilityMeasure (μ : Measure Ω)]
    {Ω : Type*} {mΩ : MeasurableSpace Ω} (μ : Measure Ω) {X : Ω → ℝ}
    (hX : ProbabilityTheory.MemLp X 2 μ) :
    ProbabilityTheory.variance X μ =
      μ[X ^ 2] - μ[X] ^ 2 := by
  sorry
