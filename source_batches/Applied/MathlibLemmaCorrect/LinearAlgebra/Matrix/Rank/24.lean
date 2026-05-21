import Mathlib

lemma Matrix.rank_blockDiagonal {R m n} [CommRing R] [Fintype m] [Fintype n]
    (A : Matrix m m R) (B : Matrix n n R) :
    (Matrix.blockDiagonal A B).rank = A.rank + B.rank := by
  sorry
