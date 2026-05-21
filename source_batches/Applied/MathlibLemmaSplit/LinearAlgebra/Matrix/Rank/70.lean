import Mathlib

lemma Matrix.rank_comp_linearMap_right_le {R m n M} [CommRing R] [Fintype n]
    [AddCommGroup M] [Module R M]
    (A : Matrix m n R) (f : M →ₗ[R] (n → R)) :
    (Matrix.toLinear A).rank ≤ f.rank := by
  sorry
