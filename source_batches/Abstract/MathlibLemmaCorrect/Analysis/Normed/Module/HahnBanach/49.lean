import Mathlib


/-! ### Brainstormed additional lemmas related to Hahn–Banach, duals, and complements -/
-- 50. StrongDual is separable if space is separable and finite-dim
lemma StrongDual.separable_of_finiteDimensional {𝕜 E : Type*} [RCLike 𝕜]
    [NormedAddCommGroup E] [NormedSpace 𝕜 E]
    [FiniteDimensional 𝕜 E] :
    SeparableSpace (StrongDual 𝕜 E) := by
  sorry
