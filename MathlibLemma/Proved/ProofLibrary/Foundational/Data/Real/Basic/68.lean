import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma Real.cauchy_sgn (x : ℝ) :
    (Real.sign x : ℝ) = Real.sign x := by
  have h : (Real.sign x : ℝ) = Real.sign x := by
    norm_cast
    <;> simp_all [Real.sign]
    <;>
    (try cases' lt_trichotomy x 0 with h h <;>
      cases' h with h h <;>
      simp_all [Real.sign, h]) <;>
    norm_num <;>
    linarith
  
  exact h
