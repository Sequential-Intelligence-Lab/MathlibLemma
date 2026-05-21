import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma Real.mul_add_one_le_pow_two {a : ℝ} (ha : 0 ≤ a) :
    (a * 2 + 1 : ℝ) ≤ (a + 1) ^ 2 := by
  -- Expand the quadratic expression (a + 1)^2
  rw [sq]
  -- Simplify the inequality by rearranging terms
  ring_nf
  -- Use the fact that the square of any real number is non-negative
  have h₀ : 0 ≤ a ^ 2 := sq_nonneg a
  -- Use linear arithmetic to conclude the proof
  linarith