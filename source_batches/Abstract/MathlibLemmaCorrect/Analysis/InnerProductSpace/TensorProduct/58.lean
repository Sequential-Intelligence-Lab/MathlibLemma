import Mathlib

lemma TensorProduct.inner_tmul_self_eq_mul_norm_sq
    {𝕜 E F : Type*} [IsROrC 𝕜]
    [NormedAddCommGroup E] [InnerProductSpace 𝕜 E]
    [NormedAddCommGroup F] [InnerProductSpace 𝕜 F]
    (x : E) (y : F) :
    inner 𝕜 (x ⊗ₜ[𝕜] y) (x ⊗ₜ[𝕜] y) =
      ‖x‖^2 * ‖y‖^2 := by
  sorry
