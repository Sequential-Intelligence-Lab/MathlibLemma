import Mathlib


-- Lemmas about stopping times, filtrations, and conditional expectations
-- inspired by the optional sampling theorem file, martingales, and their
-- interaction with other topics. All lemmas are stated without proofs.

variable {Ω E F ι ι' α β γ : Type*}
variable {m m1 m2 : MeasurableSpace Ω}
variable {μ ν : Measure Ω}
variable [NormedAddCommGroup E] [NormedSpace ℝ E] [CompleteSpace E]
variable [NormedAddCommGroup F] [NormedSpace ℝ F] [CompleteSpace F]
lemma stoppedValue_equal_expectation_supermartingale_ge
    [LinearOrder ι] {ℱ : Filtration ι m} {f : ι → Ω → ℝ}
    (hsuper : Supermartingale f ℱ μ) {τ : Ω → WithTop ι}
    (hτ : IsStoppingTime ℱ τ) (n : ι) (hbounded : ∀ ω, τ ω ≤ n) :
    ∫ ω, f 0 ω ∂μ ≥ ∫ ω, stoppedValue f τ ω ∂μ := by
  sorry
