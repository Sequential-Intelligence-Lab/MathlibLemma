import Mathlib

lemma condExp_condExp_eq_condExp_sup {α E 𝕜} [RCLike 𝕜]
    {m₁ m₂ m₀ : MeasurableSpace α} {μ : Measure α}
    [NormedAddCommGroup E] [NormedSpace ℝ E] [CompleteSpace E]
    [SigmaFinite (μ.trim (sup_le_iff.mp ?_).2)]
    (f : α → E) :
    μ[μ[f|m₁]|sup m₁ m₂] =ᵐ[μ] μ[f|m₁] := by
  sorry
