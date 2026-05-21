import Mathlib

lemma Matrix.rank_eq_rank_of_rowEquiv {R m n} [CommRing R]
    [Fintype m] [Fintype n]
    (A B : Matrix m n R)
    (h : Matrix.rowEquiv A B) :
    A.rank = B.rank := by
  sorry
