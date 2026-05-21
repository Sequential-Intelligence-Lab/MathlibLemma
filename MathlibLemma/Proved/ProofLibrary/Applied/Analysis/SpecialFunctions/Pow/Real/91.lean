import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma Real.rpow_mul_rpow_inv {x : ℝ} (hx : 0 < x) (y : ℝ) :
    x ^ y * x ^ (-y) = 1 := by
  have h1 : x ^ y * x ^ (-y) = x ^ (y + -y) := by
    have h : x ^ (y + -y) = x ^ y * x ^ (-y) := by
      rw [Real.rpow_add hx]
      <;> ring_nf
    linarith
  
  have h2 : y + -y = (0 : ℝ) := by
    ring
    <;> simp [add_assoc]
    <;> linarith
  
  have h3 : x ^ (y + -y) = (1 : ℝ) := by
    rw [h2]
    -- Simplify x ^ 0 to 1 using the property of real power
    norm_num [Real.rpow_zero]
    <;>
    (try norm_num) <;>
    (try linarith)
  
  have h4 : x ^ y * x ^ (-y) = 1 := by
    rw [h1]
    rw [h3]
    <;> norm_num
  
  exact h4
