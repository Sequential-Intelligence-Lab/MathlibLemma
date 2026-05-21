import Mathlib


variable {𝕜 : Type*} [NontriviallyNormedField 𝕜]
variable {E : Type*} [NormedAddCommGroup E] [NormedSpace 𝕜 E]
variable {F : Type*} [NormedAddCommGroup F] [NormedSpace 𝕜 F]
variable {G : Type*} [NormedAddCommGroup G] [NormedSpace 𝕜 G]
variable {H : Type*} [NormedAddCommGroup H] [NormedSpace 𝕜 H]

open Filter Set Topology
/-- 69. Stability of strict differentiability under finite intersections of open sets. -/
lemma HasStrictFDerivAt.on_inter
    {f : E → F} {f' : E →L[𝕜] F}
    {s t : Set E} {x : E}
    (hs : IsOpen s) (ht : IsOpen t) (hx : x ∈ s ∩ t)
    (hf : HasStrictFDerivAt (fun y : s => f y) (f'.comp _) ⟨x, hx.1⟩)
    (hg : HasStrictFDerivAt (fun y : t => f y) (f'.comp _) ⟨x, hx.2⟩) :
    HasStrictFDerivAt f f' x := by
  sorry
