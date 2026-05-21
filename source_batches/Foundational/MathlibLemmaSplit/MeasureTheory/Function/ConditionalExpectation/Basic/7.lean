import Mathlib

lemma condExp_indicator_le_condExp {α 𝕜} [RCLike 𝕜]
    {m m₀ : MeasurableSpace α} {μ : Measure α}
    [NormedLinearOrderedField 𝕜] [CompleteSpace 𝕜]
    {s : Set α} (hs : MeasurableSet[m] s) (f : α → 𝕜) :
    μ[s.indicator f|m] ≤ᵐ[μ] μ[f|m] := by
  sorry
