import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat


-- 37. Stopped process of scalar multiple.
lemma stoppedProcess_smul
  {Ω ι β : Type*} [LinearOrder ι] [Nonempty ι]
  [SMul ℝ β]
  (c : ℝ) (u : ι → Ω → β) (τ : Ω → WithTop ι) :
  MeasureTheory.stoppedProcess (fun i ω => c • u i ω) τ
    =
  fun i ω => c • MeasureTheory.stoppedProcess u τ i ω := by
  funext i ω
  simp only [MeasureTheory.stoppedProcess]
  all_goals
    simp