import Mathlib

lemma variance_pow_two_le_expectation_fourth [IsProbabilityMeasure μ]
    {Ω : Type*} {mΩ : MeasurableSpace Ω}
    {μ : Measure Ω} {X : Ω → ℝ}
    (hX : ProbabilityTheory.MemLp X 4 μ) :
    ProbabilityTheory.variance (fun ω => X ω ^ 2) μ ≤ μ[X ^ 4] := by
  sorry
