import Mathlib


/-! ### Brainstormed additional lemmas related to Hahn–Banach, duals, and complements -/
-- 41. Existence of dual vector with prescribed norm on two opposite points
lemma exists_dual_vector_on_segment {𝕜 E : Type*} [IsROrC 𝕜]
    [NormedAddCommGroup E] [NormedSpace 𝕜 E]
    (x : E) (h : x ≠ 0) :
    ∃ g : StrongDual 𝕜 E, ‖g‖ = 1 ∧ g x = ‖x‖ ∧ g (-x) = -‖x‖ := by
  sorry
