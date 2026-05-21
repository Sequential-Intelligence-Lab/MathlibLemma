import Mathlib


variable {𝕜 : Type*} [NontriviallyNormedField 𝕜]
variable {E : Type*} [NormedAddCommGroup E] [NormedSpace 𝕜 E]
variable {F : Type*} [NormedAddCommGroup F] [NormedSpace 𝕜 F]
variable {G : Type*} [NormedAddCommGroup G] [NormedSpace 𝕜 G]
variable {H : Type*} [NormedAddCommGroup H] [NormedSpace 𝕜 H]

open Filter Set Topology
/-- 20. Strict differentiability at a point is stable under restriction to an open set containing it. -/
lemma HasStrictFDerivAt.restrict_open
    {f : E → F} {f' : E →L[𝕜] F}
    {s : Set E} (hs : IsOpen s) {x : E} (hx : x ∈ s)
    (hf : HasStrictFDerivAt f f' x) :
    HasStrictFDerivAt (fun y : s => f y) (f'.comp (ContinuousLinearMap.subtypeVal 𝕜 s)) ⟨x, hx⟩ := by
  sorry
