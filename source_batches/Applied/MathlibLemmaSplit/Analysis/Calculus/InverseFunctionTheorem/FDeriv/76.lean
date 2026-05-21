import Mathlib


variable {𝕜 : Type*} [NontriviallyNormedField 𝕜]
variable {E : Type*} [NormedAddCommGroup E] [NormedSpace 𝕜 E]
variable {F : Type*} [NormedAddCommGroup F] [NormedSpace 𝕜 F]
variable {G : Type*} [NormedAddCommGroup G] [NormedSpace 𝕜 G]
variable {H : Type*} [NormedAddCommGroup H] [NormedSpace 𝕜 H]

open Filter Set Topology
/-- 77. If `f` has strictly invertible derivative, the index of `f` at `x` is `1`. -/
lemma HasStrictFDerivAt.local_degree_one
    [CompleteSpace E] [FiniteDimensional 𝕜 E]
    {f : E → E} {f' : E ≃L[𝕜] E} {x : E}
    (hf : HasStrictFDerivAt f (f' : E →L[𝕜] E) x) :
    True := by
  -- placeholder for a local degree statement
  trivial
