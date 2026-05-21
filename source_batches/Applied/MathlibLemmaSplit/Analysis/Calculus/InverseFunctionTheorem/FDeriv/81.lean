import Mathlib


variable {𝕜 : Type*} [NontriviallyNormedField 𝕜]
variable {E : Type*} [NormedAddCommGroup E] [NormedSpace 𝕜 E]
variable {F : Type*} [NormedAddCommGroup F] [NormedSpace 𝕜 F]
variable {G : Type*} [NormedAddCommGroup G] [NormedSpace 𝕜 G]
variable {H : Type*} [NormedAddCommGroup H] [NormedSpace 𝕜 H]

open Filter Set Topology
/-- 82. If `f` is strictly differentiable with constant derivative on an open convex set, then `f`
is affine on this set. -/
lemma HasStrictFDerivAt.affineOn_of_const_deriv
    {f : E → F} {s : Set E}
    (hs : IsOpen s) (hconv : Convex 𝕜 s)
    (f' : E →L[𝕜] F)
    (hf : ∀ x ∈ s, HasStrictFDerivAt f f' x) :
    ∀ x ∈ s, ∀ y ∈ s, f (x + y) = f x + f' y := by
  sorry
