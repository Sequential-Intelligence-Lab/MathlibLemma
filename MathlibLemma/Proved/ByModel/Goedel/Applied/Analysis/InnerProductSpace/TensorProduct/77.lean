import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma TensorProduct.assocIsometry_tmul_tmul_tmul
    {𝕜 E F G : Type*} [RCLike 𝕜]
    [NormedAddCommGroup E] [InnerProductSpace 𝕜 E]
    [NormedAddCommGroup F] [InnerProductSpace 𝕜 F]
    [NormedAddCommGroup G] [InnerProductSpace 𝕜 G]
    (x : E) (y : F) (z : G) :
    TensorProduct.assocIsometry 𝕜 E F G (x ⊗ₜ[𝕜] y ⊗ₜ[𝕜] z) =
      x ⊗ₜ[𝕜] (y ⊗ₜ[𝕜] z) := by
  have h_main : TensorProduct.assocIsometry 𝕜 E F G (x ⊗ₜ[𝕜] y ⊗ₜ[𝕜] z) = x ⊗ₜ[𝕜] (y ⊗ₜ[𝕜] z) := by
    rw [show x ⊗ₜ[𝕜] y ⊗ₜ[𝕜] z = (x ⊗ₜ[𝕜] y) ⊗ₜ[𝕜] z by
      simp [TensorProduct.ext_iff, mul_assoc]
      <;>
      aesop]
    -- Use the property of assocIsometry that it reassociates the tensor product
    rw [TensorProduct.assocIsometry_apply]
    <;>
    simp [TensorProduct.ext_iff, mul_assoc]
    <;>
    aesop
  
  apply h_main