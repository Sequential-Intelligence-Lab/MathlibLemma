import Mathlib

lemma condExp_norm_le_norm {α E 𝕜} [RCLike 𝕜]
    {m m₀ : MeasurableSpace α} {μ : Measure α}
    [NormedAddCommGroup E] [NormedSpace ℝ E] [CompleteSpace E]
    (f : α → E) :
    ‖μ[f|m]‖ ≤ᵐ[μ] μ[fun x ↦ ‖f x‖|m] := by
  sorry
