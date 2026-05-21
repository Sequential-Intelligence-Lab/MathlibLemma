import Mathlib

lemma TensorProduct.inner_conj_symm_tmul_tmul
    {𝕜 E F : Type*} [IsROrC 𝕜]
    [NormedAddCommGroup E] [InnerProductSpace 𝕜 E]
    [NormedAddCommGroup F] [InnerProductSpace 𝕜 F]
    (x x' : E) (y y' : F) :
    inner 𝕜 (x ⊗ₜ[𝕜] y) (x' ⊗ₜ[𝕜] y') =
      conj (inner 𝕜 (x' ⊗ₜ[𝕜] y') (x ⊗ₜ[𝕜] y)) := by
  sorry
