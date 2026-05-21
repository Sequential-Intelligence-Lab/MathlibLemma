import Mathlib

lemma Matrix.rank_eq_rank_transpose {R m n} [Field R] [Fintype m]
    (A : Matrix m n R) :
    A.rank = Aᵀ.rank := by
  sorry
