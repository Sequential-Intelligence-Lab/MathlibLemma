import Mathlib

lemma Basis.toMatrixEquiv_apply_basis
  {ι : Type*} {R M : Type*} [CommSemiring R] [AddCommMonoid M]
  [Module R M] [Fintype ι] [DecidableEq ι]
  (e : Basis ι R M) :
  e.toMatrixEquiv e = 1 := by
  sorry
