import Mathlib


variable {𝕜 : Type*} [NontriviallyNormedField 𝕜]
variable {E : Type*} [NormedAddCommGroup E] [NormedSpace 𝕜 E]
variable {F : Type*} [NormedAddCommGroup F] [NormedSpace 𝕜 F]
variable {G : Type*} [NormedAddCommGroup G] [NormedSpace 𝕜 G]
variable {H : Type*} [NormedAddCommGroup H] [NormedSpace 𝕜 H]

open Filter Set Topology
/-- 17. Strict differentiability of scalar multiplication by strictly differentiable functions. -/
lemma HasStrictFDerivAt.smul
    {f : E → 𝕜} {g : E → F}
    {f' : E →L[𝕜] 𝕜} {g' : E →L[𝕜] F} {x : E}
    (hf : HasStrictFDerivAt f f' x)
    (hg : HasStrictFDerivAt g g' x) :
    HasStrictFDerivAt (fun y => f y • g y)
      (f'.smulRight g x + g'.smulRight (f x)) x := by
  sorry
