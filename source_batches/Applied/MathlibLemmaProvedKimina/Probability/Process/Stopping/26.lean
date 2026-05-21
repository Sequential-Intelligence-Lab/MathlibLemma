import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat


-- 27. Stopped process with τ = ⊤ is identically the original process.
lemma stoppedProcess_at_top
  {Ω ι β : Type*} [LinearOrder ι] [Nonempty ι]
  (u : ι → Ω → β) :
  MeasureTheory.stoppedProcess u (fun _ => (⊤ : WithTop ι)) = u := by
  funext i
  funext ω
  simp only [MeasureTheory.stoppedProcess]
  have h1 : (fun (_ : Ω) => (⊤ : WithTop ι)) ω = (⊤ : WithTop ι) := by rfl
  have h2 : (↑i : WithTop ι) ≤ (fun (_ : Ω) => (⊤ : WithTop ι)) ω := by
    rw [h1]
    exact le_top
  simp [h1, if_pos h2]