import Mathlib

theorem HilbertBasis.repr_symm_isometry {ι 𝕜 : Type*} [IsROrC 𝕜]
    {E : Type*} [NormedAddCommGroup E] [InnerProductSpace 𝕜 E]
    (b : HilbertBasis ι 𝕜 E) :
    Isometry b.repr.invFun := by
  sorry
```