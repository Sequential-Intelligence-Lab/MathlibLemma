import Mathlib

lemma condExp_smul_measurable_fun {α E 𝕜} [RCLike 𝕜]
    {m m₀ : MeasurableSpace α} {μ : Measure α}
    [NormedSpace 𝕜 E] [NormedAddCommGroup E] [CompleteSpace E]
    (g : α → 𝕜) (hg : AEStronglyMeasurable[m] g μ)
    (f : α → E) :
    μ[fun x ↦ g x • f x|m] =ᵐ[μ] fun x ↦ g x • μ[f|m] x := by
  sorry
