import Mathlib

theorem HilbertBasis.comp_repr_eq
    {ι 𝕜 : Type*} [RCLike 𝕜]
    (E : Type*) [NormedAddCommGroup E] [InnerProductSpace 𝕜 E]
    (b : HilbertBasis ι 𝕜 E) :
    b.repr.symm.toLinearIsometry.toLinearMap.comp b.repr.toLinearIsometry.toLinearMap
      = LinearIsometry.toContinuousLinearMap (LinearIsometry.refl 𝕜 E) := by
  sorry
