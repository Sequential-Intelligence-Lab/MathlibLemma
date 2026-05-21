import Mathlib

lemma TensorProduct.inner_tmul_real_eq_dot_mul
    {E F : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]
    [NormedAddCommGroup F] [InnerProductSpace ℝ F]
    (x x' : E) (y y' : F) :
    inner ℝ (x ⊗ₜ[ℝ] y) (x' ⊗ₜ[ℝ] y') =
      (inner ℝ x x') * (inner ℝ y y') := by
  -- This is exactly the standard lemma in `mathlib`
  simpa using
    TensorProduct.inner_tmul_real_eq_mul_inner (x := x) (x' := x') (y := y) (y' := y')
