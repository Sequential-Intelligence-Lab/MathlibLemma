import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma sqrt_eq_iff_sq_eq_of_nonneg {x y : ℝ} (hx : 0 ≤ x) (hy : 0 ≤ y) :
    Real.sqrt x = Real.sqrt y ↔ x = y := by
  have h_forward : Real.sqrt x = Real.sqrt y → x = y := by
    intro h
    have h₁ : (Real.sqrt x) ^ 2 = (Real.sqrt y) ^ 2 := by rw [h]
    have h₂ : (Real.sqrt x) ^ 2 = x := by
      rw [Real.sq_sqrt] <;> linarith
    have h₃ : (Real.sqrt y) ^ 2 = y := by
      rw [Real.sq_sqrt] <;> linarith
    nlinarith
  
  have h_backward : x = y → Real.sqrt x = Real.sqrt y := by
    intro h
    rw [h]
    <;>
    simp_all [hx, hy]
    <;>
    linarith
  
  have h_main : Real.sqrt x = Real.sqrt y ↔ x = y := by
    constructor
    · -- Prove the forward direction: if sqrt(x) = sqrt(y), then x = y
      intro h
      exact h_forward h
    · -- Prove the backward direction: if x = y, then sqrt(x) = sqrt(y)
      intro h
      exact h_backward h
  
  exact h_main