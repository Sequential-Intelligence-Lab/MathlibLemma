import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma sqrt_div_self (x : ℝ) (hx : 0 < x) :
    √x / √x = 1 := by
  have h_sqrt_pos : 0 < Real.sqrt x := by
    apply Real.sqrt_pos_of_pos
    exact hx
  
  have h_sqrt_ne_zero : Real.sqrt x ≠ 0 := by
    intro h
    have h₁ : Real.sqrt x = 0 := h
    have h₂ : 0 < Real.sqrt x := h_sqrt_pos
    linarith
  
  have h_main : Real.sqrt x / Real.sqrt x = 1 := by
    field_simp [h_sqrt_ne_zero]
    <;>
    linarith
  
  exact h_main