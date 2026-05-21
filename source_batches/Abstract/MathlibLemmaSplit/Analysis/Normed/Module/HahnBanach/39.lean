import Mathlib


/-! ### Brainstormed additional lemmas related to Hahn–Banach, duals, and complements -/
-- 40. StrongDual nontrivial if space nontrivial and Hahn–Banach holds
lemma StrongDual.nontrivial_of_nontrivial {𝕜 E : Type*} [IsROrC 𝕜]
    [NormedAddCommGroup E] [NormedSpace 𝕜 E] [Nontrivial E] :
    Nontrivial (StrongDual 𝕜 E) := by
  sorry
