import Mathlib

lemma condExp_comp_subtype_val {α β E 𝕜} [RCLike 𝕜]
    {mβ : MeasurableSpace β} {μ : Measure β}
    [NormedAddCommGroup E] [NormedSpace ℝ E] [CompleteSpace E]
    {s : Set β} {f : β → E} :
    μ[fun x ↦ f x|mβ.comap (Subtype.val : s → β)] ∘ (Subtype.val) =
      fun x : s ↦ μ[f|mβ] x := by
  sorry
