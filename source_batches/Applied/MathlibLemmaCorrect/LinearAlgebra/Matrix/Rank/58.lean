import Mathlib

lemma Matrix.rank_cswap_eq {R m n} [CommRing R] [Fintype n]
    (A : Matrix m n R) (i j) :
    (Matrix.cswapRow i j A).rank = A.rank := by
  sorry
