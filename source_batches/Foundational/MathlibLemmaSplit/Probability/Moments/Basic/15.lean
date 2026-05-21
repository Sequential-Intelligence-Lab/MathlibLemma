import Mathlib


/-! ### Brainstormed lemmas about `moment` -/
lemma moment_one_prob
    {Ω : Type*} {m : MeasurableSpace Ω} {μ : Measure Ω} [ProbabilityTheory.IsProbabilityMeasure μ]
    (X : Ω → ℝ) :
    ProbabilityTheory.moment X 1 μ = μ[X] := by
  sorry
