import Mathlib

lemma TensorProduct.lidIsometry_tmul_one
    {𝕜 E : Type*} [RCLike 𝕜]
    [NormedAddCommGroup E] [InnerProductSpace 𝕜 E]
    (x : E) :
    TensorProduct.lidIsometry 𝕜 E (1 ⊗ₜ[𝕜] x) = x := by
  -- `lidIsometry` is just `lid` seen as a linear isometry,
  -- so we can change the goal to use `TensorProduct.lid`.
  change TensorProduct.lid 𝕜 E (1 ⊗ₜ[𝕜] x) = x
  -- Now use the standard formula for the left unitor on simple tensors.
  -- `TensorProduct.lid_tmul` says:
  --   TensorProduct.lid 𝕜 E (a ⊗ₜ[𝕜] x) = a • x
  -- so for `a = 1` we get `1 • x = x`.
  simpa using (TensorProduct.lid_tmul (1 : 𝕜) x)