import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma sqrt_pos_iff' {x : ℝ} :
    0 < √x ↔ 0 < x := by
  have h_forward : 0 < √x → 0 < x := by
    intro h
    by_contra h₁
    -- Assume x ≤ 0 and derive a contradiction
    have h₂ : x ≤ 0 := by linarith
    have h₃ : √x = 0 := by
      rw [Real.sqrt_eq_zero_of_nonpos] <;> linarith
    linarith
  
  have h_backward : 0 < x → 0 < √x := by
    intro h
    have h₁ : 0 < √x := Real.sqrt_pos.mpr h
    exact h₁
  
  have h_main : 0 < √x ↔ 0 < x := by
    constructor
    · -- Prove the forward direction: 0 < √x → 0 < x
      exact h_forward
    · -- Prove the backward direction: 0 < x → 0 < √x
      exact h_backward
  
  exact h_main