import Mathlib

lemma Matrix.rank_row_eq_rank_col {R m n} [Field R] [Finite m]
    (A : Matrix m n R) :
    finrank R (Submodule.span R (Set.range A.row)) =
    finrank R (Submodule.span R (Set.range A.col)) := by
  sorry
