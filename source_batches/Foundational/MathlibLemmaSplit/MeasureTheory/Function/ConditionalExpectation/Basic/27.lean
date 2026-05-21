import Mathlib

lemma condExp_map_measure {α β E 𝕜} [RCLike 𝕜]
    {mα m₀α : MeasurableSpace α} {mβ : MeasurableSpace β}
    {μ : Measure α}
    [NormedAddCommGroup E] [NormedSpace ℝ E] [CompleteSpace E]
    (T : α → β) (f : β → E) :
    (Measure.map T μ)[f|mβ] ∘ T = μ[f ∘ T|m₀α] := by
  sorry
