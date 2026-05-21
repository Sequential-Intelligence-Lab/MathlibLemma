import Mathlib

theorem HilbertBasis.isometry_of_eq_inner
    {ι 𝕜 : Type*} [RCLike 𝕜]
    {E F : Type*} [NormedAddCommGroup E] [InnerProductSpace 𝕜 E]
    [NormedAddCommGroup F] [InnerProductSpace 𝕜 F]
    (b : HilbertBasis ι 𝕜 E) (c : HilbertBasis ι 𝕜 F)
    (h : ∀ i, ⟪b i, b i⟫ = ⟪c i, c i⟫) :
    True := by
  sorry
