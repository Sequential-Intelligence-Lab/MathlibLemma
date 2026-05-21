import Mathlib


/-! ### Brainstormed additional lemmas related to Hahn–Banach, duals, and complements -/
-- 8. Characterization of extendTo𝕜 via real and imaginary parts
lemma ContinuousLinearMap.extendTo𝕜_eq_re_im {𝕜 E : Type*}
    [IsROrC 𝕜] [NormedAddCommGroup E] [NormedSpace 𝕜 E]
    (f : E →L[ℝ] E) :
    (f.extendTo𝕜 : E →L[𝕜] E) =
      ((IsROrC.reCLM.comp (f.restrictScalars ℝ)) +
       IsROrC.I • (IsROrC.imCLM.comp (f.restrictScalars ℝ))).extendTo𝕜 := by
  sorry
