import Mathlib

lemma condExp_abs_le_condExp_norm {α E}
    {m m₀ : MeasurableSpace α} {μ : Measure α}
    [NormedAddCommGroup E] [NormedSpace ℝ E] [CompleteSpace E]
    (f : α → E) :
    (fun x ↦ ‖μ[f|m] x‖) ≤ᵐ[μ] μ[fun x ↦ ‖f x‖|m] := by
  sorry
