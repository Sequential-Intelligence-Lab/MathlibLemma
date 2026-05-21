import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma Real.log_add_lt_log_add {x y z : ℝ}
    (hx : 0 < x) (hy : 0 < y) (hz : 0 < z) (hxy : x < y) :
    Real.log (x + z) < Real.log (y + z) := by
  have h₁ : 0 < x + z := by
    linarith
  
  have h₂ : 0 < y + z := by
    linarith
  
  have h₃ : x + z < y + z := by
    linarith
  
  have h₄ : Real.log (x + z) < Real.log (y + z) := by
    apply Real.log_lt_log (by linarith)
    linarith
  
  exact h₄
