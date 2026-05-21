import Mathlib

lemma condExp_invariance_under_neg {α}
    {m m₀ : MeasurableSpace α} {μ : Measure α}
    (f : α → ℝ) :
    μ[fun x ↦ -f x|m] =ᵐ[μ] -μ[f|m] := by
  sorry
