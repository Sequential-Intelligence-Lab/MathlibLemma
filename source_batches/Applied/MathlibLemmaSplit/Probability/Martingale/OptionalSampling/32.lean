import Mathlib


-- Lemmas about stopping times, filtrations, and conditional expectations
-- inspired by the optional sampling theorem file, martingales, and their
-- interaction with other topics. All lemmas are stated without proofs.

variable {Ω E F ι ι' α β γ : Type*}
variable {m m1 m2 : MeasurableSpace Ω}
variable {μ ν : Measure Ω}
variable [NormedAddCommGroup E] [NormedSpace ℝ E] [CompleteSpace E]
variable [NormedAddCommGroup F] [NormedSpace ℝ F] [CompleteSpace F]
lemma stoppedValue_ae_eq_of_le
    [LinearOrder ι] {ℱ : Filtration ι m} {f : ι → Ω → E} {τ σ : Ω → WithTop ι}
    (hτ : IsStoppingTime ℱ τ) (hσ : IsStoppingTime ℱ σ)
    (hle : σ ≤ τ) (h_bdd : ∃ N, ∀ ω, τ ω ≤ N)
    (h : ∀ n, n ≤ Classical.choose h_bdd → f n =ᵐ[μ] 0) :
    stoppedValue f σ =ᵐ[μ] 0 := by
  sorry
