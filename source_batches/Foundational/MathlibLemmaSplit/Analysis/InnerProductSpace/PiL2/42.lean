import Mathlib

lemma OrthonormalBasis.repr_single (b : OrthonormalBasis ι 𝕜 E) (i : ι) (a : 𝕜) :
    b.repr (a • b i) = EuclideanSpace.single i a := by
  sorry
