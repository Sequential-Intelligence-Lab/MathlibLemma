import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma gronwallBound_add_x (δ K ε x y : ℝ) :
    gronwallBound δ K ε (x + y) =
      if K = 0 then δ + ε * (x + y)
      else δ * Real.exp (K * (x + y)) +
        ε / K * (Real.exp (K * (x + y)) - 1) := by
  -- Simplify the expression using the definition of gronwallBound and properties of addition.
  simp [gronwallBound, add_mul, mul_add, mul_comm, mul_left_comm, mul_assoc]
  -- Consider the cases where K is zero or not.
  <;> split_ifs <;> ring
  -- Simplify the expression using algebraic properties.
  <;> simp [exp_add]
  -- Further simplify the expression using algebraic properties.
  <;> ring
  -- Simplify the expression using properties of addition.
  <;> simp [add_assoc]
  -- Final simplification using algebraic properties.
  <;> ring