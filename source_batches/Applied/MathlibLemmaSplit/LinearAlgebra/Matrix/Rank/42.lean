import Mathlib

lemma Matrix.rank_eq_card_nonzero_rows {R m n} [Field R] [Fintype m]
    (A : Matrix m n R)
    (hdep : ∀ i, A.row i ≠ 0) :
    A.rank = Fintype.card m := by
  sorry
