import Mathlib

lemma real_inner_left_strictMono_of_unit {E : Type*}
    [SeminormedAddCommGroup E] [InnerProductSpace ℝ E]
    {x : E} (hx : ‖x‖ = 1) :
    StrictMono fun y : E => ⟪x, y⟫_ℝ := by
  sorry
