import Mathlib

lemma inner_sum_right {𝕜 E ι : Type*}
    [RCLike 𝕜] [SeminormedAddCommGroup E] [InnerProductSpace 𝕜 E]
    (s : Finset ι) (f : ι → E) (x : E) :
    ⟪x, ∑ i in s, f i⟫_𝕜 =
      ∑ i in s, ⟪x, f i⟫_𝕜 := by
  sorry
