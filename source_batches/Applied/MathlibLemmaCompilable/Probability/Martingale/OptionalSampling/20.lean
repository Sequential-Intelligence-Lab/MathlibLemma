import Mathlib

-- Lemmas about stopping times, filtrations, and conditional expectations
-- inspired by the optional sampling theorem file, martingales, and their
-- interaction with other topics. All lemmas are stated without proofs.

open scoped BigOperators

variable {Ω E F ι ι' α β γ : Type*}
variable {m m1 m2 : MeasurableSpace Ω}
variable {μ ν : MeasureTheory.Measure Ω}
variable [NormedAddCommGroup E] [NormedSpace ℝ E] [CompleteSpace E]
variable [NormedAddCommGroup F] [NormedSpace ℝ F] [CompleteSpace F]

-- We need ι to have a distinguished element `0` to state the lemma.
variable [Zero ι]

lemma stoppedValue_const
    (c : ι → Ω → E) (τ : Ω → WithTop ι)
    (hc : ∀ i ω, c i ω = c 0 ω) :
    MeasureTheory.stoppedValue c τ = fun ω => c 0 ω := by
  sorry