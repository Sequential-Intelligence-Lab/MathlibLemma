import Mathlib

variable {ι 𝕜 E : Type*}
variable [RCLike 𝕜] [NormedAddCommGroup E] [InnerProductSpace 𝕜 E]
variable [Fintype ι]

lemma OrthonormalBasis.repr_mul
    (b : OrthonormalBasis ι 𝕜 E) (c : 𝕜) (x : E) :
    b.repr (c • x) = c • b.repr x := by
  -- extensionality on functions ι → 𝕜
  ext i
  -- use the explicit formula for coordinates and linearity of the inner product
  simp [OrthonormalBasis.repr, inner_smul_right]
