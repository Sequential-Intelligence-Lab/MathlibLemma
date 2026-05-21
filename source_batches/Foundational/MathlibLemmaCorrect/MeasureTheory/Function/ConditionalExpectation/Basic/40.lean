import Mathlib

lemma condExp_neg_ae_eq {α E 𝕜} [RCLike 𝕜]
    {m m₀ : MeasurableSpace α} {μ : Measure α}
    [NormedAddCommGroup E] [NormedSpace ℝ E] [CompleteSpace E]
    {f g : α → E} (h : f =ᵐ[μ] g) :
    μ[-f|m] =ᵐ[μ] μ[-g|m] := by
  sorry
