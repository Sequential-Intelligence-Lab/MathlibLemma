import Mathlib

lemma condExp_comp_preimage {α β E 𝕜} [RCLike 𝕜]
    {mα : MeasurableSpace α} {mβ : MeasurableSpace β} {μ : Measure α}
    [NormedAddCommGroup E] [NormedSpace ℝ E] [CompleteSpace E]
    (f : β → α) (g : α → E) :
    μ[g ∘ f|mβ.comap f] = fun x ↦ μ[g|mα] (f x) := by
  sorry
