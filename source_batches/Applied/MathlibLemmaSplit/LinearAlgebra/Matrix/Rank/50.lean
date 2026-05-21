import Mathlib

lemma Matrix.rank_stack_horizontal_ge_max_rank
    {R m n} [CommRing R] [Fintype m] [Fintype n]
    (A B : Matrix m n R) :
    max A.rank B.rank ≤ (Matrix.fromBlocks A 0 B 0).rank := by
  sorry
