import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma Real.mul_add_one_le_pow_two {a : ℝ} (ha : 0 ≤ a) :
    (a * 2 + 1 : ℝ) ≤ (a + 1) ^ 2 := by
  calc (a * 2 + 1) ≤ (a * 2 + 1) + a ^ 2 := le_add_of_nonneg_right (sq_nonneg a)
  _ = (a + 1) ^ 2 := by ring