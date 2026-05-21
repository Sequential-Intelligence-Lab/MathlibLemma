import Mathlib

lemma Matrix.rank_blockDiagonal_finset {R ι} [CommRing R] [Finite ι]
    (m : ι → Type*) [∀ i, Fintype (m i)]
    (A : ∀ i, Matrix (m i) (m i) R) :
    (Matrix.blockDiagonal' A).rank =
      (Finset.univ.image fun i : ι => (A i).rank).sum := by
  sorry
