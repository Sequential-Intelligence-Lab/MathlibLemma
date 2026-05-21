import Mathlib

lemma TensorProduct.norm_tmul_sq
    {𝕜 E F : Type*} [IsROrC 𝕜]
    [NormedAddCommGroup E] [InnerProductSpace 𝕜 E]
    [NormedAddCommGroup F] [InnerProductSpace 𝕜 F]
    (x : E) (y : F) :
    ‖x ⊗ₜ[𝕜] y‖^2 = ‖x‖^2 * ‖y‖^2 := by
  sorry
