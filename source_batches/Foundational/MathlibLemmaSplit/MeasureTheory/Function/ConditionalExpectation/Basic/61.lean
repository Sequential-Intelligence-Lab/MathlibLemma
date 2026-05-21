import Mathlib

lemma condExp_inf_eq_ae {α E}
    {m₁ m₂ m₀ : MeasurableSpace α} {μ : Measure α}
    [NormedAddCommGroup E] [NormedSpace ℝ E] [CompleteSpace E]
    (f : α → E) :
    μ[f|inf m₁ m₂] =ᵐ[μ] μ[f|inf m₂ m₁] := by
  sorry
