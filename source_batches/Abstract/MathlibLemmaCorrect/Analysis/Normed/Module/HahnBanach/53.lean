import Mathlib


/-! ### Brainstormed additional lemmas related to Hahn–Banach, duals, and complements -/
-- 54. Dual vector achieving distance between two points in Hilbert-like case
lemma exists_dual_vector_realizing_dist_points {𝕜 E : Type*} [IsROrC 𝕜]
    [NormedAddCommGroup E] [NormedSpace 𝕜 E]
    {x y : E} (hxy : x ≠ y) :
    ∃ f : StrongDual 𝕜 E, ‖f‖ = 1 ∧ ‖f x - f y‖ = ‖x - y‖ := by
  sorry
