import Mathlib

lemma Matrix.rank_lowerTriangular_le_card_nonzero_diag
    {R n} [Field R] [DecidableEq n] [Fintype n]
    (A : Matrix n n R)
    (h : ∀ i j, j < i → A i j = 0) :
    A.rank ≤ Fintype.card {i // A i i ≠ 0} := by
  sorry
