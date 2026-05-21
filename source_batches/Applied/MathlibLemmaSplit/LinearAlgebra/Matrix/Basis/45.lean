import Mathlib

lemma Basis.toMatrix_mulVec_basis_repr
  {ι : Type*} {R M : Type*} [CommRing R] [AddCommGroup M]
  [Module R M] [Fintype ι]
  (e : Basis ι R M) (v : ι → M) (m : M) :
  (e.toMatrix v).mulVec (e.repr m) =
    fun j ↦ e.repr (m) j := by
  sorry
