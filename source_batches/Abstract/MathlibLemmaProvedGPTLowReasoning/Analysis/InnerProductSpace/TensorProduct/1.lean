import Mathlib

lemma TensorProduct.inner_tmul_right
    {𝕜 E F : Type*} [RCLike 𝕜]
    [NormedAddCommGroup E] [InnerProductSpace 𝕜 E]
    [NormedAddCommGroup F] [InnerProductSpace 𝕜 F]
    (x : E) (y y' : F) :
    inner 𝕜 (x ⊗ₜ[𝕜] y) (x ⊗ₜ[𝕜] y') = ‖x‖^2 * inner 𝕜 y y' := by
  -- Use the standard tensor-product inner-product lemma and rewrite ⟪x, x⟫ as ‖x‖²
  simpa [inner_self_eq_norm_sq_to_K] using
    (TensorProduct.inner_tmul_tmul (𝕜 := 𝕜) (x := x) (x' := x) (y := y) (y' := y'))