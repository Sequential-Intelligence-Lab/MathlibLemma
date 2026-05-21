import Mathlib

-- 26. For stopping times τ ≤ σ, stopped process at σ equals stopped value of stopped process at τ.
lemma stoppedProcess_stopped_again
  {Ω ι β : Type*} [LinearOrder ι] [Nonempty ι]
  (u : ι → Ω → β) (τ σ : Ω → WithTop ι)
  (hle : ∀ ω, τ ω ≤ σ ω) :
  MeasureTheory.stoppedProcess u σ =
    fun t ω => MeasureTheory.stoppedProcess (MeasureTheory.stoppedProcess u τ) σ t ω := by
  sorry
