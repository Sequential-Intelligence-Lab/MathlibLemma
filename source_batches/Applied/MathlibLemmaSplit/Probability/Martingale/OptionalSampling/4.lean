import Mathlib


-- Lemmas about stopping times, filtrations, and conditional expectations
-- inspired by the optional sampling theorem file, martingales, and their
-- interaction with other topics. All lemmas are stated without proofs.

variable {Ω E F ι ι' α β γ : Type*}
variable {m m1 m2 : MeasurableSpace Ω}
variable {μ ν : Measure Ω}
variable [NormedAddCommGroup E] [NormedSpace ℝ E] [CompleteSpace E]
variable [NormedAddCommGroup F] [NormedSpace ℝ F] [CompleteSpace F]
lemma IsStoppingTime.sSup
    [CompleteLattice ι] {ℱ : Filtration ι m} (S : Set (Ω → WithTop ι))
    (hS : ∀ τ ∈ S, IsStoppingTime ℱ τ) :
    IsStoppingTime ℱ (fun ω => sSup (fun τ => if h : τ ∈ S then τ ω else ⊥)) := by
  sorry
