import Mathlib

lemma Matrix.rank_map_subtype_le {R m n} [CommRing R] [Fintype n]
    (A : Matrix m n R) (p : Subtype (fun i : m => True)) :
    (A.submatrix (fun i => p i) id).rank ≤ A.rank := by
  sorry
