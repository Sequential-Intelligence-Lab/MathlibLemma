import Mathlib

lemma TensorProduct.norm_tmul_ne_zero_iff
    {𝕜 E F : Type*} [IsROrC 𝕜]
    [NormedAddCommGroup E] [InnerProductSpace 𝕜 E]
    [NormedAddCommGroup F] [InnerProductSpace 𝕜 F]
    (x : E) (y : F) :
    ‖x ⊗ₜ[𝕜] y‖ ≠ 0 ↔ x ≠ 0 ∧ y ≠ 0 := by
  sorry
