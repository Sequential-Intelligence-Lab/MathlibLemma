import Mathlib

lemma Matrix.rank_mul_eq_rank_of_eq_card_width {R m n o} [Field R]
    [Fintype n] (A : Matrix m n R) (B : Matrix n o R)
    (hA : A.rank = Fintype.card n) :
    (A * B).rank = B.rank := by
  sorry
