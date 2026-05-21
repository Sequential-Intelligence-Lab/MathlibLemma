import Mathlib

lemma condExp_mono_measurableSpace {α E}
    {m₁ m₂ m₀ : MeasurableSpace α} {μ : Measure α}
    [NormedAddCommGroup E] [NormedSpace ℝ E] [CompleteSpace E]
    (hf : Integrable (f := fun x : α ↦ (0 : E)) μ)
    (hm : m₁ ≤ m₂) (f : α → E) :
    μ[f|m₂] =ᵐ[μ] μ[μ[f|m₂]|m₁] := by
  sorry
