import Mathlib


/-! ### Brainstormed additional lemmas related to Hahn–Banach, duals, and complements -/
-- 25. Composition of closed complemented submodules
lemma Submodule.ClosedComplemented.inter {𝕜 E : Type*} [RCLike 𝕜]
    [NormedAddCommGroup E] [NormedSpace 𝕜 E]
    {p q : Submodule 𝕜 E} [p.ClosedComplemented] [q.ClosedComplemented] :
    (p ⊓ q).ClosedComplemented := by
  sorry
