import Mathlib

/-- If `f : ℝ → ℝ` is continuous and has finite limits at `±∞`, then `f` is uniformly
continuous. -/
lemma UniformContinuous_of_tendsto_atTop_atBot
    {f : ℝ → ℝ} {L₁ L₂ : ℝ}
    (h1 : Tendsto f atTop (𝓝 L₁))
    (h2 : Tendsto f atBot (𝓝 L₂)) :
    UniformContinuous f := by
  sorry
