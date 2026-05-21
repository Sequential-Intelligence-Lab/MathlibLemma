import Mathlib

lemma Matrix.rank_comp_linearMap_le {R m n M} [CommRing R] [Fintype n]
    [AddCommGroup M] [Module R M]
    (A : Matrix m n R) (f : (m → R) →ₗ[R] M) :
    (Matrix.toLinear A).rank ≤ f.rank := by
  sorry
