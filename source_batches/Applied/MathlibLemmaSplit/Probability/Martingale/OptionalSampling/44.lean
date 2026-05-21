import Mathlib


-- Lemmas about stopping times, filtrations, and conditional expectations
-- inspired by the optional sampling theorem file, martingales, and their
-- interaction with other topics. All lemmas are stated without proofs.

variable {Ω E F ι ι' α β γ : Type*}
variable {m m1 m2 : MeasurableSpace Ω}
variable {μ ν : Measure Ω}
variable [NormedAddCommGroup E] [NormedSpace ℝ E] [CompleteSpace E]
variable [NormedAddCommGroup F] [NormedSpace ℝ F] [CompleteSpace F]
lemma condexp_stoppedValue_monotone_stopping
    [LinearOrder ι] {ℱ : Filtration ι m} {f : ι → Ω → ℝ}
    (hmg : Submartingale f ℱ μ)
    {τ₁ τ₂ : Ω → WithTop ι} (hτ₁ : IsStoppingTime ℱ τ₁) (hτ₂ : IsStoppingTime ℱ τ₂)
    (hle : τ₁ ≤ τ₂) (hbounded : ∃ N, ∀ ω, τ₂ ω ≤ N) :
    μ[stoppedValue f τ₁ | hτ₁.measurableSpace]
      ≤ᵐ[μ] μ[stoppedValue f τ₂ | hτ₂.measurableSpace] := by
  sorry
