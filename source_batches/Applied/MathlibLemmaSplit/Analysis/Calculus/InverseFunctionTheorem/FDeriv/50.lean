import Mathlib


variable {𝕜 : Type*} [NontriviallyNormedField 𝕜]
variable {E : Type*} [NormedAddCommGroup E] [NormedSpace 𝕜 E]
variable {F : Type*} [NormedAddCommGroup F] [NormedSpace 𝕜 F]
variable {G : Type*} [NormedAddCommGroup G] [NormedSpace 𝕜 G]
variable {H : Type*} [NormedAddCommGroup H] [NormedSpace 𝕜 H]

open Filter Set Topology
/-- 51. If `f` has strict derivative with bijective derivative, its image of a closed ball is closed. -/
lemma HasStrictFDerivAt.image_closedBall_closed
    [CompleteSpace E] [ProperSpace E]
    {f : E → F} {f' : E ≃L[𝕜] F} {x : E} {r : ℝ}
    (hr : 0 ≤ r)
    (hf : HasStrictFDerivAt f (f' : E →L[𝕜] F) x) :
    IsClosed (f '' Metric.closedBall x r) := by
  sorry
