import Mathlib

/-- The expectation of a bounded continuous nonnegative function is Lipschitz in the measure
with respect to the total variation distance. -/
lemma ProbabilityMeasure.lipschitz_integral_testAgainstNN
    {Ω : Type*} [TopologicalSpace Ω] [MeasurableSpace Ω] [OpensMeasurableSpace Ω]
    (f : Ω →ᵇ ℝ≥0)
    (L : ℝ)
    (hL : 0 ≤ L)
    (hLip : ∀ μ ν : MeasureTheory.ProbabilityMeasure Ω,
      ‖(μ.toFiniteMeasure.testAgainstNN f : ℝ≥0) -
       (ν.toFiniteMeasure.testAgainstNN f : ℝ≥0)‖ ≤
       Real.toNNReal L *
         ((μ : Measure Ω) - (ν : Measure Ω)).real.univ) :
    LipschitzWith (Real.toNNReal L)
      (fun μ : MeasureTheory.ProbabilityMeasure Ω =>
        μ.toFiniteMeasure.testAgainstNN f) := by
  sorry
