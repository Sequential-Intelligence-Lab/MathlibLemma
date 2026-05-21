import Mathlib

lemma Matrix.rank_transpose_mul_self_eq_rank [Field R] [Fintype m]
    (A : Matrix m n R) :
    (Aᵀ * A).rank = A.rank := by
  sorry
