import Mathlib


/-! ### Brainstormed additional lemmas related to Hahn–Banach, duals, and complements -/
-- 70. Hahn–Banach for operators: extension of bounded operator from subspace to whole space
lemma exists_extension_operator_norm_eq {𝕜 E F : Type*} [IsROrC 𝕜]
    [NormedAddCommGroup E] [NormedSpace 𝕜 E]
    [NormedAddCommGroup F] [NormedSpace 𝕜 F]
    (p : Submodule 𝕜 E) (T : p →L[𝕜] F) :
    ∃ S : E →L[𝕜] F, S.comp p.subtypeL = T ∧ ‖S‖ = ‖T‖ := by
  sorry
