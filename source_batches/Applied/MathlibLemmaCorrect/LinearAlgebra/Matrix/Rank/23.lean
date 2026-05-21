import Mathlib

lemma Matrix.rank_mul_eq_rank_of_eq_card_height {R m n o} [Field R]
    [Fintype n] (A : Matrix m n R) (B : Matrix n o R)
    (hB : B.rank = Fintype.card n) :
    (A * B).rank = A.rank := by
  sorry
