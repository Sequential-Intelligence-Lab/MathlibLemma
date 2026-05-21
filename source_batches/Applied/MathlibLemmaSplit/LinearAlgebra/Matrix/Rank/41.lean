import Mathlib

lemma Matrix.rank_eq_card_nonzero_cols {R m n} [Field R] [Fintype n]
    (A : Matrix m n R)
    (hdep : ∀ j, A.col j ≠ 0) :
    A.rank = Fintype.card n := by
  sorry
