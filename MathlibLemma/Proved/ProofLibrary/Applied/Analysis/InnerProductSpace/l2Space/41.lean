import Mathlib

theorem HilbertBasis.repr_smul
    {ι 𝕜 : Type*} [RCLike 𝕜]
    {E : Type*} [NormedAddCommGroup E] [InnerProductSpace 𝕜 E]
    (b : HilbertBasis ι 𝕜 E) (c : 𝕜) (x : E) :
    b.repr (c • x) = c • b.repr x := by
  classical
  -- Rewrite the statement in terms of the underlying linear map
  change (b.repr.toLinearIsometry.toLinearMap) (c • x)
    = c • (b.repr.toLinearIsometry.toLinearMap) x
  -- Now use linearity of the representation map
  simpa using
    (b.repr.toLinearIsometry.toLinearMap.map_smulₛₗ c x)
