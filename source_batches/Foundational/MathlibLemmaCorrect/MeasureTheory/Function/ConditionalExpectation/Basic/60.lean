import Mathlib

lemma condExp_sup_eq_ae {α E}
    {m₁ m₂ m₀ : MeasurableSpace α} {μ : Measure α}
    [NormedAddCommGroup E] [NormedSpace ℝ E] [CompleteSpace E]
    (f : α → E) :
    μ[f|sup m₁ m₂] =ᵐ[μ] μ[f|sup m₂ m₁] := by
  sorry
