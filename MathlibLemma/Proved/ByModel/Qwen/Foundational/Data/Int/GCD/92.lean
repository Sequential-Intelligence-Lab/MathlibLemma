import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma Int.gcd_mul_left_cancel {a b c : ℤ} (hc : c ≠ 0) :
    Int.gcd (c * a) (c * b) = (Int.natAbs c) * Int.gcd a b := by
  rw [Int.gcd, Int.natAbs_mul, Int.natAbs_mul, Nat.gcd_mul_left, ← Int.gcd]