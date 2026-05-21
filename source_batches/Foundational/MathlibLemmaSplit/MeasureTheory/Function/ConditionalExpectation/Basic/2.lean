import Mathlib

lemma condExp_eq_self_of_integrable_stronglyMeasurable {α E 𝕜} [RCLike 𝕜]
    {m m₀ : MeasurableSpace α} {μ : Measure α} [NormedAddCommGroup E] [NormedSpace ℝ E]
    [CompleteSpace E] (hm : m ≤ m₀) [SigmaFinite (μ.trim hm)]
    {f : α → E} (hf : Integrable f μ) (hfm : StronglyMeasurable[m] f) :
    μ[f|m] = f := by
  sorry
