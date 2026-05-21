import Mathlib


/-! ### Brainstormed additional lemmas related to Hahn–Banach, duals, and complements -/
-- 49. Existence of norm one functional at a given point in Banach spaces
lemma exists_dual_vector_norm_one_at_point {𝕜 E : Type*} [IsROrC 𝕜]
    [NormedAddCommGroup E] [NormedSpace 𝕜 E] [CompleteSpace E]
    {x : E} (hx : x ≠ 0) :
    ∃ f : StrongDual 𝕜 E, ‖f‖ = 1 ∧ f x = ‖x‖ := by
  sorry
