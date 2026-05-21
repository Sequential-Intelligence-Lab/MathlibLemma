import Mathlib

lemma Matrix.rank_comap_subtype_le
    {R m n} [CommRing R] [Fintype n]
    (A : Matrix m n R) (s : Set (m → R)) :
    finrank R (Submodule.comap A.mulVecLin (Submodule.span R s)) ≤ A.rank := by
  sorry
