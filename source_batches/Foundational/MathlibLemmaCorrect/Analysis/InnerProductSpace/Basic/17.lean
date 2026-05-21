import Mathlib

lemma real_inner_zero_right_iff {E : Type*}
    [SeminormedAddCommGroup E] [InnerProductSpace ℝ E] {x : E} :
    (∀ y, ⟪y, x⟫_ℝ = 0) ↔ x = 0 := by
  sorry
