import Mathlib

lemma Basis.toMatrix_mulVec_toMatrixEquiv_symm
  {ι : Type*} {R M : Type*} [CommSemiring R]
  [AddCommMonoid M] [Module R M] [Fintype ι]
  (e : Basis ι R M) (v : ι → M) :
  (e.toMatrix v).mulVec (fun i ↦ (1 : R)) =
    fun i ↦ e.repr (v i) i := by
  sorry
