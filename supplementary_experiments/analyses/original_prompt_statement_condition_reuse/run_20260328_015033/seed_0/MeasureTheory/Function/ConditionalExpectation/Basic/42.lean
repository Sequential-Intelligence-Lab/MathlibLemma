import Mathlib

open scoped MeasureTheory

open MeasureTheory

lemma condExp_nonneg_of_le {α} {m m₀ : MeasurableSpace α} {μ : Measure α}
    (f : α → ℝ) (hf : 0 ≤ᵐ[μ] f) :
    0 ≤ᵐ[μ] μ[f|m] := by
  sorry