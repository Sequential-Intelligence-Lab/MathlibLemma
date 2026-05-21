import Mathlib

lemma condExp_ite_indicator {α E 𝕜} [RCLike 𝕜]
    {m m₀ : MeasurableSpace α} {μ : Measure α}
    [NormedAddCommGroup E] [NormedSpace ℝ E] [CompleteSpace E]
    (s : Set α) (f g : α → E) :
    μ[fun x ↦ (s.indicator f x + sᶜ.indicator g x)|m] =ᵐ[μ]
      s.indicator (μ[f|m]) + sᶜ.indicator (μ[g|m]) := by
  sorry
