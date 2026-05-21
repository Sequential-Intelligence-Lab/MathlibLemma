import Mathlib

lemma Matrix.rank_mulVecLin_le_rank_of_submodule {R m n} [CommRing R] [Fintype n]
    (A : Matrix m n R) (p : Submodule R (n → R)) :
    finrank R (LinearMap.range (A.mulVecLin.comp p.subtypeL)) ≤ A.rank := by
  sorry
