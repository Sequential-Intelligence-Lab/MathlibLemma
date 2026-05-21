import Mathlib

lemma TensorProduct.inner_real_tmul_symm
    {E F : Type*}
    [NormedAddCommGroup E] [InnerProductSpace ℝ E]
    [NormedAddCommGroup F] [InnerProductSpace ℝ F]
    (x x' : E) (y y' : F) :
    inner ℝ (x ⊗ₜ y) (x' ⊗ₜ y') =
      inner ℝ (x' ⊗ₜ y') (x ⊗ₜ y) := by
  sorry
