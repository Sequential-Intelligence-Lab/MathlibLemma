import Mathlib

lemma condExp_const_smul (α E 𝕜) [RCLike 𝕜]
    {m m₀ : MeasurableSpace α} (μ : Measure α)
    [NormedAddCommGroup E] [NormedSpace ℝ E] [CompleteSpace E]
    (f : α → E) (c : ℝ) :
    μ[fun x ↦ c • f x|m] =ᵐ[μ] c • μ[f|m] := by
  sorry
