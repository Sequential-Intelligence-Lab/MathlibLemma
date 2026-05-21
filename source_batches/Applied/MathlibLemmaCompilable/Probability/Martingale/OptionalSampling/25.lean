import Mathlib

-- Lemmas about stopping times, filtrations, and conditional expectations
-- inspired by the optional sampling theorem file, martingales, and their
-- interaction with other topics. All lemmas are stated without proofs.

open MeasureTheory

variable {Ω E F ι ι' α β γ : Type*}
variable {m m1 m2 : MeasurableSpace Ω}
variable {μ ν : Measure Ω}
variable [NormedAddCommGroup E] [NormedSpace ℝ E] [CompleteSpace E]
variable [NormedAddCommGroup F] [NormedSpace ℝ F] [CompleteSpace F]

lemma stoppedValue_mono
    [LinearOrder ι] [Nonempty ι]
    {ℱ : Filtration ι m}
    {f g : ι → Ω → ℝ} {τ : Ω → WithTop ι}
    (hτ : IsStoppingTime ℱ τ)
    (hfg : ∀ n ω, f n ω ≤ g n ω) :
    ∀ ω, stoppedValue f τ ω ≤ stoppedValue g τ ω := by
  sorry