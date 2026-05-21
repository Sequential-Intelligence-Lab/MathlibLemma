import Mathlib


/-! ### Brainstormed additional lemmas related to Hahn–Banach, duals, and complements -/
-- 71. Uniqueness of extension of operator with minimal norm
lemma exists_unique_extension_operator_min_norm {𝕜 E F : Type*} [IsROrC 𝕜]
    [NormedAddCommGroup E] [NormedSpace 𝕜 E]
    [NormedAddCommGroup F] [NormedSpace 𝕜 F]
    (p : Submodule 𝕜 E) (T : p →L[𝕜] F) :
    ∃! S : E →L[𝕜] F, S.comp p.subtypeL = T ∧
      ∀ U : E →L[𝕜] F, U.comp p.subtypeL = T → ‖S‖ ≤ ‖U‖ := by
  sorry
