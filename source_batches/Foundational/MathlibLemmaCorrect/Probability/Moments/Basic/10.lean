import Mathlib


/-! ### Brainstormed lemmas about `moment` -/
lemma moment_neg
    {Ω : Type*} {m : MeasurableSpace Ω} {μ : Measure Ω}
    {X : Ω → ℝ} {p : ℕ} :
    ProbabilityTheory.moment (-X) p μ = μ[fun ω ↦ (-X ω) ^ p] := by
  sorry
