import Mathlib

lemma TensorProduct.inner_mapInclIsometry_eq
    {𝕜 E F : Type*} [RCLike 𝕜]
    [NormedAddCommGroup E] [InnerProductSpace 𝕜 E]
    [NormedAddCommGroup F] [InnerProductSpace 𝕜 F]
    (E' : Submodule 𝕜 E) (F' : Submodule 𝕜 F)
    (x y : E' ⊗[𝕜] F') :
    inner 𝕜 ((TensorProduct.mapInclIsometry E' F') x)
      ((TensorProduct.mapInclIsometry E' F') y) = inner 𝕜 x y := by
  sorry
