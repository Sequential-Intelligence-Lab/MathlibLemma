import Mathlib

lemma Basis.toMatrixEquiv_apply_eq_toMatrix
  {ι : Type*} {R M : Type*} [CommSemiring R]
  [AddCommMonoid M] [Module R M] [Fintype ι]
  (e : Basis ι R M) (v : ι → M) :
  e.toMatrixEquiv v = e.toMatrix v := by
  sorry
