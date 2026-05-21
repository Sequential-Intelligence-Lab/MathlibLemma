import Mathlib

lemma TensorProduct.inner_tmul_smul_right
    {𝕜 E F : Type*} [RCLike 𝕜]
    [NormedAddCommGroup E] [InnerProductSpace 𝕜 E]
    [NormedAddCommGroup F] [InnerProductSpace 𝕜 F]
    (a : 𝕜) (x x' : E) (y y' : F) :
    inner 𝕜 (x ⊗ₜ (a • y)) (x' ⊗ₜ y') =
      a * inner 𝕜 (x ⊗ₜ y) (x' ⊗ₜ y') := by
  sorry
