import Mathlib

lemma Matrix.rank_rmul_eq_of_isUnit {R m n} [CommRing R] [Fintype n]
    {j : n} {r : R} (hr : IsUnit r) (A : Matrix m n R) :
    (Matrix.rmul A j r).rank = A.rank := by
  sorry
