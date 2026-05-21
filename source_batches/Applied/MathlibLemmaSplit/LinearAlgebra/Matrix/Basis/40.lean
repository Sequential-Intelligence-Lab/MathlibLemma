import Mathlib

lemma Basis.toMatrixEquiv_det
  {ι : Type*} {R M : Type*} [CommRing R]
  [AddCommGroup M] [Module R M] [Fintype ι] [DecidableEq ι]
  (e : Basis ι R M) :
  Matrix.det (LinearMap.toMatrix e e e.toMatrixEquiv.toLinearMap) = 1 := by
  sorry
