import Mathlib


-- Lemmas about stopping times, filtrations, and conditional expectations
-- inspired by the optional sampling theorem file, martingales, and their
-- interaction with other topics. All lemmas are stated without proofs.

variable {Ω E F ι ι' α β γ : Type*}
variable {m m1 m2 : MeasurableSpace Ω}
variable {μ ν : Measure Ω}
variable [NormedAddCommGroup E] [NormedSpace ℝ E] [CompleteSpace E]
variable [NormedAddCommGroup F] [NormedSpace ℝ F] [CompleteSpace F]
lemma optional_sampling_Lp_bound
    [LinearOrder ι] {ℱ : Filtration ι m} {p : ℝ≥0∞} [Fact (1 ≤ p)]
    {f : ι → Ω → ℝ} (hmg : Martingale f ℱ μ)
    {τ : Ω → WithTop ι} (hτ : IsStoppingTime ℱ τ)
    (hb : ∃ N : ι, ∀ ω, τ ω ≤ N) :
    ∫ ω, (|stoppedValue f τ ω|^p.toReal) ∂μ
      ≤ ∫ ω, (|f N ω|^p.toReal) ∂μ := by
  sorry
