import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma Real.rpow_eq_iff_eq_log {x y z : ℝ} (hx : 0 < x) (hy : 0 < y) :
    x ^ z = y ↔ z * Real.log x = Real.log y := by
  have h_forward : x ^ z = y → z * Real.log x = Real.log y := by
    intro h
    have h1 : Real.log (x ^ z) = Real.log y := by rw [h]
    have h2 : Real.log (x ^ z) = z * Real.log x := by
      rw [Real.log_rpow hx]
    rw [h2] at h1
    exact h1
  
  have h_backward : z * Real.log x = Real.log y → x ^ z = y := by
    intro h
    have h1 : x ^ z = Real.exp (z * Real.log x) := by
      rw [Real.rpow_def_of_pos hx]
      <;> ring_nf
    rw [h1]
    have h2 : Real.exp (z * Real.log x) = Real.exp (Real.log y) := by
      rw [h]
    rw [h2]
    have h3 : Real.exp (Real.log y) = y := by
      rw [Real.exp_log hy]
    rw [h3]
  
  have h_main : x ^ z = y ↔ z * Real.log x = Real.log y := by
    constructor
    · -- Prove the forward direction: x ^ z = y → z * Real.log x = Real.log y
      intro h
      exact h_forward h
    · -- Prove the backward direction: z * Real.log x = Real.log y → x ^ z = y
      intro h
      exact h_backward h
  
  exact h_main