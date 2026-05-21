import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma gronwallBound_sub (δ K ε x y : ℝ) :
    gronwallBound δ K ε (x - y) =
      if K = 0 then δ + ε * (x - y)
      else δ * Real.exp (K * (x - y)) +
        ε / K * (Real.exp (K * (x - y)) - 1) := by
  -- Consider the cases where K = 0 and K ≠ 0
  split_ifs with h
  -- Case 1: K = 0
  -- Simplify the expression using the given equality
  simp [gronwallBound, h, mul_zero, mul_one, sub_zero, add_zero]
  -- Case 2: K ≠ 0
  -- Simplify the expression using the given equality
  simp [gronwallBound, h, mul_zero, mul_one, sub_zero, add_zero]
  -- Further simplify the expression
  <;> simp [h]
  -- Normalize the expression using ring operations
  <;> ring
  -- Simplify using properties of real numbers
  <;> simp [Real.exp_zero]
  -- Normalize the expression again
  <;> ring