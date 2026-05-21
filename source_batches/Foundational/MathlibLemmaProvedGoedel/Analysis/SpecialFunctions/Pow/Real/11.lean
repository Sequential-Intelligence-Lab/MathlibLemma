import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma Real.rpow_abs (x y : ℝ) :
    |x| ^ y = (abs x) ^ y := by
  have h : abs x = |x| := by
    rfl
  
  have h_main : |x| ^ y = (abs x) ^ y := by
    rw [h]
    <;>
    simp [abs_of_nonneg, abs_of_nonpos, le_of_lt]
    <;>
    norm_num
    <;>
    linarith
  
  exact h_main