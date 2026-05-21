import Mathlib


/-! ### Brainstormed additional lemmas related to Hahn–Banach, duals, and complements -/
-- 2. Existence of a norm-one functional vanishing on a given closed hyperplane
lemma exists_dual_vector_of_closed_codim_one {𝕜 E : Type*} [RCLike 𝕜] [NormedAddCommGroup E]
    [NormedSpace 𝕜 E] (p : Submodule 𝕜 E)
    (hcodim : FiniteDimensional.finrank 𝕜 (↥(⊥ : Submodule 𝕜 E) ⊔ pᗮ) = 1)
    (hclosed : IsClosed (p : Set E)) :
    ∃ g : StrongDual 𝕜 E, ‖g‖ = 1 ∧ p ≤ g.ker := by
  sorry
