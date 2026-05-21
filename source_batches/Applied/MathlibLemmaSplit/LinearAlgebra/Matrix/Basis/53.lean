import Mathlib

lemma Basis.toMatrix_invertible_det_ne_zero
  {ι : Type*} {R M : Type*} [CommRing R] [AddCommGroup M]
  [Module R M] [Fintype ι] [DecidableEq ι]
  (b b' : Basis ι R M) :
  Matrix.det (b.toMatrix b') ≠ 0 := by
  sorry
