import Mathlib

lemma TensorProduct.inner_mapIsometry_left
    {𝕜 E F G H : Type*} [IsROrC 𝕜]
    [NormedAddCommGroup E] [InnerProductSpace 𝕜 E]
    [NormedAddCommGroup F] [InnerProductSpace 𝕜 F]
    [NormedAddCommGroup G] [InnerProductSpace 𝕜 G]
    [NormedAddCommGroup H] [InnerProductSpace 𝕜 H]
    (f : E →ₗᵢ[𝕜] G) (g : F →ₗᵢ[𝕜] H)
    (x y : E ⊗[𝕜] F) :
    inner 𝕜 (TensorProduct.mapIsometry f g x) (TensorProduct.mapIsometry f g y) =
      inner 𝕜 x y := by
  sorry
