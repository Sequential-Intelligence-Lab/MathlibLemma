import Mathlib


/-! ### Brainstormed lemmas about `moment` -/
lemma moment_neg_odd
    {Ω : Type*} {m : MeasurableSpace Ω} {μ : Measure Ω}
    {X : Ω → ℝ} {p : ℕ} (hp : Odd p) :
    ProbabilityTheory.moment (-X) p μ = - ProbabilityTheory.moment X p μ := by
  sorry
