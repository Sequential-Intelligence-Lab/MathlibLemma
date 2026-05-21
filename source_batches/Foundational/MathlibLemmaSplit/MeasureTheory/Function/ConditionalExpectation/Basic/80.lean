import Mathlib

lemma condExp_norm_le_condExp_abs {α}
    {m m₀ : MeasurableSpace α} {μ : Measure α}
    (f : α → ℝ) :
    (fun x ↦ |μ[f|m] x|) ≤ᵐ[μ] μ[fun x ↦ |f x||m] := by
  sorry
