import Mathlib

lemma Matrix.rank_radd_eq {R m n} [CommRing R] [Fintype n]
    {i j : n} {r : R} (A : Matrix m n R) :
    (Matrix.radd A i j r).rank = A.rank := by
  sorry
