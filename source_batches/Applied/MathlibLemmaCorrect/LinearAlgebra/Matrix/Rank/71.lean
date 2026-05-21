import Mathlib

lemma Matrix.rank_le_card_nonzero_cols {R m n} [Field R] [Fintype n]
    (A : Matrix m n R) :
    A.rank ≤ Fintype.card {j // A.col j ≠ 0} := by
  sorry
