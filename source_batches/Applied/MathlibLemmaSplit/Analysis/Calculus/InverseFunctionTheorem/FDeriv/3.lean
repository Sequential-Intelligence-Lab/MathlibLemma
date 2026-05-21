import Mathlib


variable {𝕜 : Type*} [NontriviallyNormedField 𝕜]
variable {E : Type*} [NormedAddCommGroup E] [NormedSpace 𝕜 E]
variable {F : Type*} [NormedAddCommGroup F] [NormedSpace 𝕜 F]
variable {G : Type*} [NormedAddCommGroup G] [NormedSpace 𝕜 G]
variable {H : Type*} [NormedAddCommGroup H] [NormedSpace 𝕜 H]

open Filter Set Topology
/-- 4. Two maps with equal strict derivative and equal value at a point
coincide on a neighborhood of this point. -/
lemma HasStrictFDerivAt.eq_of_hasStrictFDerivAt_eq
    {f g : E → F} {f' : E →L[𝕜] F} {x : E}
    (hf : HasStrictFDerivAt f f' x)
    (hg : HasStrictFDerivAt g f' x)
    (hfx : f x = g x) :
    ∀ᶠ y in 𝓝 x, f y = g y := by
  sorry
