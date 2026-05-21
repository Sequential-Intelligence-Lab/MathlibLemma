import Mathlib

lemma condExp_of_integrable_eq_condExpL1 {α E 𝕜} [RCLike 𝕜]
    {m m₀ : MeasurableSpace α} (μ : Measure α)
    [NormedAddCommGroup E] [NormedSpace ℝ E] [CompleteSpace E]
    (hm : m ≤ m₀) [SigmaFinite (μ.trim hm)]
    {f : α → E} (hf : Integrable f μ) :
    μ[f|m] =ᵐ[μ] condExpL1 hm μ f := by
  sorry
