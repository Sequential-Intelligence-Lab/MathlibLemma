import Mathlib

lemma condExp_indicator_const_of_measurableSet {α E 𝕜} [RCLike 𝕜]
    {m m₀ : MeasurableSpace α} {μ : Measure α}
    [NormedAddCommGroup E] [NormedSpace ℝ E] [CompleteSpace E]
    {s : Set α} (hs : MeasurableSet[m] s) (c : E) :
    μ[s.indicator fun _ ↦ c|m] =ᵐ[μ] s.indicator fun _ ↦ c := by
  sorry
