import Mathlib

lemma Matrix.rank_eq_finrank_span_cols_iff {R m n} [CommRing R] [Fintype n]
    (A : Matrix m n R) (U : Submodule R (m → R)) :
    (A.rank = finrank R U) ↔
      (Submodule.span R (Set.range A.col) = U) := by
  sorry
