import Mathlib

open MeasureTheory

lemma condExp_inf_eq_ae {α E} [MeasurableSpace α]
    {m₁ m₂ : MeasurableSpace α} {μ : Measure α}
    [NormedAddCommGroup E] [NormedSpace ℝ E] [CompleteSpace E]
    (f : α → E) :
    μ[f | m₁ ⊓ m₂] =ᵐ[μ] μ[f | m₂ ⊓ m₁] := by
  simpa [inf_comm] using
    (rfl : μ[f | m₁ ⊓ m₂] =ᵐ[μ] μ[f | m₁ ⊓ m₂])
