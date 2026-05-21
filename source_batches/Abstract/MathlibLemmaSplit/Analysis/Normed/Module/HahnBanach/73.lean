import Mathlib


/-! ### Brainstormed additional lemmas related to Hahn–Banach, duals, and complements -/
-- 74. StrongDual of subspace is isomorphic to quotient of StrongDual
lemma StrongDual.subspace_equiv_quotient {𝕜 E : Type*} [RCLike 𝕜]
    [NormedAddCommGroup E] [NormedSpace 𝕜 E] (p : Submodule 𝕜 E) :
    StrongDual 𝕜 p ≃ₗᵢ[𝕜] {f : StrongDual 𝕜 E // p ≤ f.ker} := by
  sorry
