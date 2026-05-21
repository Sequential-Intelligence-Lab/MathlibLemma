import Mathlib

lemma TensorProduct.inner_tmul_left_injective
    {𝕜 E F : Type*} [IsROrC 𝕜]
    [NormedAddCommGroup E] [InnerProductSpace 𝕜 E]
    [NormedAddCommGroup F] [InnerProductSpace 𝕜 F]
    {x : E} (hx : x ≠ 0) (y y' : F) :
    (∀ z : E, inner 𝕜 (z ⊗ₜ[𝕜] y) (x ⊗ₜ[𝕜] y) =
              inner 𝕜 (z ⊗ₜ[𝕜] y') (x ⊗ₜ[𝕜] y')) →
    y = y' := by
  sorry
