import Mathlib

lemma condExp_comp_measurableEmbedding {α β E 𝕜} [RCLike 𝕜]
    {mα m₀α : MeasurableSpace α} {mβ : MeasurableSpace β}
    {μ : Measure α}
    [NormedAddCommGroup E] [NormedSpace ℝ E] [CompleteSpace E]
    (e : β ↪ α) (he : MeasurableEmbedding e) (f : α → E) :
    μ[f ∘ e|mβ] = μ[f|m₀α] ∘ e := by
  sorry
