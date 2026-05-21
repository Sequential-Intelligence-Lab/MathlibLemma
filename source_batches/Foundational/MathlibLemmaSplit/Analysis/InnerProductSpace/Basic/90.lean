import Mathlib

lemma inner_left_strictMono_of_unit {𝕜 E : Type*}
    [RCLike 𝕜] [SeminormedAddCommGroup E] [InnerProductSpace 𝕜 E]
    {x : E} (hx : ‖x‖ = 1) :
    StrictMono fun y : E => re ⟪x, y⟫_𝕜 := by
  sorry
