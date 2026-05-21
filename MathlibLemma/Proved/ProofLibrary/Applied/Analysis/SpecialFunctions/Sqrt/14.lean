import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma sqrt_eq_iff_sq_eq_abs {x y : ℝ} (hx : 0 ≤ x) :
    √x = |y| ↔ x = y ^ 2 := by
  have h_forward : √x = |y| → x = y ^ 2 := by
    intro h
    have h₁ : (√x) ^ 2 = (|y|) ^ 2 := by rw [h]
    have h₂ : (√x) ^ 2 = x := by
      rw [Real.sq_sqrt] <;> linarith
    have h₃ : (|y|) ^ 2 = y ^ 2 := by
      simp [sq_abs]
    rw [h₂] at h₁
    rw [h₃] at h₁
    linarith
  
  have h_backward : x = y ^ 2 → √x = |y| := by
    intro h
    have h₁ : √x = √(y ^ 2) := by
      rw [h]
    have h₂ : √(y ^ 2) = |y| := by
      rw [Real.sqrt_sq_eq_abs]
    rw [h₁, h₂]
  
  have h_main : √x = |y| ↔ x = y ^ 2 := by
    constructor
    · -- Prove the forward direction: √x = |y| → x = y²
      intro h
      exact h_forward h
    · -- Prove the backward direction: x = y² → √x = |y|
      intro h
      exact h_backward h
  
  exact h_main
