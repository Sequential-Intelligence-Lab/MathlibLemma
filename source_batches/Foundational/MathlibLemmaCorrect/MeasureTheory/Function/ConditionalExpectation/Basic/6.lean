import Mathlib

lemma condExp_mul_indicator_of_measurableSet {α 𝕜} [RCLike 𝕜]
    {m m₀ : MeasurableSpace α} {μ : Measure α}
    [NormedLinearOrderedField 𝕜] [CompleteSpace 𝕜]
    {s : Set α} (hs : MeasurableSet[m] s) (f : α → 𝕜) :
    μ[fun x ↦ f x * s.indicator 1 x|m] =ᵐ[μ]
      fun x ↦ μ[f|m] x * s.indicator 1 x := by
  sorry
