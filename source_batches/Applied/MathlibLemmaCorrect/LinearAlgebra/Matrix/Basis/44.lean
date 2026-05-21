import Mathlib

lemma Basis.toMatrixEquiv_eq_iff
  {ι : Type*} {R M : Type*} [CommSemiring R] [AddCommMonoid M]
  [Module R M] [Fintype ι]
  (e : Basis ι R M) (v w : ι → M) :
  e.toMatrixEquiv v = e.toMatrixEquiv w ↔ v = w := by
  sorry
