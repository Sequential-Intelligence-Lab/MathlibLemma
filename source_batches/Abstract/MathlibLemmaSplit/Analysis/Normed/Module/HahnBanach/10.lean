import Mathlib


/-! ### Brainstormed additional lemmas related to Hahn–Banach, duals, and complements -/
-- 11. Extension of linear maps to completion using strong dual
lemma exists_strongDual_extension_to_completion {𝕜 E F : Type*}
    [RCLike 𝕜] [SeminormedAddCommGroup E] [NormedSpace 𝕜 E]
    [SeminormedAddCommGroup F] [NormedSpace 𝕜 F] [CompleteSpace F]
    (p : Submodule 𝕜 E) (f : p →L[𝕜] F) :
    ∃ g : E →L[𝕜] F, f = g.comp p.subtypeL ∧ ‖g‖ = ‖f‖ := by
  sorry
