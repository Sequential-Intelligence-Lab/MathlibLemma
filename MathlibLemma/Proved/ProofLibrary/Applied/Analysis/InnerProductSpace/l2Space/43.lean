import Mathlib

theorem HilbertBasis.repr_sub
    {ι 𝕜 : Type*} [RCLike 𝕜]
    {E : Type*} [NormedAddCommGroup E] [InnerProductSpace 𝕜 E]
    (b : HilbertBasis ι 𝕜 E) (x y : E) :
    b.repr (x - y) = b.repr x - b.repr y := by
  -- Use linearity of the underlying linear map of `b.repr`
  simpa using (b.repr.toLinearEquiv.toLinearMap.map_sub x y)
