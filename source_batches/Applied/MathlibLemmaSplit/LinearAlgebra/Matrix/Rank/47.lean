import Mathlib

lemma Matrix.rank_add_rank_le_rank_stack_vertical
    {R m n} [CommRing R] [Fintype m] [Fintype n]
    (A B : Matrix m n R) :
    A.rank + B.rank ≤
      (Matrix.fromBlocks A B 0 0).rank := by
  sorry
