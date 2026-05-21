import Mathlib

variable {𝕜 : Type*} [NontriviallyNormedField 𝕜]
variable {E : Type*} [NormedAddCommGroup E] [NormedSpace 𝕜 E]
variable {F : Type*} [NormedAddCommGroup F] [NormedSpace 𝕜 F]
variable {G : Type*} [NormedAddCommGroup G] [NormedSpace 𝕜 G]
variable {H : Type*} [NormedAddCommGroup H] [NormedSpace 𝕜 H]

open Filter Set Topology

/-- 96. If `f` has strictly invertible derivative at `x`, then it preserves dimension locally. -/
lemma HasStrictFDerivAt.local_dim_eq
    [CompleteSpace E] [CompleteSpace F]
    [FiniteDimensional 𝕜 E] [FiniteDimensional 𝕜 F]
    {f : E → F} {f' : E ≃L[𝕜] F} {x : E}
    (hf : HasStrictFDerivAt f (f' : E →L[𝕜] F) x) :
    Module.finrank 𝕜 E = Module.finrank 𝕜 F := by
  classical
  -- The equality of dimensions follows from the underlying linear equivalence.
  simpa using (f'.toLinearEquiv.finrank_eq :
    Module.finrank 𝕜 E = Module.finrank 𝕜 F)
