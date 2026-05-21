import Mathlib


/-! ### Brainstormed lemmas about `moment` -/
lemma moment_two_eq_secondMoment
    {Ω : Type*} {m : MeasurableSpace Ω} {μ : Measure Ω}
    (X : Ω → ℝ) :
    ProbabilityTheory.moment X 2 μ = μ[X ^ 2] := by
  sorry
