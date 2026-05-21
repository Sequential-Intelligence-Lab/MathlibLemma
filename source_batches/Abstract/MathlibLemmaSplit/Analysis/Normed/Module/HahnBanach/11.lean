import Mathlib


/-! ### Brainstormed additional lemmas related to Hahn–Banach, duals, and complements -/
-- 12. StrongDual separates points in nontrivial Banach spaces
lemma StrongDual.exists_separating_functional {𝕜 E : Type*} [RCLike 𝕜]
    [NormedAddCommGroup E] [NormedSpace 𝕜 E] [CompleteSpace E] [Nontrivial E]
    {x y : E} (hxy : x ≠ y) :
    ∃ f : StrongDual 𝕜 E, f x ≠ f y := by
  sorry
