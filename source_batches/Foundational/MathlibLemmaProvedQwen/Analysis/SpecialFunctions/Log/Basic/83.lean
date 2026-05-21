import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma Real.log_npow (x : ℝ) (n : ℕ) :
    Real.log (Nat.iterate (fun y => y * x) n 1) =
      Real.log (x ^ n) := by
  congr 1
  induction n with
  | zero => simp [Nat.iterate]
  | succ n ih =>
      simp [Nat.iterate, ih]
      ring