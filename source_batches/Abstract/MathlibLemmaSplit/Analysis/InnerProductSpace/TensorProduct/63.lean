import Mathlib

lemma TensorProduct.inner_self_nonneg_real
    {E F : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]
    [NormedAddCommGroup F] [InnerProductSpace ℝ F]
    (x : E ⊗[ℝ] F) :
    0 ≤ inner ℝ x x := by
  sorry
