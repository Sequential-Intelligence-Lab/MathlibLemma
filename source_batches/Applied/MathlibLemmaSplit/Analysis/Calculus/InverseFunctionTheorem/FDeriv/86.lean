import Mathlib


variable {𝕜 : Type*} [NontriviallyNormedField 𝕜]
variable {E : Type*} [NormedAddCommGroup E] [NormedSpace 𝕜 E]
variable {F : Type*} [NormedAddCommGroup F] [NormedSpace 𝕜 F]
variable {G : Type*} [NormedAddCommGroup G] [NormedSpace 𝕜 G]
variable {H : Type*} [NormedAddCommGroup H] [NormedSpace 𝕜 H]

open Filter Set Topology
/-- 87. For a strictly differentiable function with invertible derivative, the Jacobian determinant at a point
is nonzero (finite-dimensional). -/
lemma HasStrictFDerivAt.det_ne_zero
    [FiniteDimensional 𝕜 E] [FiniteDimensional 𝕜 F]
    [CompleteSpace E]
    {f : E → F} {f' : E ≃L[𝕜] F}
    {x : E}
    (hf : HasStrictFDerivAt f (f' : E →L[𝕜] F) x) :
    (LinearMap.det (f' : E →ₗ[𝕜] F)) ≠ 0 := by
  sorry
