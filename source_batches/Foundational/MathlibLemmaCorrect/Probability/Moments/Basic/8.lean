import Mathlib


/-! ### Brainstormed lemmas about `moment` -/
lemma moment_add_const
    {Ω : Type*} {m : MeasurableSpace Ω} {μ : Measure Ω}
    (X : Ω → ℝ) (c : ℝ) {p : ℕ} :
    ProbabilityTheory.moment (fun ω ↦ X ω + c) p μ =
      μ[fun ω ↦ (X ω + c) ^ p] := by
  -- essentially restates the definition but in a convenient form
  sorry
