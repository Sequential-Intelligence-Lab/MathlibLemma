import Mathlib

lemma real_inner_sum_right {E ι : Type*}
    [SeminormedAddCommGroup E] [InnerProductSpace ℝ E]
    (s : Finset ι) (f : ι → E) (x : E) :
    ⟪x, ∑ i in s, f i⟫_ℝ =
      ∑ i in s, ⟪x, f i⟫_ℝ := by
  sorry
