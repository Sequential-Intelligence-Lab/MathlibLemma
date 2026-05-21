import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma TensorProduct.inner_tmul_real_eq_dot_mul
    {E F : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]
    [NormedAddCommGroup F] [InnerProductSpace ℝ F]
    (x x' : E) (y y' : F) :
    inner ℝ (x ⊗ₜ[ℝ] y) (x' ⊗ₜ[ℝ] y') =
      (inner ℝ x x') * (inner ℝ y y') := by
  -- Use the symmetry property of the inner product to simplify the expression.
  simp [inner_smul_right, inner_smul_left, mul_comm]
  -- Use the associativity and commutativity of multiplication to further simplify.
  <;> simp_all [mul_assoc, mul_comm, mul_left_comm]
  -- Normalize the expression using ring operations to achieve the final simplified form.
  <;> ring