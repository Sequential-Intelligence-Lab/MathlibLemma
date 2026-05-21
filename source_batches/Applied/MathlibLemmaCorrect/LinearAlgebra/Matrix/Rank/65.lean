import Mathlib

lemma Matrix.rank_eq_rank_of_colEquiv {R m n} [CommRing R]
    [Fintype m] [Fintype n]
    (A B : Matrix m n R)
    (h : Matrix.colEquiv A B) :
    A.rank = B.rank := by
  sorry
