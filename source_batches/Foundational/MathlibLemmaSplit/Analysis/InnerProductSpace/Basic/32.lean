import Mathlib

lemma inner_eq_zero_of_orthogonal_sum_left {𝕜 E ι : Type*} [RCLike 𝕜]
    [SeminormedAddCommGroup E] [InnerProductSpace 𝕜 E]
    (v : ι → E) (s : Finset ι) (x : E)
    (horth : Pairwise (fun i j => ⟪v i, v j⟫_𝕜 = 0))
    (hx : ∀ i ∈ s, ⟪x, v i⟫_𝕜 = 0) :
    ⟪x, ∑ i in s, v i⟫_𝕜 = 0 := by
  sorry
