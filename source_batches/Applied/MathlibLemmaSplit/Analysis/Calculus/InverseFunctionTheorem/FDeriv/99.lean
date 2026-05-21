import Mathlib


variable {𝕜 : Type*} [NontriviallyNormedField 𝕜]
variable {E : Type*} [NormedAddCommGroup E] [NormedSpace 𝕜 E]
variable {F : Type*} [NormedAddCommGroup F] [NormedSpace 𝕜 F]
variable {G : Type*} [NormedAddCommGroup G] [NormedSpace 𝕜 G]
variable {H : Type*} [NormedAddCommGroup H] [NormedSpace 𝕜 H]

open Filter Set Topology
/-- 100. Strict differentiability in all directions implies strict differentiability as a map. -/
lemma hasStrictFDerivAt_of_hasStrictDerivAt_slices
    {f : E → F} {f' : E →L[𝕜] F} {x : E}
    (hdir : ∀ v : E, HasStrictDerivAt (fun t : 𝕜 => f (x + t • v)) (f' v) 0) :
    HasStrictFDerivAt f f' x := by
  sorry
