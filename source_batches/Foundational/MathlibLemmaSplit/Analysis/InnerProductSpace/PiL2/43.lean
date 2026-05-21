import Mathlib

lemma OrthonormalBasis.repr_symm_single (b : OrthonormalBasis ι 𝕜 E)
    (i : ι) (a : 𝕜) :
    b.repr.symm (EuclideanSpace.single i a) = a • b i := by
  sorry
