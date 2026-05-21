import Mathlib


-- Lemmas about stopping times, filtrations, and conditional expectations
-- inspired by the optional sampling theorem file, martingales, and their
-- interaction with other topics. All lemmas are stated without proofs.

variable {Ω E F ι ι' α β γ : Type*}
variable {m m1 m2 : MeasurableSpace Ω}
variable {μ ν : Measure Ω}
variable [NormedAddCommGroup E] [NormedSpace ℝ E] [CompleteSpace E]
variable [NormedAddCommGroup F] [NormedSpace ℝ F] [CompleteSpace F]
----------------------------------------------------------------
-- 4. Optional sampling and variants
----------------------------------------------------------------

lemma stoppedValue_min_eq_condexp_submartingale
    [LinearOrder ι] {ℱ : Filtration ι m} {f : ι → Ω → ℝ}
    (hsubmg : Submartingale f ℱ μ)
    {τ σ : Ω → WithTop ι} (hτ : IsStoppingTime ℱ τ)
    (hσ : IsStoppingTime ℱ σ) (n : ι) (hbounded : ∀ ω, τ ω ≤ n ∧ σ ω ≤ n) :
    μ[stoppedValue f (fun ω => min (τ ω) (σ ω)) | hσ.measurableSpace]
      ≤ᵐ[μ] μ[stoppedValue f τ | hσ.measurableSpace] := by
  sorry
