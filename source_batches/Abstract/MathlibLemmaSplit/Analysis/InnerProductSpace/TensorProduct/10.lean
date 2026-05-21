import Mathlib

lemma TensorProduct.inner_lTensor_eq
    {𝕜 E F G : Type*} [RCLike 𝕜]
    [NormedAddCommGroup E] [InnerProductSpace 𝕜 E]
    [NormedAddCommGroup F] [InnerProductSpace 𝕜 F]
    [NormedAddCommGroup G] [InnerProductSpace 𝕜 G]
    (f : F →ₗᵢ[𝕜] G) (x y : E ⊗[𝕜] F) :
    inner 𝕜 ((f.lTensor E) x) ((f.lTensor E) y) = inner 𝕜 x y := by
  sorry
