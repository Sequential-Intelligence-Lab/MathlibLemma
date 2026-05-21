import Mathlib

lemma real_inner_eq_left_iff_forall_inner_sub_eq_zero {E : Type*}
    [NormedAddCommGroup E] [InnerProductSpace ℝ E]
    {x y : E} :
    x = y ↔ ∀ z, ⟪x - y, z⟫_ℝ = 0 := by
  sorry
