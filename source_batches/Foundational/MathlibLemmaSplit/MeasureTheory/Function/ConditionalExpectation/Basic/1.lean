import Mathlib

lemma condExp_eq_ae_of_integrable_stronglyMeasurable {α E 𝕜} [RCLike 𝕜]
    {m m₀ : MeasurableSpace α} {μ : Measure α} [NormedAddCommGroup E] [NormedSpace ℝ E]
    [CompleteSpace E] {f : α → E} (hm : m ≤ m₀)
    [SigmaFinite (μ.trim hm)] (hf : Integrable f μ)
    (hfm : AEStronglyMeasurable[m] f μ) :
    μ[f|m] =ᵐ[μ] f := by
  sorry
