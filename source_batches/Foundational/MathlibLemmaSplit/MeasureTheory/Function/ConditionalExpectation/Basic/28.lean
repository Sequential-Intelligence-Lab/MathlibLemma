import Mathlib

lemma condExp_comp_isometry {α β E 𝕜} [RCLike 𝕜]
    {mα m₀α : MeasurableSpace α} {mβ : MeasurableSpace β}
    {μ : Measure α}
    [NormedAddCommGroup E] [NormedSpace ℝ E] [CompleteSpace E]
    (T : α ≃ᵢ β) (f : β → E) :
    μ[f ∘ T|m₀α] = μ[f|mβ] ∘ T := by
  sorry
