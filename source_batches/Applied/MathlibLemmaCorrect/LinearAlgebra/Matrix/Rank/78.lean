import Mathlib

lemma Matrix.rank_image_le
    {R m n} [CommRing R] [Fintype n]
    (A : Matrix m n R) (s : Set (n → R)) :
    finrank R (Submodule.span R (A.mulVec '' s)) ≤ A.rank := by
  sorry
