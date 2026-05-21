import Mathlib

lemma Basis.toMatrix_reindex_right
  {ι κ : Type*} {R M : Type*} [CommSemiring R]
  [AddCommMonoid M] [Module R M]
  (e : Basis ι R M) (v : κ → M) (e' : κ ≃ κ) :
  e.toMatrix (v ∘ e'.symm) =
    (e.toMatrix v).reindexAlgEquiv _ _ (Equiv.refl ι) e' := by
  sorry
