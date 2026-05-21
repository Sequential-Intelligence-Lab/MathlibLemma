import Mathlib


/-! ### Brainstormed additional lemmas related to Hahn–Banach, duals, and complements -/
-- 20. Uniqueness of dual vector with prescribed value on two independent vectors
lemma exists_unique_dual_vector_two_points {𝕜 E : Type*} [IsROrC 𝕜]
    [NormedAddCommGroup E] [NormedSpace 𝕜 E]
    {x y : E} (hx : x ≠ 0) (hy : y ∉ 𝕜 ∙ x)
    {a b : 𝕜} :
    ∃! g : StrongDual 𝕜 E, g x = a ∧ g y = b ∧ ‖g‖ = ‖a‖ + ‖b‖ := by
  sorry
