import Mathlib

lemma TensorProduct.inner_rTensor_eq
    {𝕜 E F G : Type*} [RCLike 𝕜]
    [NormedAddCommGroup E] [InnerProductSpace 𝕜 E]
    [NormedAddCommGroup F] [InnerProductSpace 𝕜 F]
    [NormedAddCommGroup G] [InnerProductSpace 𝕜 G]
    (f : E →ₗᵢ[𝕜] G) (x y : E ⊗[𝕜] F) :
    inner 𝕜 ((f.rTensor F) x) ((f.rTensor F) y) = inner 𝕜 x y := by
  sorry
