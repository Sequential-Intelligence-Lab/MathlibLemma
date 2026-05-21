import Mathlib

lemma Basis.toMatrix_repr_eq_id
  {ι : Type*} {R M : Type*} [CommRing R]
  [AddCommGroup M] [Module R M] [Fintype ι]
  (e : Basis ι R M) :
  LinearMap.toMatrix e e e.repr = 1 := by
  sorry
