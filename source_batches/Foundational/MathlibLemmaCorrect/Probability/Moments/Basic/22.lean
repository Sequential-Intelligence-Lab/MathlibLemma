import Mathlib


/-! ### Brainstormed lemmas about `moment` -/
lemma moment_zero_power_zero
    {Ω : Type*} {m : MeasurableSpace Ω} {μ : Measure Ω}
    {X : Ω → ℝ} :
    ProbabilityTheory.moment X 0 μ = μ.real Set.univ := by
  sorry
