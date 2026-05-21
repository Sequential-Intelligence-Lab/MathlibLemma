import Mathlib

open scoped BigOperators

variable {ι 𝕜 : Type*} [RCLike 𝕜]
variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace 𝕜 E]

theorem HilbertBasis.repr_symm_isometry (b : HilbertBasis ι 𝕜 E) :
    Isometry b.repr.symm := by
  sorry
```