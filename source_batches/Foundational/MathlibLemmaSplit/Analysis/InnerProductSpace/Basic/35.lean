import Mathlib

lemma real_inner_eq_zero_of_orthogonal_sum_right {E ι : Type*}
    [SeminormedAddCommGroup E] [InnerProductSpace ℝ E]
    (v : ι → E) (s : Finset ι) (x : E)
    (horth : Pairwise (fun i j => ⟪v i, v j⟫_ℝ = 0))
    (hx : ∀ i ∈ s, ⟪v i, x⟫_ℝ = 0) :
    ⟪∑ i in s, v i, x⟫_ℝ = 0 := by
  sorry
