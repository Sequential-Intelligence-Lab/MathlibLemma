import Mathlib


/-! ### Brainstormed additional lemmas related to Hahn–Banach, duals, and complements -/
-- 58. StrongDual.smooth in Banach manifolds (placeholder analytical lemma)
lemma StrongDual.smooth_eval {𝕜 E : Type*} [IsROrC 𝕜]
    [NormedAddCommGroup E] [NormedSpace 𝕜 E] :
    ContMDiff 𝕜 ∞ (E × StrongDual 𝕜 E) 𝕜
      (fun p => p.2 p.1) := by
  sorry
