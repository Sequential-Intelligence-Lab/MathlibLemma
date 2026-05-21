import Mathlib


/-! ### Brainstormed additional lemmas related to Hahn–Banach, duals, and complements -/
-- 13. Dual vector realizes distance to a hyperplane
lemma exists_dual_vector_realizing_dist_submodule {𝕜 E : Type*} [IsROrC 𝕜]
    [NormedAddCommGroup E] [NormedSpace 𝕜 E]
    (p : Submodule 𝕜 E) (hp : p.IsClosed) (x : E) :
    ∃ g : StrongDual 𝕜 E, ‖g‖ = 1 ∧ p ≤ g.ker ∧
      dist x p = ‖g x‖ := by
  sorry
