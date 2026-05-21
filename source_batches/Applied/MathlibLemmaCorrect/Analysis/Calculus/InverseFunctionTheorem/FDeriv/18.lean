import Mathlib


variable {𝕜 : Type*} [NontriviallyNormedField 𝕜]
variable {E : Type*} [NormedAddCommGroup E] [NormedSpace 𝕜 E]
variable {F : Type*} [NormedAddCommGroup F] [NormedSpace 𝕜 F]
variable {G : Type*} [NormedAddCommGroup G] [NormedSpace 𝕜 G]
variable {H : Type*} [NormedAddCommGroup H] [NormedSpace 𝕜 H]

open Filter Set Topology
/-- 19. Strict derivative of a constant function is zero. -/
lemma hasStrictFDerivAt_const
    (c : F) (x : E) :
    HasStrictFDerivAt (fun _ : E => c) (0 : E →L[𝕜] F) x := by
  sorry
