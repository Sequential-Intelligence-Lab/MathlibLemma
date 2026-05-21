import Mathlib

lemma Matrix.rank_stack_horizontal_le_add_rank
    {R m n} [CommRing R] [Fintype m] [Fintype n]
    (A B : Matrix m n R) :
    (Matrix.fromBlocks A 0 B 0).rank ≤ A.rank + B.rank := by
  sorry
