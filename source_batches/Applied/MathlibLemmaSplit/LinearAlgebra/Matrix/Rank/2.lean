import Mathlib

lemma Matrix.rank_add_eq_rank_of_disjoint_ranges {R m n} [CommRing R] [Fintype n]
    (A B : Matrix m n R)
    (h : LinearMap.range A.mulVecLin ⊓ LinearMap.range B.mulVecLin = ⊥) :
    (A + B).rank = A.rank + B.rank := by
  sorry
