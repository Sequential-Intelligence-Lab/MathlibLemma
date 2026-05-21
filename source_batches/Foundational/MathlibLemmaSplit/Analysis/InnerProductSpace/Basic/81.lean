import Mathlib

lemma real_inner_smul_left_injective {E : Type*}
    [SeminormedAddCommGroup E] [InnerProductSpace ℝ E]
    {x : E} (hx : x ≠ 0) :
    Function.Injective fun r : ℝ => ⟪r • x, x⟫_ℝ := by
  sorry
