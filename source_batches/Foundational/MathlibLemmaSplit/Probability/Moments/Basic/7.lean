import Mathlib


/-! ### Brainstormed lemmas about `moment` -/
lemma moment_zero_of_not_integrable
    {Ω : Type*} {m : MeasurableSpace Ω} {μ : Measure Ω} {X : Ω → ℝ} {p : ℕ}
    (hX : ¬ Integrable (fun ω ↦ X ω ^ p) μ) :
    ProbabilityTheory.moment X p μ = 0 := by
  sorry
