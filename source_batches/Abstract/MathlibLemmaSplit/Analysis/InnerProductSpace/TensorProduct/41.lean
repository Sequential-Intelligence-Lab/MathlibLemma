import Mathlib

lemma TensorProduct.lidIsometry_comp_rTensor_id
    {𝕜 E : Type*} [RCLike 𝕜]
    [NormedAddCommGroup E] [InnerProductSpace 𝕜 E] :
    (TensorProduct.lidIsometry 𝕜 E).toLinearIsometry.comp
      (TensorProduct.mapIsometry (LinearIsometry.id) (LinearIsometry.id)) =
      LinearIsometry.id := by
  sorry
