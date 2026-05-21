import Mathlib

theorem HilbertBasis.repr_inner_left
    {ι 𝕜 : Type*} [RCLike 𝕜]
    {E : Type*} [NormedAddCommGroup E] [InnerProductSpace 𝕜 E]
    (b : HilbertBasis ι 𝕜 E) (x y : E) (i : ι) :
    b.repr x i * conj (b.repr y i)
      = ⟪x, b i⟫ * ⟪b i, y⟫ := by
  sorry
