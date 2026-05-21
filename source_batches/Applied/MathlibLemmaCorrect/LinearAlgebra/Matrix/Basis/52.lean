import Mathlib

lemma Basis.toMatrix_symm_apply
  {ι κ : Type*} {R M : Type*} [CommSemiring R] [AddCommMonoid M]
  [Module R M] [Fintype ι]
  (e : Basis ι R M) (A : Matrix ι κ R) :
  e.toMatrixEquiv.symm A =
    fun j ↦ ∑ i, A i j • e i := by
  sorry
