import Mathlib

lemma Matrix.rank_cadd_eq {R m n} [CommRing R] [Fintype n]
    {i j : m} {r : R} (A : Matrix m n R) :
    (Matrix.cadd i j r A).rank = A.rank := by
  sorry
