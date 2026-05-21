import Mathlib

-- 100. Stopped value at min(τ, σ) equals stopped value of stopped value.
lemma stoppedValue_min
  {Ω ι β : Type*} [Nonempty ι]
  (u : ι → Ω → β)
  (τ σ : Ω → WithTop ι) :
  MeasureTheory.stoppedValue u (fun ω => min (τ ω) (σ ω))
    =
  MeasureTheory.stoppedValue (fun i ω => MeasureTheory.stoppedValue u τ ω) σ := by
  sorry
