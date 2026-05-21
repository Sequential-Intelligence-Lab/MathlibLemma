import Mathlib

theorem HasFDerivWithinAt.comp_closedBall_subset'
    {𝕜 : Type*} [NontriviallyNormedField 𝕜]
    {E E' F : Type*}
    [NormedAddCommGroup E] [NormedSpace 𝕜 E]
    [NormedAddCommGroup E'] [NormedSpace 𝕜 E']
    [NormedAddCommGroup F] [NormedSpace 𝕜 F]
    {f : E' → F} {g : E → E'} {f' : E' →L[𝕜] F} {g' : E →L[𝕜] E'}
    {x : E} {r : ℝ}
    (hf : HasFDerivAt f f' (g x))
    (hg : HasFDerivWithinAt g g' (Metric.closedBall x r) x)
    (himg : g '' Metric.closedBall x r ⊆ Metric.closedBall (g x) r) :
    HasFDerivWithinAt (fun y => f (g y)) (f'.comp g') (Metric.closedBall x r) x := by
  sorry
