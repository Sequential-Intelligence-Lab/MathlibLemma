import Mathlib

lemma inner_eq_zero_of_orthogonal_family_sum {𝕜 E ι : Type*} [RCLike 𝕜]
    [SeminormedAddCommGroup E] [InnerProductSpace 𝕜 E]
    (v : ι → E) (s : Finset ι)
    (horth : Pairwise (fun i j => ⟪v i, v j⟫_𝕜 = 0))
    (x : E) :
    ⟪∑ i in s, v i, x⟫_𝕜 = ∑ i in s, ⟪v i, x⟫_𝕜 := by
  sorry
