import Mathlib

lemma condExp_real_nonpos_of_nonpos {α}
    {m m₀ : MeasurableSpace α} {μ : Measure α}
    (f : α → ℝ)
    (hf : f ≤ᵐ[μ] 0) :
    μ[f|m] ≤ᵐ[μ] 0 := by
  sorry
