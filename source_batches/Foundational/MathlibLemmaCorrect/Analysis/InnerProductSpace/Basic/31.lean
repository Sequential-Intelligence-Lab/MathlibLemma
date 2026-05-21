import Mathlib

lemma real_inner_self_eq_zero_of_isometry_map_eq_zero {E F : Type*}
    [NormedAddCommGroup E] [NormedAddCommGroup F]
    [InnerProductSpace ℝ E] [InnerProductSpace ℝ F]
    (f : E →ₗᵢ[ℝ] F) {x : E} (hx : f x = 0) :
    ⟪x, x⟫_ℝ = 0 := by
  sorry
