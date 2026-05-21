import Mathlib

lemma OrthonormalBasis.repr_orthogonal (b : OrthonormalBasis ι 𝕜 E)
    {x : E} (i : ι)
    (h : x ∈ (𝕜 ∙ b i)ᗮ) :
    b.repr x i = 0 := by
  sorry
