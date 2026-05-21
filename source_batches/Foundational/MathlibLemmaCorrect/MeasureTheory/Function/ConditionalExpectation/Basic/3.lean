import Mathlib

lemma condExp_congr {α E 𝕜} [RCLike 𝕜] {m m₀ : MeasurableSpace α}
    {μ : Measure α} [NormedAddCommGroup E] [NormedSpace ℝ E] [CompleteSpace E]
    {f g : α → E} (hfg : f =ᵐ[μ] g) :
    μ[f|m] =ᵐ[μ] μ[g|m] := by
  sorry
