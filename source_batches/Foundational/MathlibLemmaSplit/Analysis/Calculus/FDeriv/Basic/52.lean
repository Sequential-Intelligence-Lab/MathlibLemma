import Mathlib

theorem HasStrictFDerivAt.comp_closedBall_lipschitzOnWith
    {𝕜 : Type*} [NontriviallyNormedField 𝕜]
    {E F : Type*}
    [NormedAddCommGroup E] [NormedSpace 𝕜 E]
    [NormedAddCommGroup F] [NormedSpace 𝕜 F]
    {x : E} {f : E → F} {f' : E →L[𝕜] F}
    (hf : HasStrictFDerivAt f f' x) :
    ∃ r > 0, ∃ C, LipschitzOnWith C f (Metric.closedBall x r) := by
  sorry
