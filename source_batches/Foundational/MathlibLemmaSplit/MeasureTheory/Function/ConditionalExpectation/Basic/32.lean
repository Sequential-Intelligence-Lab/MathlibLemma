import Mathlib

lemma condExp_comp_ae_eq {α β E 𝕜} [RCLike 𝕜]
    {mα m₀α : MeasurableSpace α} {mβ : MeasurableSpace β}
    {μ : Measure α}
    [NormedAddCommGroup E] [NormedSpace ℝ E] [CompleteSpace E]
    (T₁ T₂ : α → β) (hT : T₁ =ᵐ[μ] T₂) (f : β → E) :
    μ[f ∘ T₁|m₀α] =ᵐ[μ] μ[f ∘ T₂|m₀α] := by
  sorry
