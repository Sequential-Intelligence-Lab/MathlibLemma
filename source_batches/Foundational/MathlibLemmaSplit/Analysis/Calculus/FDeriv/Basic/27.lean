import Mathlib

theorem HasStrictFDerivAt.hasFDerivAt_of_tendsto
    {𝕜 : Type*} [NontriviallyNormedField 𝕜]
    {E F : Type*}
    [NormedAddCommGroup E] [NormedSpace 𝕜 E]
    [NormedAddCommGroup F] [NormedSpace 𝕜 F]
    {f : E → F} {f' g' : E →L[𝕜] F} {x : E}
    (hf : HasStrictFDerivAt f f' x)
    (h : Tendsto (fun y => f' (y - x) - g' (y - x)) (𝓝 x) (𝓝 0)) :
    HasFDerivAt f g' x := by
  sorry
