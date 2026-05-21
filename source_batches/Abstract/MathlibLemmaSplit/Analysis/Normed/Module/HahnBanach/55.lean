import Mathlib


/-! ### Brainstormed additional lemmas related to Hahn–Banach, duals, and complements -/
-- 56. StrongDual separating closed ball and outside point
lemma exists_dual_vector_separating_closed_ball {𝕜 E : Type*} [IsROrC 𝕜]
    [NormedAddCommGroup E] [NormedSpace 𝕜 E]
    (x : E) (r : ℝ) (y : E) (hy : y ∉ Metric.closedBall x r) :
    ∃ f : StrongDual 𝕜 E, ∃ a : 𝕜,
      (∀ z ∈ Metric.closedBall x r, re (f z) ≤ re a) ∧ re a < re (f y) := by
  sorry
