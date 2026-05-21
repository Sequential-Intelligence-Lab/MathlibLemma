import Mathlib

lemma Basis.toMatrix_toMatrixEquiv_symm
  {ι : Type*} {R M : Type*} [CommRing R]
  [AddCommGroup M] [Module R M] [Fintype ι] [DecidableEq ι]
  (e : Basis ι R M) (A : Matrix ι ι R) :
  e.toMatrix (e.toMatrixEquiv.symm A) = A := by
  sorry
