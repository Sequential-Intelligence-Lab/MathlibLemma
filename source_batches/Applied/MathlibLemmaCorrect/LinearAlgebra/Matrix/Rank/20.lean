import Mathlib

lemma Matrix.rank_mul_eq_rank_of_full_rank_left {R m n o} [Field R]
    [Fintype m] [Fintype n] [Fintype o]
    (A : Matrix m n R) (B : Matrix n o R)
    (hA : A.rank = Fintype.card n) :
    (A * B).rank = B.rank := by
  sorry
