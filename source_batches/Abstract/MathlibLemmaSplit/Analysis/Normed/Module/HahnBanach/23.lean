import Mathlib


/-! ### Brainstormed additional lemmas related to Hahn–Banach, duals, and complements -/
-- 24. ClosedComplemented implies existence of projection of norm one in Hilbert-like case
lemma Submodule.exists_projection_norm_one {𝕜 E : Type*} [IsROrC 𝕜]
    [NormedAddCommGroup E] [NormedSpace 𝕜 E]
    (p : Submodule 𝕜 E) [p.ClosedComplemented] :
    ∃ P : E →L[𝕜] E, P.comp P = P ∧ Submodule.range P = p ∧ ‖P‖ = 1 := by
  sorry
