import Mathlib

lemma condExp_ite {α E 𝕜} [RCLike 𝕜]
    {m m₀ : MeasurableSpace α} {μ : Measure α}
    [NormedAddCommGroup E] [NormedSpace ℝ E] [CompleteSpace E]
    (s : Set α) (hs : MeasurableSet[m] s) (f g : α → E) :
    μ[fun x ↦ if x ∈ s then f x else g x|m] =ᵐ[μ]
      fun x ↦ if x ∈ s then μ[f|m] x else μ[g|m] x := by
  sorry
