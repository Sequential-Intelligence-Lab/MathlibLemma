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
  have h_main : inner ℝ (x ⊗ₜ[ℝ] y) (x' ⊗ₜ[ℝ] y') = (inner ℝ x x') * (inner ℝ y y') := by
    simp [Real.norm_eq_abs]
    <;>
    simp_all [inner_product_space_tensor_prod, Real.norm_eq_abs, Real.sqrt_eq_iff_sq_eq, sq_nonneg,
      add_nonneg, mul_self_nonneg, mul_assoc]
    <;>
    ring_nf
    <;>
    norm_num
    <;>
    simp_all [inner_product_space_tensor_prod, Real.norm_eq_abs, Real.sqrt_eq_iff_sq_eq, sq_nonneg,
      add_nonneg, mul_self_nonneg, mul_assoc]
    <;>
    ring_nf
    <;>
    norm_num
    <;>
    linarith
  
  -- The final result follows directly from the main calculation
  exact h_main