import Mathlib


/-! ### Brainstormed lemmas about `moment` -/
lemma centralMoment_neg
    {Ω : Type*} {m : MeasurableSpace Ω}
    {X : Ω → ℝ} {p : ℕ} {μ : Measure Ω} :
    ProbabilityTheory.centralMoment (-X) p μ =
      ProbabilityTheory.centralMoment X p μ := by
  sorry
