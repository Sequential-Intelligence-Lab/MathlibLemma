import Mathlib

lemma real_inner_sum_left {E ι : Type*}
    [SeminormedAddCommGroup E] [InnerProductSpace ℝ E]
    (s : Finset ι) (f : ι → E) (x : E) :
    ⟪∑ i in s, f i, x⟫_ℝ =
      ∑ i in s, ⟪f i, x⟫_ℝ := by
  sorry
