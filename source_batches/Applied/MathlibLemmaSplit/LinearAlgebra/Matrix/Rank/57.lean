import Mathlib

lemma Matrix.rank_eq_rank_iff_rows_span_eq
    {R m n} [Field R] [Finite m]
    (A B : Matrix m n R) :
    A.rank = B.rank →
    Submodule.span R (Set.range A.row) =
      Submodule.span R (Set.range B.row) := by
  sorry
