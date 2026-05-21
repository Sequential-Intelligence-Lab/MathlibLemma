import Mathlib


/-! ### Brainstormed lemmas about `moment` -/
lemma cgf_neg'
    {Ω : Type*} {m : MeasurableSpace Ω}
    {μ : Measure Ω} {X : Ω → ℝ} :
    ProbabilityTheory.cgf (-X) μ =
      fun t ↦ ProbabilityTheory.cgf X μ (-t) := by
  sorry
