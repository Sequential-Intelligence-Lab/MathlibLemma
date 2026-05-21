import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat


-- 84. A lemma about differentiability of Bernstein polynomials in `x`
theorem differentiable_bernstein_in_x
    (n k : ℕ) :
    Differentiable ℝ fun x : ℝ =>
      (n.choose k : ℝ) * x ^ k * (1 - x) ^ (n - k) := by
  apply Differentiable.mul
  · -- Show differentiability of (fun x => (n.choose k : ℝ) * x ^ k)
    apply Differentiable.mul
    · -- (n.choose k : ℝ) is a constant
      apply differentiable_const
    · -- x ^ k is differentiable
      apply Differentiable.pow
      exact differentiable_id'
  · -- Show differentiability of (fun x => (1 - x) ^ (n - k))
    apply Differentiable.pow
    · -- Show that `fun x : ℝ => 1 - x` is differentiable
      apply Differentiable.sub
      · -- `fun x : ℝ => 1` is differentiable
        exact differentiable_const 1
      · -- `fun x : ℝ => x` is differentiable
        exact differentiable_id'