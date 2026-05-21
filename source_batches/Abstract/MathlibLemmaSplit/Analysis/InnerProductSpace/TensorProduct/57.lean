import Mathlib

lemma TensorProduct.inner_tmul_eq_mul_inner_complex
    {E F : Type*} [NormedAddCommGroup E] [InnerProductSpace ℂ E]
    [NormedAddCommGroup F] [InnerProductSpace ℂ F]
    (x x' : E) (y y' : F) :
    inner ℂ (x ⊗ₜ y) (x' ⊗ₜ y') =
      inner ℂ x x' * inner ℂ y y' := by
  sorry
