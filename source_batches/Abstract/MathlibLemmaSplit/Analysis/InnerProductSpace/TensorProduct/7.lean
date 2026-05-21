import Mathlib

lemma TensorProduct.inner_smul_tmul_left_conj
    {𝕜 E F : Type*} [RCLike 𝕜]
    [NormedAddCommGroup E] [InnerProductSpace 𝕜 E]
    [NormedAddCommGroup F] [InnerProductSpace 𝕜 F]
    (a : 𝕜) (x x' : E) (y y' : F) :
    inner 𝕜 ((a • x) ⊗ₜ y) (x' ⊗ₜ y') =
      a * inner 𝕜 (x ⊗ₜ y) (x' ⊗ₜ y') := by
  sorry
