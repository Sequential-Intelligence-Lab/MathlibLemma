import Mathlib


/-! ### Brainstormed additional lemmas related to Hahn–Banach, duals, and complements -/
-- 29. Characterization of ClosedComplemented via bounded projection
lemma Submodule.closedComplemented_iff_exists_projection {𝕜 E : Type*}
    [RCLike 𝕜] [NormedAddCommGroup E] [NormedSpace 𝕜 E]
    (p : Submodule 𝕜 E) :
    p.ClosedComplemented ↔
      ∃ P : E →L[𝕜] E, P.comp P = P ∧ Submodule.range P = p ∧ IsClosed (Submodule.ker P) := by
  sorry
