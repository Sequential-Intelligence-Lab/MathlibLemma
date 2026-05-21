import Mathlib

theorem hasStrictFDerivAt_iff_tendsto_slope_sublinear
    {𝕜 : Type*} [NontriviallyNormedField 𝕜]
    {E F : Type*} [NormedAddCommGroup E] [NormedSpace 𝕜 E]
    [NormedAddCommGroup F] [NormedSpace 𝕜 F]
    {f : E → F} {f' : E →L[𝕜] F} {x : E} :
    HasStrictFDerivAt f f' x ↔
      Tendsto (fun p : E × E => ‖p.1 - p.2‖⁻¹ * ‖f p.1 - f p.2 - f' (p.1 - p.2)‖)
        (𝓝 (x, x)) (𝓝 0) := by
  sorry
