import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma Real.log_natCast_succ (n : ℕ) :
    Real.log (Nat.succ n) = Real.log (n + 1) := by
  -- Simplify the left-hand side by substituting the definition of the successor function.
  simp [Nat.succ_eq_add_one]
  -- The simplification shows that the left-hand side is already in the form of the right-hand side,
  -- thus proving the equality.
  <;> rfl