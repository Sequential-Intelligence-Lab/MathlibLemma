import Mathlib

lemma condExp_le_LpNorm {α 𝕜} [RCLike 𝕜]
    {m m₀ : MeasurableSpace α} {μ : Measure α}
    [NormedLinearOrderedField 𝕜] [CompleteSpace 𝕜]
    (f : α → 𝕜) :
    ∥μ[f|m]∥₊ ≤ ∥f∥₊ := by
  sorry
