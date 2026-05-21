import Mathlib


variable {𝕜 : Type*} [NontriviallyNormedField 𝕜]
variable {E : Type*} [NormedAddCommGroup E] [NormedSpace 𝕜 E]
variable {F : Type*} [NormedAddCommGroup F] [NormedSpace 𝕜 F]
variable {G : Type*} [NormedAddCommGroup G] [NormedSpace 𝕜 G]
variable {H : Type*} [NormedAddCommGroup H] [NormedSpace 𝕜 H]

open Filter Set Topology
/-- 78. If `f` has strictly invertible derivative at `x`, then `f` is proper near `x`. -/
lemma HasStrictFDerivAt.properOn_nhds
    [CompleteSpace E] [ProperSpace E] [ProperSpace F]
    {f : E → F} {f' : E ≃L[𝕜] F}
    {x : E}
    (hf : HasStrictFDerivAt f (f' : E →L[𝕜] F) x) :
    ∃ s ∈ 𝓝 x, IsClosedMap fun y : s => f y := by
  sorry
