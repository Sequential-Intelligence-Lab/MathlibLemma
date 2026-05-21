import Mathlib

lemma Matrix.rank_rowMatrix
    {R m n} [CommRing R] [Fintype n]
    (v : m → (n → R)) :
    (Matrix.of fun i j => v i j).rank ≤
      finrank R (Submodule.span R (Set.range v)) := by
  sorry
