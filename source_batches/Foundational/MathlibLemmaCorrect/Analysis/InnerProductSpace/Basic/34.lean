import Mathlib

lemma inner_eq_zero_of_orthogonal_sum_right {𝕜 E ι : Type*} [RCLike 𝕜]
    [SeminormedAddCommGroup E] [InnerProductSpace 𝕜 E]
    (v : ι → E) (s : Finset ι) (x : E)
    (horth : Pairwise (fun i j => ⟪v i, v j⟫_𝕜 = 0))
    (hx : ∀ i ∈ s, ⟪v i, x⟫_𝕜 = 0) :
    ⟪∑ i in s, v i, x⟫_𝕜 = 0 := by
  sorry
