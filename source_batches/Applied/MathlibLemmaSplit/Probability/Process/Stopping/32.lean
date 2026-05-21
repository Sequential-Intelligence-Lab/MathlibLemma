import Mathlib

-- 33. Stopped process of a process with stationary increments has stationary increments.
lemma stoppedProcess_stationary_increments
  {Ω ι β : Type*} {m : MeasurableSpace Ω} {μ : Measure Ω}
  [LinearOrder ι] [AddGroup ι] [TopologicalSpace ι] [OrderTopology ι]
  [Nonempty ι]
  {E : Type*} [NormedAddCommGroup E]
  (u : ι → Ω → E)
  (hstat : ∀ s t, s ≤ t →
    (u t - u s) =ᵐ[μ] (u (t - s) - u 0))
  (τ : Ω → WithTop ι) :
  ∀ s t, s ≤ t →
    (MeasureTheory.stoppedProcess u τ t - MeasureTheory.stoppedProcess u τ s)
    =ᵐ[μ]
    (u (t - s) - u 0) := by
  sorry
