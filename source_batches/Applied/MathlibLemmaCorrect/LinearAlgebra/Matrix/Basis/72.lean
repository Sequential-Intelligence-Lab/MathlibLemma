import Mathlib

lemma Basis.toMatrixEquiv_surjective
  {ι : Type*} {R M : Type*} [Semiring R]
  [AddCommMonoid M] [Module R M] [Fintype ι]
  (e : Basis ι R M) :
  Function.Surjective e.toMatrixEquiv := by
  sorry
