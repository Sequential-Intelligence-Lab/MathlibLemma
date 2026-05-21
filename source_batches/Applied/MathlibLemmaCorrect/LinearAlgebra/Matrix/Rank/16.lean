import Mathlib

lemma Matrix.rank_congr_right {R m n o} [CommRing R] [Fintype n] [Fintype o]
    (A : Matrix m n R) (e : n ≃ o) :
    (A.submatrix id e).rank = A.rank := by
  sorry
