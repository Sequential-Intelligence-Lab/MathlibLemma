import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma sqrt_mem_Icc (x : ℝ) (hx : 0 ≤ x) :
    √x ∈ Set.Icc 0 (max 1 x) := by
  -- We need to show that √x is in the interval [0, max 1 x].
  -- This means we need to prove two conditions: 0 ≤ √x and √x ≤ max 1 x.
  refine' ⟨_, _⟩
  -- First, prove that 0 ≤ √x.
  -- This is straightforward since the square root of a non-negative number is non-negative.
  exact Real.sqrt_nonneg x
  -- Next, prove that √x ≤ max 1 x.
  -- We consider two cases: x < 1 and x ≥ 1.
  cases' le_total 1 x with hx' hx' <;> simp_all [max_eq_right, max_eq_left, Real.sqrt_le_iff]
  -- Case 1: x < 1
  -- Here, max 1 x = 1, so we need to show √x ≤ 1.
  -- Since x < 1, taking square roots preserves the inequality: √x < √1 = 1.
  all_goals nlinarith
  -- Case 2: x ≥ 1
  -- Here, max 1 x = x, so we need to show √x ≤ x.
  -- This is true because for x ≥ 1, the square root of x is less than or equal to x.
  <;> nlinarith [Real.sq_sqrt (by linarith : 0 ≤ x), sq_nonneg (x - 1)]