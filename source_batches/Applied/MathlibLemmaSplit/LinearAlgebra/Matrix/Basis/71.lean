import Mathlib

lemma Basis.toMatrixEquiv_injective
  {ι : Type*} {R M : Type*} [Semiring R]
  [AddCommMonoid M] [Module R M] [Fintype ι]
  (e : Basis ι R M) :
  Function.Injective e.toMatrixEquiv := by
  sorry
