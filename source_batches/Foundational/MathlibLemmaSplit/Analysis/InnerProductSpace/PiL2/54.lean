import Mathlib

lemma OrthonormalBasis.stdOrthonormalBasis_isometry (𝕜 E)
    [NormedAddCommGroup E] [InnerProductSpace 𝕜 E] [FiniteDimensional 𝕜 E] :
    Isometry (stdOrthonormalBasis 𝕜 E).repr := by
  sorry
