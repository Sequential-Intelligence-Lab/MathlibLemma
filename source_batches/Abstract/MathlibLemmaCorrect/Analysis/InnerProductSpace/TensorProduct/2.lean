import Mathlib

lemma TensorProduct.inner_tmul_tmul_real
    {E F : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]
    [NormedAddCommGroup F] [InnerProductSpace ℝ F]
    (x x' : E) (y y' : F) :
    inner ℝ (x ⊗ₜ y) (x' ⊗ₜ y') =
      inner ℝ x x' * inner ℝ y y' := by
  sorry
