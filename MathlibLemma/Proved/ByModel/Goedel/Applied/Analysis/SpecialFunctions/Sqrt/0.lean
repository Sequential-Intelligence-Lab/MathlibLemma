import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma sqrt_eq_iff_sq_eq {x y : ℝ} (hx : 0 ≤ x) (hy : 0 ≤ y) :
    √x = √y ↔ x = y := by
  have h_forward : √x = √y → x = y := by
    intro h
    have h₁ : (√x) ^ 2 = (√y) ^ 2 := by rw [h]
    have h₂ : x = y := by
      have h₃ : (√x) ^ 2 = x := by
        rw [Real.sq_sqrt] <;> linarith
      have h₄ : (√y) ^ 2 = y := by
        rw [Real.sq_sqrt] <;> linarith
      nlinarith
    exact h₂
  
  have h_backward : x = y → √x = √y := by
    intro h
    have h₁ : x = y := h
    have h₂ : √x = √y := by
      rw [h₁]
    exact h₂
  
  have h_main : √x = √y ↔ x = y := by
    constructor
    · -- Prove the forward direction: if √x = √y, then x = y
      intro h
      exact h_forward h
    · -- Prove the backward direction: if x = y, then √x = √y
      intro h
      exact h_backward h
  
  exact h_main