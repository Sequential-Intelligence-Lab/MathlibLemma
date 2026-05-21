import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat


theorem Real.log_add_one_le_log_succ (n : ℕ) :
    Real.log (n + 1) ≤ Real.log (n.succ) := by
  have h : (n + 1 : ℝ) = (n.succ : ℝ) := by
    simp [Nat.cast_succ]
  rw [h]
  all_goals
    exact le_rfl