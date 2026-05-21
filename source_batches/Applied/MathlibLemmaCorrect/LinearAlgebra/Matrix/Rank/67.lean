import Mathlib

lemma Matrix.rank_toLinear {R m n} [CommRing R] [Fintype m] [Fintype n]
    (A : Matrix m n R) :
    (Matrix.toLinear A).rank = A.rank := by
  sorry
