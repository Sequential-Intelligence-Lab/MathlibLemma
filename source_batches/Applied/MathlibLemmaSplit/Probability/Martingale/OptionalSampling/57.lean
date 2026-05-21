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
-- 6. Interactions with optional σ-algebras and processes
----------------------------------------------------------------

lemma measurable_stoppedValue_prog
    [LinearOrder ι] {ℱ : Filtration ι m} {f : ι → Ω → E}
    (hadapted : Adapted ℱ f) {τ : Ω → WithTop ι}
    (hτ : IsStoppingTime ℱ τ) :
    ProgMeasurable (fun ω => stoppedValue f τ ω) := by
  sorry
