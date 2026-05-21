import Mathlib

lemma TensorProduct.inner_tmul_right_injective
    {𝕜 E F : Type*} [IsROrC 𝕜]
    [NormedAddCommGroup E] [InnerProductSpace 𝕜 E]
    [NormedAddCommGroup F] [InnerProductSpace 𝕜 F]
    {y : F} (hy : y ≠ 0) (x x' : E) :
    (∀ z : F, inner 𝕜 (x ⊗ₜ[𝕜] z) (x ⊗ₜ[𝕜] y) =
              inner 𝕜 (x' ⊗ₜ[𝕜] z) (x' ⊗ₜ[𝕜] y)) →
    x = x' := by
  sorry
