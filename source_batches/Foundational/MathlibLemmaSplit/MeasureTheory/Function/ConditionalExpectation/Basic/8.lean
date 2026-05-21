import Mathlib

lemma condExp_le_condExp_indicator_compl {α 𝕜} [RCLike 𝕜]
    {m m₀ : MeasurableSpace α} {μ : Measure α}
    [NormedLinearOrderedField 𝕜] [CompleteSpace 𝕜]
    {s : Set α} (hs : MeasurableSet[m] s) (f : α → 𝕜) :
    μ[f|m] ≤ᵐ[μ] μ[sᶜ.indicator f|m] + μ[s.indicator f|m] := by
  sorry
