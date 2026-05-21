import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma inner_neg_right_real {E : Type*}
    [SeminormedAddCommGroup E] [InnerProductSpace ℝ E] (x y : E) :
    inner ℝ x (-y) = - inner ℝ x y := by
  -- Use the linearity property of the inner product to handle the negation.
  simp [inner_neg_right]
  -- Simplify the expression using the symmetry property of the inner product.
  <;> simp [inner_symm]
  -- Normalize the expression to achieve the final result.
  <;> ring