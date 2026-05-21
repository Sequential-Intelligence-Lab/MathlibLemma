import Mathlib


/-! ### Brainstormed lemmas about `moment` -/
lemma moment_smul_left
    {Ω : Type*} {m : MeasurableSpace Ω} {μ : Measure Ω}
    (a : ℝ) {X : Ω → ℝ} {p : ℕ} :
    ProbabilityTheory.moment (a • X) p μ =
      μ[fun ω ↦ (a * X ω) ^ p] := by
  sorry
