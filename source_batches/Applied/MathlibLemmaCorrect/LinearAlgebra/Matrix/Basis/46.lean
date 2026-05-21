import Mathlib

lemma Basis.toMatrix_mulVec_basis_self
  {ι : Type*} {R M : Type*} [CommRing R] [AddCommGroup M]
  [Module R M] [Fintype ι]
  (e : Basis ι R M) (v : ι → M) (j : ι) :
  (e.toMatrix v).mulVec (fun i ↦ if i = j then (1 : R) else 0) =
    fun i ↦ e.repr (v j) i := by
  sorry
