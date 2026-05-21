import Mathlib

lemma inner_real_part_eq_real_inner {E : Type*}
    [SeminormedAddCommGroup E] [InnerProductSpace ℂ E]
    (x y : E) :
    (Complex.re ⟪x, y⟫_ℂ) = ⟪x, y⟫_ℝ := by
  sorry
