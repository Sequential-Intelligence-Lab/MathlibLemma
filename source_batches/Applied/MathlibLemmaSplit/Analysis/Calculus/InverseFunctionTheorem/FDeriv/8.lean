import Mathlib


variable {𝕜 : Type*} [NontriviallyNormedField 𝕜]
variable {E : Type*} [NormedAddCommGroup E] [NormedSpace 𝕜 E]
variable {F : Type*} [NormedAddCommGroup F] [NormedSpace 𝕜 F]
variable {G : Type*} [NormedAddCommGroup G] [NormedSpace 𝕜 G]
variable {H : Type*} [NormedAddCommGroup H] [NormedSpace 𝕜 H]

open Filter Set Topology
/-- 9. If `f` is strictly differentiable with derivative `f'` and
`g` is strictly differentiable with derivative `g'`, then `g ∘ f`
is strictly differentiable with derivative `g' ∘L f'`. -/
lemma HasStrictFDerivAt.comp
    {f : E → F} {g : F → G}
    {f' : E →L[𝕜] F} {g' : F →L[𝕜] G}
    {x : E}
    (hg : HasStrictFDerivAt g g' (f x))
    (hf : HasStrictFDerivAt f f' x) :
    HasStrictFDerivAt (fun y => g (f y)) (g'.comp f') x := by
  sorry
