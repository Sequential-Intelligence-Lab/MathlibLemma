import Mathlib

lemma TensorProduct.inner_assocIsometry_eq
    {𝕜 E F G : Type*} [RCLike 𝕜]
    [NormedAddCommGroup E] [InnerProductSpace 𝕜 E]
    [NormedAddCommGroup F] [InnerProductSpace 𝕜 F]
    [NormedAddCommGroup G] [InnerProductSpace 𝕜 G]
    (x y : E ⊗[𝕜] F ⊗[𝕜] G) :
    inner 𝕜 ((TensorProduct.assocIsometry 𝕜 E F G) x)
      ((TensorProduct.assocIsometry 𝕜 E F G) y) = inner 𝕜 x y := by
  sorry
