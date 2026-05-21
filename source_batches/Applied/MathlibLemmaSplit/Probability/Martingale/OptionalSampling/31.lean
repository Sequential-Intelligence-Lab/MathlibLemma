import Mathlib


-- Lemmas about stopping times, filtrations, and conditional expectations
-- inspired by the optional sampling theorem file, martingales, and their
-- interaction with other topics. All lemmas are stated without proofs.

variable {Ω E F ι ι' α β γ : Type*}
variable {m m1 m2 : MeasurableSpace Ω}
variable {μ ν : Measure Ω}
variable [NormedAddCommGroup E] [NormedSpace ℝ E] [CompleteSpace E]
variable [NormedAddCommGroup F] [NormedSpace ℝ F] [CompleteSpace F]
lemma stoppedValue_bounded_integrable
    [LinearOrder ι] {ℱ : Filtration ι m} {f : ι → Ω → E} {τ : Ω → WithTop ι}
    (hf : ∀ n, Integrable (f n) μ) (hτ : IsStoppingTime ℱ τ)
    (hbounded : ∃ N : ι, ∀ ω, τ ω ≤ N) :
    Integrable (stoppedValue f τ) μ := by
  sorry
