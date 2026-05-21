import Mathlib

lemma TensorProduct.inner_tmul_smul_right_conj
    {𝕜 E F : Type*} [IsROrC 𝕜]
    [NormedAddCommGroup E] [InnerProductSpace 𝕜 E]
    [NormedAddCommGroup F] [InnerProductSpace 𝕜 F]
    (a : 𝕜) (x x' : E) (y y' : F) :
    inner 𝕜 (x ⊗ₜ y) (x' ⊗ₜ (a • y')) =
      (conj a) * inner 𝕜 (x ⊗ₜ y) (x' ⊗ₜ y') := by
  sorry
