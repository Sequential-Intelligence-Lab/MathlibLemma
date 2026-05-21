import Mathlib

/-- If a continuous function on `ℝ` has finite limits at both `+∞` and `-∞`,
then it is bounded. -/
lemma bounded_of_tendsto_atTop_atBot {f : ℝ → ℝ} {L₁ L₂ : ℝ}
    (h1 : Tendsto f atTop (𝓝 L₁))
    (h2 : Tendsto f atBot (𝓝 L₂)) :
    ∃ M, ∀ x, |f x| ≤ M := by
  sorry
