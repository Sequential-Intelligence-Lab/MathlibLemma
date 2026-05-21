import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma Real.log_neg_of_between_zero_one {x : ℝ} (hx : 0 < x) (hx1 : x < 1) :
    Real.log x < 0 := by
  have h₁ : Real.log x < Real.log 1 := by
    apply Real.log_lt_log hx
    <;> norm_num at hx1 ⊢ <;> linarith
  
  have h₂ : Real.log 1 = (0 : ℝ) := by
    norm_num [Real.log_one]
  
  have h₃ : Real.log x < 0 := by
    linarith
  
  exact h₃