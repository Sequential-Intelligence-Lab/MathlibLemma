import Mathlib


/-! ### Brainstormed lemmas about `moment` -/
lemma centralMoment_smul_left
    {Ω : Type*} {m : MeasurableSpace Ω}
    {X : Ω → ℝ} {p : ℕ} {μ : Measure Ω} (a : ℝ) :
    ProbabilityTheory.centralMoment (a • X) p μ =
      μ[fun ω ↦ (a * X ω - μ[a • X]) ^ p] := by
  sorry
