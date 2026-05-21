import Mathlib


/-! ### Brainstormed lemmas about `moment` -/
lemma moment_nonneg_of_nonneg {Ω : Type*} {m : MeasurableSpace Ω} {X : Ω → ℝ} {p : ℕ}
    {μ : Measure Ω} (hX : 0 ≤ᵐ[μ] X) (hp : Even p) :
    0 ≤ ProbabilityTheory.moment X p μ := by
  sorry
