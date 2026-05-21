import Mathlib

-- 84. Stopped process of a deterministic process is deterministic.
lemma stoppedProcess_det_process
  {Ω ι β : Type*} [LinearOrder ι] [Nonempty ι]
  (u : ι → β) (τ : Ω → WithTop ι) :
  MeasureTheory.stoppedProcess (fun i _ => u i) τ =
    fun i _ => u (min i (Classical.arbitrary ι)) := by
  sorry
