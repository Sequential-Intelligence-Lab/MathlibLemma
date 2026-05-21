import Mathlib


/-! ### Brainstormed additional lemmas related to Hahn–Banach, duals, and complements -/
-- 80. Restricted StrongDual to subspace is isometry iff complemented
lemma StrongDual.restrict_isometry_iff_closedComplemented {𝕜 E : Type*}
    [RCLike 𝕜] [NormedAddCommGroup E] [NormedSpace 𝕜 E]
    (p : Submodule 𝕜 E) :
    (∃ Φ : StrongDual 𝕜 E ≃ₗᵢ[𝕜] StrongDual 𝕜 p, True) ↔ p.ClosedComplemented := by
  sorry
