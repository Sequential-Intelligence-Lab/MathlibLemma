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

lemma stoppedValue_add
    [LinearOrder ι] [Nonempty ι] [DecidableEq ι]
    {ℱ : Filtration ι m} {f g : ι → Ω → E}
    {τ : Ω → WithTop ι}
    (hτ : IsStoppingTime ℱ τ) :
    stoppedValue (fun n ω => f n ω + g n ω) τ
      = fun ω =>
          stoppedValue f τ ω +
          stoppedValue g τ ω := by
  sorry