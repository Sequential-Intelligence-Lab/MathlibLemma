import Mathlib


/-! ### Brainstormed additional lemmas related to Hahn–Banach, duals, and complements -/
-- 60. StrongDual is zero iff space is zero (nontrivial structure)
lemma StrongDual.trivial_iff {𝕜 E : Type*} [RCLike 𝕜]
    [NormedAddCommGroup E] [NormedSpace 𝕜 E] :
    Subsingleton E ↔ Subsingleton (StrongDual 𝕜 E) := by
  sorry
