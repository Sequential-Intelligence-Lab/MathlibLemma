import Mathlib

lemma Matrix.rank_eq_rank_conjTranspose {R m n} [IsROrC R] [Fintype m]
    (A : Matrix m n R) :
    A.rank = Aᴴ.rank := by
  sorry
