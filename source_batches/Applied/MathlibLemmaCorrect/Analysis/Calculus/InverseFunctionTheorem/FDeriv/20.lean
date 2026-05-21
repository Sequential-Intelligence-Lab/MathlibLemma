import Mathlib


variable {𝕜 : Type*} [NontriviallyNormedField 𝕜]
variable {E : Type*} [NormedAddCommGroup E] [NormedSpace 𝕜 E]
variable {F : Type*} [NormedAddCommGroup F] [NormedSpace 𝕜 F]
variable {G : Type*} [NormedAddCommGroup G] [NormedSpace 𝕜 G]
variable {H : Type*} [NormedAddCommGroup H] [NormedSpace 𝕜 H]

open Filter Set Topology
/-- 21. Strict differentiability at a point is equivalent to strict differentiability in the subtype. -/
lemma hasStrictFDerivAt_subtype_iff
    {f : E → F} {f' : E →L[𝕜] F}
    {s : Set E} {x : E} (hx : x ∈ s) :
    HasStrictFDerivAt (fun y : s => f y)
      (f'.comp (ContinuousLinearMap.subtypeVal 𝕜 s)) ⟨x, hx⟩
      ↔ HasStrictFDerivAt f f' x := by
  sorry
