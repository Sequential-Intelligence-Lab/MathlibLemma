import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma Real.log_add_one_le_log_succ (n : ℕ) :
    Real.log (n + 1) ≤ Real.log (n.succ) := by
  -- Simplify the goal using the fact that n.succ = n + 1
  simp [Nat.succ_eq_add_one]
  -- Use the reflexive property of inequality to conclude the proof
  <;> linarith