import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

-- 10. Stopping a process at the zero stopping time yields the initial value.
lemma stoppedProcess_at_zero
  {Ω β : Type*} {m : MeasurableSpace Ω}
  (u : ℕ → Ω → β) :
  MeasureTheory.stoppedProcess u (fun _ => (0 : ℕ∞)) =
    fun _ ω => u 0 ω := by
  ext n ω
  dsimp [MeasureTheory.stoppedProcess]
  have h : (0 : ℕ∞) ≤ ↑n := WithTop.coe_le_coe.mpr (Nat.zero_le n)
  rw [min_eq_right_iff.mpr h]
  rfl