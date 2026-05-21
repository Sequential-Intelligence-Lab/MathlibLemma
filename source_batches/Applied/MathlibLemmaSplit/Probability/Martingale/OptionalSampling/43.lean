import Mathlib


-- Lemmas about stopping times, filtrations, and conditional expectations
-- inspired by the optional sampling theorem file, martingales, and their
-- interaction with other topics. All lemmas are stated without proofs.

variable {Ω E F ι ι' α β γ : Type*}
variable {m m1 m2 : MeasurableSpace Ω}
variable {μ ν : Measure Ω}
variable [NormedAddCommGroup E] [NormedSpace ℝ E] [CompleteSpace E]
variable [NormedAddCommGroup F] [NormedSpace ℝ F] [CompleteSpace F]
lemma condexp_stoppedValue_union_stopping
    [LinearOrder ι] {ℱ : Filtration ι m} {f : ι → Ω → E}
    {τ σ : Ω → WithTop ι} (hτ : IsStoppingTime ℱ τ) (hσ : IsStoppingTime ℱ σ)
    (hmg : Martingale f ℱ μ) (hbounded : ∃ N, ∀ ω, τ ω ≤ N ∧ σ ω ≤ N) :
    μ[stoppedValue f (fun ω => max (τ ω) (σ ω)) | (hτ.min hσ).measurableSpace]
      =ᵐ[μ] μ[stoppedValue f τ | (hτ.min hσ).measurableSpace] := by
  sorry
