import Mathlib

theorem HilbertBasis.repr_symm_measurable
    {ι 𝕜 : Type*} [RCLike 𝕜]
    {E : Type*}
    [NormedAddCommGroup E] [InnerProductSpace 𝕜 E] [MeasurableSpace E]
    [BorelSpace E]
    (b : HilbertBasis ι 𝕜 E) :
    Measurable b.repr.symm := by
  sorry
