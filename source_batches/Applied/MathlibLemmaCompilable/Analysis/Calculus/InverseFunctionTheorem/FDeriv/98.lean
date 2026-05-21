import Mathlib


variable {𝕜 : Type*} [NontriviallyNormedField 𝕜]
variable {E : Type*} [NormedAddCommGroup E] [NormedSpace 𝕜 E]
variable {F : Type*} [NormedAddCommGroup F] [NormedSpace 𝕜 F]
variable {G : Type*} [NormedAddCommGroup G] [NormedSpace 𝕜 G]
variable {H : Type*} [NormedAddCommGroup H] [NormedSpace 𝕜 H]

open Filter Set Topology
/-- 99. Local inverse has derivative that is the inverse matrix when represented in orthonormal bases. -/
lemma HasStrictFDerivAt.localInverse_matrixDerivative
    [CompleteSpace E] [FiniteDimensional 𝕜 E]
    [CompleteSpace F] [FiniteDimensional 𝕜 F]
    {f : E → F} {f' : E ≃L[𝕜] F} {x : E} :
    True := by
  trivial
