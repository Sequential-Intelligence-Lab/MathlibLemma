import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat


open Real

lemma cauchy_max (x y : ℝ) :
    Real.cauchy (max x y) = if h : x ≤ y then Real.cauchy y else Real.cauchy x := by
  split_ifs with h
  · -- Case where x ≤ y
    have h1 : max x y = y := by apply max_eq_right; linarith
    rw [h1]
  · -- Case where x > y
    have h1 : max x y = x := by apply max_eq_left; linarith
    rw [h1]