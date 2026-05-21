import Mathlib

lemma OrthonormalBasis.sum_repr_eq_orthogonalProjection
    (b : OrthonormalBasis ι 𝕜 E) (U : Submodule 𝕜 E)
    [CompleteSpace U] (x : E)
    (hU : SetLike.range b ⊆ U) :
    ∑ i, ⟪b i, x⟫ • b i = U.orthogonalProjection x := by
  sorry
