import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

variable {𝕜 : Type*} [NontriviallyNormedField 𝕜]
variable {E : Type*} [NormedAddCommGroup E] [NormedSpace 𝕜 E]
variable {G : Type*} [NormedAddCommGroup G] [NormedSpace 𝕜 G]
variable {H : Type*} [NormedAddCommGroup H] [NormedSpace 𝕜 H]

open Filter Set Topology

/-- 87. For a strictly differentiable function with invertible derivative, the Jacobian determinant at a point
is nonzero (finite-dimensional).  We restrict to the case `E = F` so that the derivative
is an endomorphism and its determinant is defined as a scalar in `𝕜`. -/
lemma HasStrictFDerivAt.det_ne_zero
    [FiniteDimensional 𝕜 E]
    [CompleteSpace E]
    {f : E → E} {f' : E ≃L[𝕜] E}
    {x : E}
    (hf : HasStrictFDerivAt f (f' : E →L[𝕜] E) x) :
    (LinearMap.det (f' : E →ₗ[𝕜] E)) ≠ (0 : 𝕜) := by
  have h_comp : (f' : E →ₗ[𝕜] E).comp (f'.symm : E →ₗ[𝕜] E) = LinearMap.id := by
    ext x
    simp [f'.apply_symm_apply]
  have h_product : LinearMap.det (f' : E →ₗ[𝕜] E) * LinearMap.det (f'.symm : E →ₗ[𝕜] E) = 1 := by
    rw [←LinearMap.det_comp, h_comp, LinearMap.det_id]
  intro h_zero
  rw [h_zero, zero_mul] at h_product
  exact one_ne_zero (h_product.symm)