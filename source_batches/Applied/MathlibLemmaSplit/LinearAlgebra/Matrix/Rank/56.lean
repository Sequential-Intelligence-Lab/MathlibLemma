import Mathlib

lemma Matrix.rank_eq_rank_iff_cols_span_eq
    {R m n} [CommRing R] [Fintype n]
    (A B : Matrix m n R) :
    A.rank = B.rank →
    Submodule.span R (Set.range A.col) =
      Submodule.span R (Set.range B.col) := by
  sorry
