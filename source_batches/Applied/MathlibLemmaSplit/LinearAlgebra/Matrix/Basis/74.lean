import Mathlib

lemma Basis.toMatrixEquiv_right_inv
  {ι : Type*} {R M : Type*} [Semiring R]
  [AddCommMonoid M] [Module R M] [Fintype ι]
  (e : Basis ι R M) :
  Function.RightInverse e.toMatrixEquiv.symm e.toMatrixEquiv := by
  sorry
