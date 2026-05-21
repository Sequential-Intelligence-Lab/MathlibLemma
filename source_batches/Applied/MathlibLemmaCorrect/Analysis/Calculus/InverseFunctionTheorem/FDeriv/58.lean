import Mathlib


variable {𝕜 : Type*} [NontriviallyNormedField 𝕜]
variable {E : Type*} [NormedAddCommGroup E] [NormedSpace 𝕜 E]
variable {F : Type*} [NormedAddCommGroup F] [NormedSpace 𝕜 F]
variable {G : Type*} [NormedAddCommGroup G] [NormedSpace 𝕜 G]
variable {H : Type*} [NormedAddCommGroup H] [NormedSpace 𝕜 H]

open Filter Set Topology
/-- 59. If `f` has an invertible strict derivative, then so does its restriction to a closed ball
around the base point. -/
lemma HasStrictFDerivAt.restrict_closedBall
    [CompleteSpace E] {f : E → F} {f' : E ≃L[𝕜] F}
    {x : E} (r : ℝ)
    (hf : HasStrictFDerivAt f (f' : E →L[𝕜] F) x) (hr : 0 < r) :
    HasStrictFDerivAt (fun y : Metric.closedBall x r => f y)
      (f'.comp (ContinuousLinearMap.subtypeVal 𝕜 (Metric.closedBall x r))) ⟨x, by simpa using Metric.mem_closedBall_self hr.le⟩ := by
  sorry
