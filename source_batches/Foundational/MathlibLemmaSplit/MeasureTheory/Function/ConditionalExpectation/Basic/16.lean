import Mathlib

lemma condExp_condExp_idem {α E 𝕜} [RCLike 𝕜]
    {m m₀ : MeasurableSpace α} {μ : Measure α}
    [NormedAddCommGroup E] [NormedSpace ℝ E] [CompleteSpace E]
    [SigmaFinite (μ.trim (le_of_eq rfl))] (f : α → E) :
    μ[μ[f|m]|m] =ᵐ[μ] μ[f|m] := by
  sorry
