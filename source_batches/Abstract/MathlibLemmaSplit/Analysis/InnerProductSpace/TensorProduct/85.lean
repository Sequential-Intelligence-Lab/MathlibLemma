import Mathlib

lemma TensorProduct.inner_mul_right_tmul_scalar
    {𝕜 E F : Type*} [IsROrC 𝕜]
    [NormedAddCommGroup E] [InnerProductSpace 𝕜 E]
    [NormedAddCommGroup F] [InnerProductSpace 𝕜 F]
    (a : 𝕜) (x : E) (y : F) (z : E ⊗[𝕜] F) :
    inner 𝕜 z (a • (x ⊗ₜ[𝕜] y)) =
      conj a * inner 𝕜 z (x ⊗ₜ[𝕜] y) := by
  sorry
