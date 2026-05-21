import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma Real.rpow_abs_self {x y : ℝ} (hx : 0 ≤ x) :
    |x| ^ y = x ^ y := by
  -- Consider the cases where x is positive or zero.
  rcases le_total 0 x with hx' | hx'
  -- Case 1: x is positive.
  -- Since x is positive, |x| = x, so |x|^y = x^y.
  { simp_all [abs_of_nonneg, abs_of_nonpos, le_refl] }
  -- Case 2: x is zero.
  -- Since x is zero, |x| = 0, so |x|^y = 0^y.
  -- For y > 0, 0^y = 0, so |x|^y = x^y.
  { simp_all [abs_of_nonneg, abs_of_nonpos, le_refl] }