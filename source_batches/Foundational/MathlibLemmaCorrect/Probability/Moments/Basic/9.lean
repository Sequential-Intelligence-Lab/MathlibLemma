import Mathlib


/-! ### Brainstormed lemmas about `moment` -/
lemma moment_const_add
    {Ω : Type*} {m : MeasurableSpace Ω} {μ : Measure Ω}
    (X : Ω → ℝ) (c : ℝ) {p : ℕ} :
    ProbabilityTheory.moment (fun ω ↦ c + X ω) p μ =
      μ[fun ω ↦ (c + X ω) ^ p] := by
  sorry
