import Mathlib

lemma TensorProduct.assocIsometry_left_commIsometry
    {𝕜 E F G H : Type*} [RCLike 𝕜]
    [NormedAddCommGroup E] [InnerProductSpace 𝕜 E]
    [NormedAddCommGroup F] [InnerProductSpace 𝕜 F]
    [NormedAddCommGroup G] [InnerProductSpace 𝕜 G]
    [NormedAddCommGroup H] [InnerProductSpace 𝕜 H] :
    (TensorProduct.assocIsometry 𝕜 E F G).trans
      (TensorProduct.commIsometry 𝕜 _ H) =
      (TensorProduct.mapIsometry (LinearIsometry.id) (TensorProduct.commIsometry 𝕜 F G)).trans
      (TensorProduct.assocIsometry 𝕜 E G F) := by
  sorry
