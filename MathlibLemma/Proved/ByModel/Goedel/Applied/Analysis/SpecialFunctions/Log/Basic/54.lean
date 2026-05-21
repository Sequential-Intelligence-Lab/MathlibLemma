import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma Real.log_eq_log_iff {x y : ℝ} (hx : 0 < x) (hy : 0 < y) :
    Real.log x = Real.log y ↔ x = y := by
  have h_forward : Real.log x = Real.log y → x = y := by
    intro h
    have h₁ : x = y := by
      -- Use the injectivity of the logarithm function on positive real numbers
      apply Real.log_injOn_pos (Set.mem_Ioi.mpr hx) (Set.mem_Ioi.mpr hy)
      -- Since the logarithms are equal, the original numbers must be equal
      linarith
    exact h₁
  
  have h_backward : x = y → Real.log x = Real.log y := by
    intro h
    rw [h]
    <;>
    simp_all
  
  have h_main : Real.log x = Real.log y ↔ x = y := by
    constructor
    · -- Prove the forward direction: if Real.log x = Real.log y, then x = y
      intro h
      exact h_forward h
    · -- Prove the backward direction: if x = y, then Real.log x = Real.log y
      intro h
      exact h_backward h
  
  exact h_main