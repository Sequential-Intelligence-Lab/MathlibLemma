import Mathlib

theorem HilbertBasis.repr_zero
    {ι 𝕜 : Type*} [RCLike 𝕜]
    {E : Type*} [NormedAddCommGroup E] [InnerProductSpace 𝕜 E]
    (b : HilbertBasis ι 𝕜 E) :
    b.repr (0 : E) = 0 := by
  -- `b.repr` is a linear isometry, so it sends `0` to `0`.
  simpa using b.repr.map_zero
