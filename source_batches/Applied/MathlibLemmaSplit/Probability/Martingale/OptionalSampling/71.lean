import Mathlib


-- Lemmas about stopping times, filtrations, and conditional expectations
-- inspired by the optional sampling theorem file, martingales, and their
-- interaction with other topics. All lemmas are stated without proofs.

variable {Ω E F ι ι' α β γ : Type*}
variable {m m1 m2 : MeasurableSpace Ω}
variable {μ ν : Measure Ω}
variable [NormedAddCommGroup E] [NormedSpace ℝ E] [CompleteSpace E]
variable [NormedAddCommGroup F] [NormedSpace ℝ F] [CompleteSpace F]
lemma hitting_time_stopping_time
    [TopologicalSpace β] [OrderClosedTopology β]
    {X : ℝ → Ω → β} {ℱ : Filtration ℝ m}
    (hX : Adapted ℱ X) (t : Set β) (ht : IsClosed t) :
    IsStoppingTime ℱ (fun ω => sInf {s : WithTop ℝ | X s ω ∈ t}) := by
  sorry
