import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma Real.rpow_half (x : ℝ) (hx : 0 ≤ x) : x ^ (1 / 2 : ℝ) = √x := by
  have h₁ : √x = x ^ (1 / 2 : ℝ) := by
    rw [Real.sqrt_eq_rpow]
    <;>
    norm_num
    <;>
    linarith
  
  have h₂ : x ^ (1 / 2 : ℝ) = √x := by
    rw [h₁]
    <;>
    ring_nf
    <;>
    norm_num
    <;>
    linarith
  
  apply h₂
