import Mathlib

lemma condExp_pos_of_pos {α}
    {m m₀ : MeasurableSpace α} {μ : Measure α}
    (f : α → ℝ) (hf : 0 <ᵐ[μ] f) :
    0 <ᵐ[μ] μ[f|m] := by
  sorry
