import Mathlib

lemma condExp_unique_ae_stronglyMeasurable {α E 𝕜} [RCLike 𝕜]
    {m m₀ : MeasurableSpace α} {μ : Measure α}
    [NormedAddCommGroup E] [NormedSpace ℝ E] [CompleteSpace E]
    {f g : α → E}
    (hgm : AEStronglyMeasurable[m] g μ)
    (hgint : Integrable g μ)
    (hint : ∀ s, MeasurableSet[m] s → ∫ x in s, g x ∂μ = ∫ x in s, f x ∂μ) :
    g =ᵐ[μ] μ[f|m] := by
  sorry
