import Mathlib

lemma condExp_ae_eq_of_sub_ae_eq_zero {α E 𝕜} [RCLike 𝕜]
    {m m₀ : MeasurableSpace α} {μ : Measure α} [NormedAddCommGroup E] [NormedSpace ℝ E]
    [CompleteSpace E] {f g : α → E} (hm : m ≤ m₀)
    (hfg : μ[(f - g)|m] =ᵐ[μ] 0) :
    μ[f|m] =ᵐ[μ] μ[g|m] := by
  sorry
