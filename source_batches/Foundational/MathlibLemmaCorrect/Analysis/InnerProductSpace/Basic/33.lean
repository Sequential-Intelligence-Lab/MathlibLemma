import Mathlib

lemma real_inner_eq_zero_of_orthogonal_sum_left {E ι : Type*}
    [SeminormedAddCommGroup E] [InnerProductSpace ℝ E]
    (v : ι → E) (s : Finset ι) (x : E)
    (horth : Pairwise (fun i j => ⟪v i, v j⟫_ℝ = 0))
    (hx : ∀ i ∈ s, ⟪x, v i⟫_ℝ = 0) :
    ⟪x, ∑ i in s, v i⟫_ℝ = 0 := by
  sorry
