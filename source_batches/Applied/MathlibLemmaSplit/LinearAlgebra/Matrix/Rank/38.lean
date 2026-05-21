import Mathlib

lemma Matrix.rank_le_finrank_submodule_cols {R m n} [CommRing R] [Fintype n]
    (A : Matrix m n R) (U : Submodule R (m → R))
    (hU : Submodule.span R (Set.range A.col) ≤ U) :
    A.rank ≤ finrank R U := by
  sorry
