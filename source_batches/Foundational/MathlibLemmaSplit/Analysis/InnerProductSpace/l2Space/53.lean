import Mathlib

theorem HilbertBasis.inner_eq_tsum_repr
    {ι 𝕜 : Type*} [RCLike 𝕜]
    {E : Type*} [NormedAddCommGroup E] [InnerProductSpace 𝕜 E]
    [CompleteSpace E]
    (b : HilbertBasis ι 𝕜 E) (x y : E) :
    ⟪x, y⟫ = ∑' i, ⟪x, b i⟫ * ⟪b i, y⟫ := by
  sorry
