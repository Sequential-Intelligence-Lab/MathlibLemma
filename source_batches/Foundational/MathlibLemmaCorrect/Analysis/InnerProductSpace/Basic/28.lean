import Mathlib

lemma inner_mul_inner_self_eq_norm_mul_norm_iff {𝕜 E : Type*} [RCLike 𝕜]
    [NormedAddCommGroup E] [InnerProductSpace 𝕜 E] {x y : E} :
    ‖⟪x, y⟫_𝕜‖ = ‖x‖ * ‖y‖ ↔
      (x = 0 ∨ ∃ r : 𝕜, r ≠ 0 ∧ y = r • x) := by
  sorry
