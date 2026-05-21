import Mathlib

lemma Basis.toMatrixEquiv_symm_apply
  {ι : Type*} {R M : Type*} [CommSemiring R]
  [AddCommMonoid M] [Module R M] [Fintype ι]
  (e : Basis ι R M) (A : Matrix ι ι R) :
  e.toMatrixEquiv.symm A =
    fun j ↦ ∑ i, A i j • e i := by
  sorry
