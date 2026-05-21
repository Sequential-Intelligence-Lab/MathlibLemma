import Mathlib


/-! ### Brainstormed lemmas about `moment` -/
lemma centralMoment_def'
    {Ω : Type*} {m : MeasurableSpace Ω} {X : Ω → ℝ}
    {p : ℕ} {μ : Measure Ω} :
    ProbabilityTheory.centralMoment X p μ =
      μ[fun ω ↦ (X ω - μ[X]) ^ p] := by
  sorry
