import Mathlib

lemma Matrix.rank_rswap_eq {R m n} [CommRing R] [Fintype n]
    (A : Matrix m n R) (i j) :
    (Matrix.swapRow A i j).rank = A.rank := by
  sorry
