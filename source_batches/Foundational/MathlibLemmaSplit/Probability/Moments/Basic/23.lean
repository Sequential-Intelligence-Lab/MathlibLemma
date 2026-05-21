import Mathlib


/-! ### Brainstormed lemmas about `moment` -/
lemma moment_succ
    {Ω : Type*} {m : MeasurableSpace Ω} {μ : Measure Ω}
    (X : Ω → ℝ) (p : ℕ) :
    ProbabilityTheory.moment X (p.succ) μ = μ[fun ω ↦ X ω ^ (p.succ)] := by
  sorry
