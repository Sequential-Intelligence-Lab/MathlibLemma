import Mathlib

lemma condExp_strictMono {α}
    {m m₀ : MeasurableSpace α} {μ : Measure α}
    {f g : α → ℝ}
    (hfg : f <ᵐ[μ] g) :
    μ[f|m] ≤ᵐ[μ] μ[g|m] := by
  sorry
