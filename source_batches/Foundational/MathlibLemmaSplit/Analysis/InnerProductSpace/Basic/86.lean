import Mathlib

lemma inner_sum_left {𝕜 E ι : Type*}
    [RCLike 𝕜] [SeminormedAddCommGroup E] [InnerProductSpace 𝕜 E]
    (s : Finset ι) (f : ι → E) (x : E) :
    ⟪∑ i in s, f i, x⟫_𝕜 =
      ∑ i in s, ⟪f i, x⟫_𝕜 := by
  sorry
