import Mathlib

lemma Matrix.rank_eq_rank_iff_range_eq_range
    {R m n} [CommRing R] [Fintype n]
    (A B : Matrix m n R) :
    A.rank = B.rank →
    LinearMap.range A.mulVecLin = LinearMap.range B.mulVecLin := by
  sorry
