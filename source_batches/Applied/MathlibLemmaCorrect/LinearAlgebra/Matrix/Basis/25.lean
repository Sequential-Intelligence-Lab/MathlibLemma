import Mathlib

lemma Basis.toMatrixEquiv_det_ne_zero
  {ι : Type*} {R M : Type*} [CommRing R]
  [AddCommGroup M] [Module R M] [Fintype ι] [DecidableEq ι]
  (e : Basis ι R M) :
  Matrix.det (e.toMatrix e) ≠ 0 := by
  sorry
