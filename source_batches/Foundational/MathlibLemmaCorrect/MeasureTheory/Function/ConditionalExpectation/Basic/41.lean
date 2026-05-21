import Mathlib

lemma condExp_sub_ae_eq {α E 𝕜} [RCLike 𝕜]
    {m m₀ : MeasurableSpace α} {μ : Measure α}
    [NormedAddCommGroup E] [NormedSpace ℝ E] [CompleteSpace E]
    {f₁ f₂ g₁ g₂ : α → E}
    (h₁ : f₁ =ᵐ[μ] g₁) (h₂ : f₂ =ᵐ[μ] g₂) :
    μ[f₁ - f₂|m] =ᵐ[μ] μ[g₁ - g₂|m] := by
  sorry
