import Mathlib

open scoped TensorProduct

lemma TensorProduct.norm_mapIsometry_eq
    {𝕜 E F G H : Type*} [RCLike 𝕜]
    [NormedAddCommGroup E] [InnerProductSpace 𝕜 E]
    [NormedAddCommGroup F] [InnerProductSpace 𝕜 F]
    [NormedAddCommGroup G] [InnerProductSpace 𝕜 G]
    [NormedAddCommGroup H] [InnerProductSpace 𝕜 H]
    (f : E →ₗᵢ[𝕜] G) (g : F →ₗᵢ[𝕜] H) (x : E ⊗[𝕜] F) :
    ‖TensorProduct.map (f.toLinearMap) (g.toLinearMap) x‖ = ‖x‖ := by
  -- `TensorProduct.map_isometry f g` is a linear isometry whose underlying
  -- linear map is `TensorProduct.map (f.toLinearMap) (g.toLinearMap)`.
  -- Therefore its `norm_map` lemma gives exactly the desired statement.
  simpa using (TensorProduct.map_isometry f g).norm_map x
