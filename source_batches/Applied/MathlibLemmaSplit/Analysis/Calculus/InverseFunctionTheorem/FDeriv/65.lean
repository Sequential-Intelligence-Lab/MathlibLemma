import Mathlib


variable {𝕜 : Type*} [NontriviallyNormedField 𝕜]
variable {E : Type*} [NormedAddCommGroup E] [NormedSpace 𝕜 E]
variable {F : Type*} [NormedAddCommGroup F] [NormedSpace 𝕜 F]
variable {G : Type*} [NormedAddCommGroup G] [NormedSpace 𝕜 G]
variable {H : Type*} [NormedAddCommGroup H] [NormedSpace 𝕜 H]

open Filter Set Topology
/-- 66. If `f` has strict derivative with an isometry at `x`, then `f` preserves small spheres around `x`. -/
lemma HasStrictFDerivAt.preserves_spheres
    {f : E → F} {f' : E ≃L[𝕜] F}
    (hiso : Isometry f')
    {x : E}
    (hf : HasStrictFDerivAt f (f' : E →L[𝕜] F) x) :
    ∀ᶠ r in atTop, ∀ y, dist y x = r → dist (f y) (f x) = r := by
  sorry
