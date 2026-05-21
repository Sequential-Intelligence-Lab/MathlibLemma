import Mathlib

theorem HilbertBasis.repr_apply_inner_self
    {ι 𝕜 : Type*} [RCLike 𝕜]
    (E : Type*) [NormedAddCommGroup E] [InnerProductSpace 𝕜 E]
    (b : HilbertBasis ι 𝕜 E) (x : E) :
    ⟪x, x⟫ = ∑' i, ‖b.repr x i‖ ^ 2 := by
  sorry
