import Mathlib


-- Lemmas about stopping times, filtrations, and conditional expectations
-- inspired by the optional sampling theorem file, martingales, and their
-- interaction with other topics. All lemmas are stated without proofs.

variable {Ω E F ι ι' α β γ : Type*}
variable {m m1 m2 : MeasurableSpace Ω}
variable {μ ν : Measure Ω}
variable [NormedAddCommGroup E] [NormedSpace ℝ E] [CompleteSpace E]
variable [NormedAddCommGroup F] [NormedSpace ℝ F] [CompleteSpace F]
lemma progressivelyMeasurable_stoppedValue
    [LinearOrder ι] [TopologicalSpace ι] [OrderTopology ι]
    {ℱ : Filtration ι m} {f : ι → Ω → E}
    (hp : ProgMeasurable f) {τ : Ω → WithTop ι}
    (hτ : IsStoppingTime ℱ τ) :
    ProgMeasurable (fun t ω => stoppedValue f τ ω) := by
  sorry
