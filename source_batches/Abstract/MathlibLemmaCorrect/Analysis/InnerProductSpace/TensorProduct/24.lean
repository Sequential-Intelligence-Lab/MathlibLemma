import Mathlib

lemma TensorProduct.inner_tmul_left_eq_zero_iff
    {𝕜 E F : Type*} [IsROrC 𝕜]
    [NormedAddCommGroup E] [InnerProductSpace 𝕜 E]
    [NormedAddCommGroup F] [InnerProductSpace 𝕜 F]
    {x : E} {y : F} :
    (∀ z : E, inner 𝕜 (x ⊗ₜ[𝕜] y) (z ⊗ₜ[𝕜] y) = 0) ↔ x = 0 ∨ y = 0 := by
  sorry
