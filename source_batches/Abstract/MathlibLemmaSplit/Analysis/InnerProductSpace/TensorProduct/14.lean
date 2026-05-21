import Mathlib

lemma TensorProduct.inner_lidIsometry_eq
    {𝕜 E : Type*} [RCLike 𝕜]
    [NormedAddCommGroup E] [InnerProductSpace 𝕜 E]
    (x y : 𝕜 ⊗[𝕜] E) :
    inner 𝕜 ((TensorProduct.lidIsometry 𝕜 E) x)
      ((TensorProduct.lidIsometry 𝕜 E) y) = inner 𝕜 x y := by
  sorry
