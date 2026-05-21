import Mathlib


/-! ### Brainstormed additional lemmas related to Hahn–Banach, duals, and complements -/
-- 53. StrongDual is strictly convex when base space is strictly convex
lemma StrongDual.strictConvex_of_strictConvex {𝕜 E : Type*} [IsROrC 𝕜]
    [NormedAddCommGroup E] [NormedSpace 𝕜 E]
    [StrictConvexSpace 𝕜 E] :
    StrictConvexSpace 𝕜 (StrongDual 𝕜 E) := by
  sorry
