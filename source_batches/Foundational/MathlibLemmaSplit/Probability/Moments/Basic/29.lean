import Mathlib


/-! ### Brainstormed lemmas about `moment` -/
lemma centralMoment_two_nonneg
    {Ω : Type*} {m : MeasurableSpace Ω}
    {X : Ω → ℝ} {μ : Measure Ω} :
    0 ≤ ProbabilityTheory.centralMoment X 2 μ := by
  sorry
