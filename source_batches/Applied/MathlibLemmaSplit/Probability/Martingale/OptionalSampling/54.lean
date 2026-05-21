import Mathlib


-- Lemmas about stopping times, filtrations, and conditional expectations
-- inspired by the optional sampling theorem file, martingales, and their
-- interaction with other topics. All lemmas are stated without proofs.

variable {Ω E F ι ι' α β γ : Type*}
variable {m m1 m2 : MeasurableSpace Ω}
variable {μ ν : Measure Ω}
variable [NormedAddCommGroup E] [NormedSpace ℝ E] [CompleteSpace E]
variable [NormedAddCommGroup F] [NormedSpace ℝ F] [CompleteSpace F]
lemma Lp_stoppedValue
    [LinearOrder ι] {ℱ : Filtration ι m} {p : ℝ≥0∞} [hp : Fact (1 ≤ p)]
    {f : ι → Ω → E} (hf : ∀ n, Memℒp (f n) p μ)
    {τ : Ω → WithTop ι} (hτ : IsStoppingTime ℱ τ)
    (hb : ∃ N : ι, ∀ ω, τ ω ≤ N) :
    Memℒp (stoppedValue f τ) p μ := by
  sorry
