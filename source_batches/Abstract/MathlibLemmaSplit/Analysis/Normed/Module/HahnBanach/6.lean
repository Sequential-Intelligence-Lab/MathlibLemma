import Mathlib


/-! ### Brainstormed additional lemmas related to Hahn–Banach, duals, and complements -/
-- 7. Extension to 𝕜 is isometry on real part
lemma ContinuousLinearMap.norm_extendTo𝕜_eq_re {𝕜 E : Type*}
    [NontriviallyNormedField 𝕜] [IsRCLikeNormedField 𝕜]
    [SeminormedAddCommGroup E] [NormedSpace 𝕜 E]
    (f : E →L[ℝ] E) :
    ‖(f.extendTo𝕜)‖ = ‖f‖ := by
  sorry
