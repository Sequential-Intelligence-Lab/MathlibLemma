import Mathlib

lemma Basis.toMatrix_congr_equivFamily
  {ι κ κ' : Type*} {R M : Type*} [CommSemiring R]
  [AddCommMonoid M] [Module R M]
  (e : Basis ι R M) (v : κ → M) (e' : κ ≃ κ') :
  e.toMatrix (fun j ↦ v (e'.symm j)) =
    (e.toMatrix v).reindexAlgEquiv _ _ (Equiv.refl ι) e' := by
  sorry
