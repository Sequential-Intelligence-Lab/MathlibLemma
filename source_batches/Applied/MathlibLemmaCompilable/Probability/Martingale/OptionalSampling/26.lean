import Mathlib

-- Lemmas about stopping times, filtrations, and conditional expectations
-- inspired by the optional sampling theorem file, martingales, and their
-- interaction with other topics. All lemmas are stated without proofs.

variable {Ω E F ι ι' α β γ : Type*}
variable {m m1 m2 : MeasurableSpace Ω}
variable {μ ν : MeasureTheory.Measure Ω}
variable [NormedAddCommGroup E] [NormedSpace ℝ E] [CompleteSpace E]
variable [NormedAddCommGroup F] [NormedSpace ℝ F] [CompleteSpace F]

open MeasureTheory

lemma stoppedValue_const_index
    [LinearOrder ι] [OrderBot ι] {f : ι → Ω → E} (hf : ∀ n ω, f n ω = f ⊥ ω)
    {τ : Ω → WithTop ι} :
    MeasureTheory.stoppedValue f τ = fun ω => f ⊥ ω := by
  sorry