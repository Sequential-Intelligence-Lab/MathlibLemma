import Mathlib

lemma Matrix.rank_eq_card_basisImage {R m n M} [CommRing R]
    [AddCommGroup M] [Module R M] [Fintype n]
    (v : Basis n R M) (A : Matrix m n R) :
    A.rank =
      Fintype.card {i // (Matrix.toLin v (Pi.basisFun R m) A) (v i) ≠ 0} := by
  sorry
