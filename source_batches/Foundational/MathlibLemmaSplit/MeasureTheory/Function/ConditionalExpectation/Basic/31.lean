import Mathlib

lemma condExp_mul_measurable_fun {α 𝕜} [RCLike 𝕜]
    {m m₀ : MeasurableSpace α} {μ : Measure α}
    [NormedLinearOrderedField 𝕜] [CompleteSpace 𝕜]
    (g : α → 𝕜) (hg : AEStronglyMeasurable[m] g μ)
    (f : α → 𝕜) :
    μ[fun x ↦ g x * f x|m] =ᵐ[μ] fun x ↦ g x * μ[f|m] x := by
  sorry
