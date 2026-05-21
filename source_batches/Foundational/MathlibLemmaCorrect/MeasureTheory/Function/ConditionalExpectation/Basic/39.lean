import Mathlib

lemma condExp_smul_ae_eq {α E 𝕜} [RCLike 𝕜]
    {m m₀ : MeasurableSpace α} {μ : Measure α}
    [NormedSpace ℝ E] [NormedAddCommGroup E] [CompleteSpace E]
    {f g : α → E} (c : ℝ) (h : f =ᵐ[μ] g) :
    μ[c • f|m] =ᵐ[μ] μ[c • g|m] := by
  sorry
