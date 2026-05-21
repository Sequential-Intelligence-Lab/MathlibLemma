import Mathlib


/-! ### Brainstormed additional lemmas related to Hahn–Banach, duals, and complements -/
-- 91. StrongDual of Banach space is Banach
lemma StrongDual.banach {𝕜 E : Type*} [IsROrC 𝕜]
    [NormedAddCommGroup E] [NormedSpace 𝕜 E] [CompleteSpace E] :
    CompleteSpace (StrongDual 𝕜 E) := by
  sorry
