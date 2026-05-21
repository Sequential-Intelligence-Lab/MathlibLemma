import Mathlib

lemma Matrix.rank_pos_iff_ne_zero {R m n} [CommRing R] [Fintype n]
    [Nontrivial R] (A : Matrix m n R) :
    0 < A.rank ↔ A ≠ 0 := by
  sorry
