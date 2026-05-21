import Mathlib


variable {𝕜 : Type*} [NontriviallyNormedField 𝕜]
variable {E : Type*} [NormedAddCommGroup E] [NormedSpace 𝕜 E]
variable {F : Type*} [NormedAddCommGroup F] [NormedSpace 𝕜 F]
variable {G : Type*} [NormedAddCommGroup G] [NormedSpace 𝕜 G]
variable {H : Type*} [NormedAddCommGroup H] [NormedSpace 𝕜 H]

open Filter Set Topology
/-- 16. Strict differentiability of subtraction of two strictly differentiable functions. -/
lemma HasStrictFDerivAt.sub
    {f g : E → F} {f' g' : E →L[𝕜] F} {x : E}
    (hf : HasStrictFDerivAt f f' x)
    (hg : HasStrictFDerivAt g g' x) :
    HasStrictFDerivAt (fun y => f y - g y) (f' - g') x := by
  sorry
