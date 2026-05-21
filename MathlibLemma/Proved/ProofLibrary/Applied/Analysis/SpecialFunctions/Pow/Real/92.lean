import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma Real.rpow_inv_mul_rpow' {x : ℝ} (hx : 0 < x) (y : ℝ) :
    x ^ (-y) * x ^ y = 1 := by
  have h1 : x ^ (-y) * x ^ y = x ^ (-y + y) := by
    have h1 : x ^ (-y) * x ^ y = x ^ (-y + y) := by
      rw [← Real.rpow_add hx]
      <;> ring_nf
    exact h1
  
  have h2 : x ^ (-y + y) = x ^ (0 : ℝ) := by
    have h2 : (-y + y : ℝ) = (0 : ℝ) := by
      ring
    rw [h2]
    <;>
    simp [hx]
  
  have h3 : x ^ (0 : ℝ) = 1 := by
    -- Prove that x raised to the power of 0 is 1 for any positive x.
    norm_num [Real.zero_rpow (by positivity : (x : ℝ) ≠ 0)]
  
  have h4 : x ^ (-y) * x ^ y = 1 := by
    calc
      x ^ (-y) * x ^ y = x ^ (-y + y) := by rw [h1]
      _ = x ^ (0 : ℝ) := by rw [h2]
      _ = 1 := by rw [h3]
  
  exact h4
