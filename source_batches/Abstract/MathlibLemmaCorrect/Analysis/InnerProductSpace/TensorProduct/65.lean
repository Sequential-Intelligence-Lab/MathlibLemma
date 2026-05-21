import Mathlib

lemma TensorProduct.inner_tmul_real_eq_dot_mul
    {E F : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]
    [NormedAddCommGroup F] [InnerProductSpace ℝ F]
    (x x' : E) (y y' : F) :
    inner ℝ (x ⊗ₜ y) (x' ⊗ₜ y') =
      (RealInner.inner x x') * (RealInner.inner y y') := by
  sorry
