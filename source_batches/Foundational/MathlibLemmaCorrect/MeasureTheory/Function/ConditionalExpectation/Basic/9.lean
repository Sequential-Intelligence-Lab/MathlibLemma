import Mathlib

lemma condExp_add_const (α E 𝕜) [RCLike 𝕜]
    {m m₀ : MeasurableSpace α} (μ : Measure α)
    [NormedAddCommGroup E] [NormedSpace ℝ E] [CompleteSpace E]
    (f : α → E) (c : E) :
    μ[fun x ↦ f x + c|m] =ᵐ[μ] μ[f|m] + μ[fun _ : α ↦ c|m] := by
  sorry
