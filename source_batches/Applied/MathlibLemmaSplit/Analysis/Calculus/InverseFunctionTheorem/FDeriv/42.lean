import Mathlib


variable {𝕜 : Type*} [NontriviallyNormedField 𝕜]
variable {E : Type*} [NormedAddCommGroup E] [NormedSpace 𝕜 E]
variable {F : Type*} [NormedAddCommGroup F] [NormedSpace 𝕜 F]
variable {G : Type*} [NormedAddCommGroup G] [NormedSpace 𝕜 G]
variable {H : Type*} [NormedAddCommGroup H] [NormedSpace 𝕜 H]

open Filter Set Topology
/-- 43. Under strict derivative with an isometry, the inverse is an isometry locally. -/
lemma HasStrictFDerivAt.localInverse_isometry_nhds
    [CompleteSpace E]
    {f : E → F} {f' : E ≃L[𝕜] F}
    (hiso : Isometry f')
    {x : E}
    (hf : HasStrictFDerivAt f (f' : E →L[𝕜] F) x) :
    ∃ s ∈ 𝓝 (f x), ∀ y z ∈ s,
      dist (hf.localInverse f f' x y) (hf.localInverse f f' x z)
      = dist y z := by
  sorry
