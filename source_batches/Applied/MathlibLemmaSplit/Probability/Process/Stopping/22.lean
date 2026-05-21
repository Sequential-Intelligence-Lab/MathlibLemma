import Mathlib

-- 23. Stopped process of an increasing adapted process is again increasing in time.
lemma Adapted.stoppedProcess_mono
  {Ω ι β : Type*} {m : MeasurableSpace Ω}
  [LinearOrder ι] [Nonempty ι]
  (filt : Filtration ι m) (u : ι → Ω → β) (τ : Ω → WithTop ι)
  (hu : Adapted filt u)
  (hmono : ∀ ω, Monotone fun t => u t ω)
  (hτ : MeasureTheory.IsStoppingTime filt τ) :
  ∀ ω, Monotone fun t => MeasureTheory.stoppedProcess u τ t ω := by
  sorry
