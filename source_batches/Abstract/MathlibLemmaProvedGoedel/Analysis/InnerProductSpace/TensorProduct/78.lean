import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma TensorProduct.commIsometry_tmul
    {𝕜 E F : Type*} [RCLike 𝕜]
    [NormedAddCommGroup E] [InnerProductSpace 𝕜 E]
    [NormedAddCommGroup F] [InnerProductSpace 𝕜 F]
    (x : E) (y : F) :
    TensorProduct.commIsometry 𝕜 E F (x ⊗ₜ[𝕜] y) =
      y ⊗ₜ[𝕜] x := by
  have h : TensorProduct.commIsometry 𝕜 E F (x ⊗ₜ[𝕜] y) = y ⊗ₜ[𝕜] x := by
    rw [TensorProduct.commIsometry_apply]
    <;> simp_all [TensorProduct.tmul]
    <;> rfl
  
  apply h