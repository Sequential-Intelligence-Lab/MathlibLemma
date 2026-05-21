import Mathlib

lemma TensorProduct.inner_mul_left_tmul_scalar
    {𝕜 E F : Type*} [IsROrC 𝕜]
    [NormedAddCommGroup E] [InnerProductSpace 𝕜 E]
    [NormedAddCommGroup F] [InnerProductSpace 𝕜 F]
    (a : 𝕜) (x : E) (y : F) (z : E ⊗[𝕜] F) :
    inner 𝕜 (a • (x ⊗ₜ[𝕜] y)) z =
      a * inner 𝕜 (x ⊗ₜ[𝕜] y) z := by
  sorry
