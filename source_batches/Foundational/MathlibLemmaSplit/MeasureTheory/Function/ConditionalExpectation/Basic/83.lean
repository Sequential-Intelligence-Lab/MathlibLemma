import Mathlib

lemma condExp_mono_on_nonneg {α}
    {m m₀ : MeasurableSpace α} {μ : Measure α}
    {f g : α → ℝ}
    (hf : 0 ≤ᵐ[μ] f) (hfg : f ≤ᵐ[μ] g) :
    μ[f|m] ≤ᵐ[μ] μ[g|m] := by
  sorry
