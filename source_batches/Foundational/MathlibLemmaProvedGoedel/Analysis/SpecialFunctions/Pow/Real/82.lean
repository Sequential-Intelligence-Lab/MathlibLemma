import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma Real.rpow_add_sub {x : ℝ} (hx : 0 < x) (y z : ℝ) :
    x ^ (y + z) / x ^ z = x ^ y := by
  have h₁ : x ^ z > 0 := by
    apply Real.rpow_pos_of_pos hx z
  
  have h₂ : x ^ (y + z) = x ^ y * x ^ z := by
    rw [Real.rpow_add hx]
    <;> ring_nf
    <;> simp [hx]
    <;> linarith
  
  have h₃ : x ^ (y + z) / x ^ z = x ^ y := by
    rw [h₂]
    have h₄ : x ^ z ≠ 0 := by linarith
    field_simp [h₄]
    <;> ring_nf
    <;> simp [hx]
    <;> linarith
  
  rw [h₃]