import Mathlib

lemma TensorProduct.assocIsometry_comm_triangle
    {𝕜 E F G : Type*} [RCLike 𝕜]
    [NormedAddCommGroup E] [InnerProductSpace 𝕜 E]
    [NormedAddCommGroup F] [InnerProductSpace 𝕜 F]
    [NormedAddCommGroup G] [InnerProductSpace 𝕜 G] :
    (TensorProduct.assocIsometry 𝕜 E F G).trans
      (TensorProduct.commIsometry 𝕜 E (F ⊗[𝕜] G)) =
    (TensorProduct.mapIsometry (TensorProduct.commIsometry 𝕜 E F) (LinearIsometry.id)).trans
      (TensorProduct.assocIsometry 𝕜 F E G) := by
  sorry
