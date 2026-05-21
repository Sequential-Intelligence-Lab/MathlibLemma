import Mathlib


variable {𝕜 : Type*} [NontriviallyNormedField 𝕜]
variable {E : Type*} [NormedAddCommGroup E] [NormedSpace 𝕜 E]
variable {F : Type*} [NormedAddCommGroup F] [NormedSpace 𝕜 F]
variable {G : Type*} [NormedAddCommGroup G] [NormedSpace 𝕜 G]
variable {H : Type*} [NormedAddCommGroup H] [NormedSpace 𝕜 H]

open Filter Set Topology
/-- 24. Strict derivative of composition with a linear isometry is the composition of operators. -/
lemma HasStrictFDerivAt.comp_isometry
    {f : F → G} {f' : F →L[𝕜] G}
    (L : E ≃ₗᵢ[𝕜] F)
    {x : E}
    (hf : HasStrictFDerivAt f f' (L x)) :
    HasStrictFDerivAt (fun y : E => f (L y)) (f'.comp L.toContinuousLinearMap) x := by
  sorry
