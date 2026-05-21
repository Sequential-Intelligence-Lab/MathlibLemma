import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma sqrt_sup_eq (x y : ℝ) (hx : 0 ≤ x) (hy : 0 ≤ y) :
    √(max x y) = max (√x) (√y) := by
  -- Consider two cases based on the relative values of x and y.
  cases' le_total x y with h h <;>
    -- Simplify the expression using the properties of the maximum function and the square root function.
    simp_all [max_eq_left, max_eq_right, sqrt_eq_iff_mul_self_eq] <;>
    -- Use linear arithmetic to conclude the proof.
    nlinarith