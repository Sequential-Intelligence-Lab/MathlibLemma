import Mathlib

lemma Matrix.rank_toLinear_comp_toLinear
    {R m n o} [CommRing R] [Fintype m] [Fintype n] [Fintype o]
    (A : Matrix m n R) (B : Matrix n o R) :
    (Matrix.toLinear (A * B)).rank ≤
      (Matrix.toLinear A).rank := by
  sorry
