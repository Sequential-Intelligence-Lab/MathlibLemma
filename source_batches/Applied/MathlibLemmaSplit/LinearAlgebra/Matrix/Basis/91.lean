import Mathlib

lemma Basis.toMatrix_subtype_basis
  {ι : Type*} {R M : Type*} [CommRing R]
  [AddCommGroup M] [Module R M]
  (e : Basis ι R M) (s : Set ι) :
  (e.restrict s).toMatrix (fun i ↦ (e i)) =
    1 := by
  sorry
