import Mathlib


/-! ### Brainstormed additional lemmas related to Hahn–Banach, duals, and complements -/
-- 4. Uniqueness of dual vector with extra kernel constraint
lemma exists_unique_dual_vector_of_hyperplane {𝕜 E : Type*} [RCLike 𝕜]
    [NormedAddCommGroup E] [NormedSpace 𝕜 E]
    (x : E) (h : x ≠ 0) :
    ∃! g : StrongDual 𝕜 E, ‖g‖ = 1 ∧ g x = ‖x‖ ∧ x ∈ g.kerᗮ := by
  sorry
