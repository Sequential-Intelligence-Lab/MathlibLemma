import Mathlib


/-! ### Brainstormed additional lemmas related to Hahn–Banach, duals, and complements -/
-- 17. Dual of a closed complement is isomorphic to dual of quotient
lemma StrongDual.equiv_quot_of_closedComplemented {𝕜 E : Type*} [RCLike 𝕜]
    [NormedAddCommGroup E] [NormedSpace 𝕜 E]
    (p : Submodule 𝕜 E) [p.ClosedComplemented] :
    StrongDual 𝕜 (E ⧸ p) ≃ₗᵢ[𝕜] {f : StrongDual 𝕜 E // p ≤ f.ker} := by
  sorry
