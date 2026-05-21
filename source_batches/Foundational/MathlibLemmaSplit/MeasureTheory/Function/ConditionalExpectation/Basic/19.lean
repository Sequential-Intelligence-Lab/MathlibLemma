import Mathlib

lemma condExp_inf_le_ae {α E 𝕜} [RCLike 𝕜]
    {m₁ m₂ m₀ : MeasurableSpace α} {μ : Measure α}
    [NormedAddCommGroup E] [NormedSpace ℝ E] [CompleteSpace E]
    (f : α → E) :
    μ[μ[f|m₁]|inf m₁ m₂] =ᵐ[μ] μ[μ[f|m₂]|inf m₁ m₂] := by
  sorry
