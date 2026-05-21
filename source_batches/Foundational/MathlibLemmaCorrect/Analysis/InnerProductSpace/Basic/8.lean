import Mathlib

lemma inner_self_nonneg_real {E : Type*}
    [SeminormedAddCommGroup E] [InnerProductSpace ℝ E]
    (x : E) :
    0 ≤ ⟪x, x⟫_ℝ := by
  sorry
