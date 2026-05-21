import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

namespace NNReal

lemma pow_one_right (a : ℝ≥0) : a ^ (1 : ℕ) = a := by
  have h : a ^ (1 : ℕ) = a := by
    simp [pow_one]
    <;>
    simp_all [NNReal.coe_one]
    <;>
    norm_num
    <;>
    aesop
  exact h