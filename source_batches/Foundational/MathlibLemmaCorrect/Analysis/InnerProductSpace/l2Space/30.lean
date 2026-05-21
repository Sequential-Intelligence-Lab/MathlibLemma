import Mathlib

theorem HilbertBasis.repr_inner_eq_dotProduct
    {ι 𝕜 : Type*} [Fintype ι] [DecidableEq ι] [RCLike 𝕜]
    (E : Type*) [NormedAddCommGroup E] [InnerProductSpace 𝕜 E]
    (b : HilbertBasis ι 𝕜 E) (x y : E) :
    ⟪x, y⟫ = ∑ i, (b.repr x i) * conj (b.repr y i) := by
  sorry
