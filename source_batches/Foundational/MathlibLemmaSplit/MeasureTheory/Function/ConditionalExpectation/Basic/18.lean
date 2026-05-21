import Mathlib

lemma condExp_sup_le {α E 𝕜} [RCLike 𝕜]
    {m₁ m₂ m₀ : MeasurableSpace α} {μ : Measure α}
    [NormedAddCommGroup E] [NormedSpace ℝ E] [CompleteSpace E]
    (f : α → E) :
    μ[f|m₁] =ᵐ[μ] μ[f|sup m₁ m₂] := by
  sorry
