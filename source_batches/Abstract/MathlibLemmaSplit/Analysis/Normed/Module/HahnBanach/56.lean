import Mathlib


/-! ### Brainstormed additional lemmas related to Hahn–Banach, duals, and complements -/
-- 57. Existence of dual vector with prescribed real part on a point
lemma exists_dual_vector_real_part_at_point {E : Type*}
    [NormedAddCommGroup E] [NormedSpace ℂ E]
    (x : E) (hx : x ≠ 0) (r : ℝ) :
    ∃ f : StrongDual ℂ E, re (f x) = r ∧ ‖f‖ = |r| / ‖x‖ := by
  sorry
