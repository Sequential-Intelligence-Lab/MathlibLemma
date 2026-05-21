import Mathlib

theorem HilbertBasis.coe_injective'
    {ι 𝕜 : Type*} [RCLike 𝕜]
    {E : Type*} [NormedAddCommGroup E] [InnerProductSpace 𝕜 E]
    : Function.Injective fun (b : HilbertBasis ι 𝕜 E) => (b : ι → E) := by
  sorry
