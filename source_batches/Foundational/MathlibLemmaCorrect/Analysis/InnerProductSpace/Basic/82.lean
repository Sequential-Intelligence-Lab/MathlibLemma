import Mathlib

lemma inner_right_invertible_of_orthogonal_family {𝕜 E ι : Type*}
    [RCLike 𝕜] [NormedAddCommGroup E] [InnerProductSpace 𝕜 E]
    [Fintype ι] [DecidableEq ι]
    (v : ι → E) (hv : ∀ i j, i ≠ j → ⟪v i, v j⟫_𝕜 = 0)
    (hvnz : ∀ i, v i ≠ 0) :
    Function.Injective fun x : ι → 𝕜 =>
      ∑ i, x i • v i := by
  sorry
