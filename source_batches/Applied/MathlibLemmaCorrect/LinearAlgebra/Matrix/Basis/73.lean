import Mathlib

lemma Basis.toMatrixEquiv_left_inv
  {ι : Type*} {R M : Type*} [Semiring R]
  [AddCommMonoid M] [Module R M] [Fintype ι]
  (e : Basis ι R M) :
  Function.LeftInverse e.toMatrixEquiv.symm e.toMatrixEquiv := by
  sorry
