import Mathlib

lemma Matrix.rank_conjTranspose_mul_self_eq_rank {R m n} [IsROrC R] [Fintype m]
    (A : Matrix m n R) :
    (Aᴴ * A).rank = A.rank := by
  sorry
