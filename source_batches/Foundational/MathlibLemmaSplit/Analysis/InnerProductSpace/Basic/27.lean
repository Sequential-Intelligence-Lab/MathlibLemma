import Mathlib

lemma real_inner_eq_zero_of_orthogonal_family_sum {E ι : Type*}
    [SeminormedAddCommGroup E] [InnerProductSpace ℝ E]
    (v : ι → E) (s : Finset ι)
    (horth : Pairwise (fun i j => ⟪v i, v j⟫_ℝ = 0))
    (x : E) :
    ⟪∑ i in s, v i, x⟫_ℝ = ∑ i in s, ⟪v i, x⟫_ℝ := by
  sorry
