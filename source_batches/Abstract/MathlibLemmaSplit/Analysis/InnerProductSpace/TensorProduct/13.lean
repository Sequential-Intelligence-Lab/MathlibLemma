import Mathlib

lemma TensorProduct.inner_commIsometry_eq
    {𝕜 E F : Type*} [RCLike 𝕜]
    [NormedAddCommGroup E] [InnerProductSpace 𝕜 E]
    [NormedAddCommGroup F] [InnerProductSpace 𝕜 F]
    (x y : E ⊗[𝕜] F) :
    inner 𝕜 ((TensorProduct.commIsometry 𝕜 E F) x)
      ((TensorProduct.commIsometry 𝕜 E F) y) = inner 𝕜 x y := by
  sorry
