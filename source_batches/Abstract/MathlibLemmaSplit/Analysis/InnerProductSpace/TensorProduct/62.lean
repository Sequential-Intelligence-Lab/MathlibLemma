import Mathlib

lemma TensorProduct.enorm_tmul_le_mul
    {𝕜 E F : Type*} [IsROrC 𝕜]
    [NormedAddCommGroup E] [InnerProductSpace 𝕜 E]
    [NormedAddCommGroup F] [InnerProductSpace 𝕜 F]
    (x : E) (y : F) :
    ‖x ⊗ₜ[𝕜] y‖ₑ ≤ ‖x‖ₑ * ‖y‖ₑ := by
  sorry
