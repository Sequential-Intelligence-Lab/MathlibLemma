import Mathlib

lemma condExp_invariance_under_translation {α}
    {m m₀ : MeasurableSpace α} {μ : Measure α}
    (f : α → ℝ) (c : ℝ) :
    μ[fun x ↦ f x + c|m] =ᵐ[μ] μ[f|m] + μ[fun _ : α ↦ c|m] := by
  sorry
