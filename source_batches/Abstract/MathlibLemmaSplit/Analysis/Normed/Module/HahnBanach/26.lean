import Mathlib


/-! ### Brainstormed additional lemmas related to Hahn–Banach, duals, and complements -/
-- 27. Norm of restriction is bounded by original norm
lemma StrongDual.restrict_norm_le {𝕜 E : Type*} [RCLike 𝕜]
    [NormedAddCommGroup E] [NormedSpace 𝕜 E]
    (p : Submodule 𝕜 E) (f : StrongDual 𝕜 E) :
    ‖f.restrict p‖ ≤ ‖f‖ := by
  sorry
